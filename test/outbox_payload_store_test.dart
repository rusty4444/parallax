import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:matrix/matrix.dart' as matrix;
import 'package:parallax/features/media/media_limits.dart';
import 'package:parallax/message_outbox.dart';
import 'package:parallax/messaging_features.dart';
import 'package:parallax/outbox_payload_store.dart';
import 'package:parallax/secure_store.dart';

class _Values implements SecureValueStore {
  final values = <String, String>{};
  bool failWrites = false;

  @override
  Future<String?> read(String key) async => values[key];
  @override
  Future<void> write(String key, String value) async {
    if (failWrites) throw StateError('storage unavailable');
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async => values.remove(key);
}

// The real cipher is native code that host tests cannot load. This stand-in
// keeps its contract: same length, and null when the hash does not match.
Uint8List _flip(Uint8List bytes) =>
    Uint8List.fromList([for (final b in bytes) b ^ 0x5A]);
String _hash(Uint8List bytes) =>
    base64.encode(crypto.sha256.convert(bytes).bytes);

Future<matrix.EncryptedFile> _encrypt(Uint8List bytes) async {
  final data = _flip(bytes);
  return matrix.EncryptedFile(
    data: data,
    k: 'key',
    iv: 'iv',
    sha256: _hash(data),
  );
}

Future<Uint8List?> _decrypt(matrix.EncryptedFile file) async =>
    _hash(file.data) == file.sha256 ? _flip(file.data) : null;

void main() {
  late Directory root;
  late _Values values;
  late FileOutboxPayloadStore payloads;
  late List<OutboxRecord> sent;
  late Completer<void> Function() nextSend;
  late List<Completer<void>> sends;
  final boxes = <MessageOutbox>[];

  setUp(() {
    root = Directory.systemTemp.createTempSync('outbox-payloads');
    values = _Values();
    payloads = FileOutboxPayloadStore(
      root: root,
      encrypt: _encrypt,
      decrypt: _decrypt,
    );
    sent = [];
    sends = [];
    nextSend = () {
      final send = Completer<void>();
      sends.add(send);
      return send;
    };
  });

  tearDown(() async {
    for (final send in sends) {
      if (!send.isCompleted) send.completeError(StateError('ended'));
    }
    await Future.wait(boxes.map((box) => box.dispose()));
    boxes.clear();
    root.deleteSync(recursive: true);
  });

  MessageOutbox makeBox() {
    final box = MessageOutbox(
      storage: values,
      payloads: payloads,
      currentAccount: () => 'alice',
      transmit: (record, cancellation, progress) {
        sent.add(record);
        return Future.any([nextSend().future, cancellation.whenCancelled]);
      },
    );
    boxes.add(box);
    return box;
  }

  List<File> files() => root.existsSync()
      ? root.listSync(recursive: true).whereType<File>().toList()
      : [];

  Future<void> settle(bool Function() done) async {
    for (var i = 0; i < 400 && !done(); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    expect(done(), isTrue);
  }

  MediaSelection media(int size) => MediaSelection(
    bytes: Uint8List(size)..fillRange(0, size, 7),
    name: 'clip.mp4',
    mimeType: 'video/mp4',
    durationMs: 60000,
  );

  test(
    'a large attachment stays out of the snapshot and is encrypted',
    () async {
      final box = makeBox();
      await box.enqueueMedia('alice', '!r', media(3000000), caption: 'hi');
      expect(values.values.values.single.length, lessThan(2000));
      final stored = files().single.readAsBytesSync();
      expect(stored, hasLength(3000000));
      expect(stored.first, isNot(7));
      await settle(() => sent.isNotEmpty);
      expect(sent.single.media!.bytes.length, 3000000);
      expect(sent.single.media!.bytes.first, 7);
    },
  );

  test('a small attachment stays inline', () async {
    final box = makeBox();
    await box.enqueueMedia('alice', '!r', media(1000));
    expect(files(), isEmpty);
  });

  test('the file is deleted once the send is acknowledged', () async {
    final box = makeBox();
    await box.enqueueMedia('alice', '!r', media(2000000));
    await settle(() => sends.isNotEmpty);
    sends.single.complete();
    await settle(() => box.records.isEmpty);
    expect(files(), isEmpty);
  });

  test('a failed send keeps its file, and discarding it deletes it', () async {
    final box = makeBox();
    final id = await box.enqueueMedia('alice', '!r', media(2000000));
    await settle(() => sends.isNotEmpty);
    sends.single.completeError(StateError('offline'));
    await settle(() => box.records.single.state == DeliveryState.failed);
    expect(files(), hasLength(1));
    await box.discard(id);
    expect(files(), isEmpty);
  });

  test('an attachment survives a restart and can be retried', () async {
    final first = makeBox();
    final id = await first.enqueueMedia(
      'alice',
      '!r',
      media(2000000),
      caption: 'hi',
    );
    await first.dispose();
    final next = makeBox();
    await next.restore('alice');
    final restored = next.records.single;
    expect(restored.id, id);
    expect(restored.caption, 'hi');
    expect(restored.media!.durationMs, 60000);
    expect(restored.media!.bytes, media(2000000).bytes);
    final before = sent.length;
    await next.retry(id);
    await settle(() => sent.length > before);
    expect(sent.last.media!.bytes.length, 2000000);
  });

  test('a damaged file drops only its own message', () async {
    final errors = <FlutterErrorDetails>[];
    final report = FlutterError.onError;
    FlutterError.onError = errors.add;
    addTearDown(() => FlutterError.onError = report);
    final first = makeBox();
    await first.enqueueMedia('alice', '!r', media(2000000));
    final text = await first.enqueueText('alice', '!r', 'still here');
    await first.dispose();
    final file = files().single;
    file.writeAsBytesSync(Uint8List(2000000));
    final next = makeBox();
    await next.restore('alice');
    FlutterError.onError = report;
    expect(next.records.map((r) => r.id), [text]);
    expect(errors, hasLength(1));
    expect(files(), isEmpty);
    expect(values.values.values.single, isNot(contains('payload')));
  });

  test('a refused enqueue leaves no file behind', () async {
    final box = makeBox();
    await box.restore('alice');
    values.failWrites = true;
    await expectLater(
      box.enqueueMedia('alice', '!r', media(2000000)),
      throwsStateError,
    );
    expect(files(), isEmpty);
    expect(box.records, isEmpty);
    values.failWrites = false;
  });

  test('restore deletes files no message refers to', () async {
    final first = makeBox();
    await first.enqueueMedia('alice', '!r', media(2000000));
    await first.dispose();
    final kept = files().single;
    File('${kept.parent.path}/mx_orphan.bin').writeAsBytesSync([1]);
    File('${kept.path}.part').writeAsBytesSync([1]);
    final next = makeBox();
    await next.restore('alice');
    expect(files().map((f) => f.path), [kept.path]);
  });

  test('the total waiting to send is bounded', () async {
    final box = makeBox();
    const size = 80 * 1024 * 1024;
    expect(size * 3, greaterThan(maxPendingAttachmentBytes));
    final big = MediaSelection(
      bytes: Uint8List(size),
      name: 'big.bin',
      mimeType: 'application/octet-stream',
    );
    await box.enqueueMedia('alice', '!r', big);
    await box.enqueueMedia('alice', '!r', big);
    await expectLater(box.enqueueMedia('alice', '!r', big), throwsStateError);
    expect(box.records, hasLength(2));
    expect(files(), hasLength(2));
  });

  test('names that could leave the folder are refused', () async {
    await expectLater(
      payloads.write('../up', 'id', Uint8List(1)),
      throwsArgumentError,
    );
    await expectLater(
      payloads.write('scope', '../id', Uint8List(1)),
      throwsArgumentError,
    );
  });
}
