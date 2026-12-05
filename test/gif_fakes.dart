import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:parallax/app_theme.dart';
import 'package:parallax/chat_backend.dart';
import 'package:parallax/features/gif/gif_catalog.dart';
import 'package:parallax/messaging_features.dart';

const gifRoomId = '!room:example.org';
final gifPalette = paletteFor(VisualTheme.parallax);

/// The classic 1×1 transparent GIF89a (public-domain byte sequence).
final Uint8List tinyGif = Uint8List.fromList(const [
  0x47, 0x49, 0x46, 0x38, 0x39, 0x61, 0x01, 0x00, 0x01, 0x00, //
  0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0x21, //
  0xF9, 0x04, 0x01, 0x00, 0x00, 0x00, 0x00, 0x2C, 0x00, 0x00, //
  0x00, 0x00, 0x01, 0x00, 0x01, 0x00, 0x00, 0x02, 0x02, 0x44, //
  0x01, 0x00, 0x3B,
]);

/// A made-up catalogue entry (no real artwork).
GifItem gifFixture(
  String id, {
  String set = 'noto',
  String label = 'Grinning face',
  List<String> tags = const ['smile', 'grinning'],
  List<String> categories = const ['Smileys and emotions'],
  String emoji = '😀',
}) => GifItem(
  id: id,
  set: set,
  label: label,
  tags: tags,
  categories: categories,
  emoji: emoji,
  assetPath: 'assets/gif/$set/${id.split(':').last}.gif',
  bytes: tinyGif.length,
);

/// In-memory asset bundle for the picker/send tests.
class TestGifBundle extends CachingAssetBundle {
  TestGifBundle({
    Map<String, String>? strings,
    Map<String, Uint8List>? binaries,
  }) : strings = strings ?? {},
       binaries = binaries ?? {};

  final Map<String, String> strings;
  final Map<String, Uint8List> binaries;

  /// When set, [load] waits on this completer first (session-race tests).
  Completer<void>? gate;

  @override
  Future<ByteData> load(String key) async {
    final gate = this.gate;
    if (gate != null) await gate.future;
    final bytes = binaries[key];
    if (bytes == null) throw FlutterError('Asset missing: $key');
    return ByteData.view(
      bytes.buffer,
      bytes.offsetInBytes,
      bytes.lengthInBytes,
    );
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) async {
    final value = strings[key];
    if (value == null) throw FlutterError('Asset missing: $key');
    return value;
  }
}

/// Records outbox media sends; everything else is unused.
class FakeGifBackend extends ChatBackend implements MessagingFeatures {
  final queued = <({String roomId, MediaSelection media, String? caption})>[];
  final attachments = <({String roomId, XFile file})>[];
  bool failQueue = false;
  bool get hasSessionListeners => hasListeners;

  @override
  String get accountKey => account;
  String account = 'gif-test-account';
  SessionStatus status = SessionStatus.ready;

  void replaceAccount() {
    account = 'replacement';
    notifyListeners();
  }

  void signOutAndBackIn() {
    status = SessionStatus.signedOut;
    notifyListeners();
    status = SessionStatus.ready;
    notifyListeners();
  }

  @override
  String? get userId => '@me:example.org';
  @override
  SessionStatus get connection => status;
  @override
  List<ChatRoom> get rooms => const [];
  @override
  List<PendingSend> get pendingSends => const [];

  @override
  Future<void> queueMedia(
    String roomId,
    MediaSelection media, {
    String? caption,
    String? replyToId,
    String? threadRootId,
  }) async {
    if (failQueue) throw StateError('outbox unavailable');
    queued.add((roomId: roomId, media: media, caption: caption));
  }

  @override
  Future<void> sendAttachment(String roomId, XFile file) async {
    attachments.add((roomId: roomId, file: file));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A backend without the outbox (legacy path: direct attachment send).
class PlainGifBackend extends ChatBackend {
  final attachments = <({String roomId, XFile file})>[];

  @override
  String? get userId => '@me:example.org';
  @override
  SessionStatus get connection => SessionStatus.ready;
  @override
  List<ChatRoom> get rooms => const [];

  @override
  Future<void> sendAttachment(String roomId, XFile file) async {
    attachments.add((roomId: roomId, file: file));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Host page that opens the GIF picker and records what it resolves to.
class GifPickerHost extends StatefulWidget {
  const GifPickerHost({super.key, required this.open});
  final Future<Object?> Function(BuildContext context) open;

  @override
  State<GifPickerHost> createState() => GifPickerHostState();
}

class GifPickerHostState extends State<GifPickerHost> {
  Object? result;
  bool opened = false;

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: Scaffold(
      body: Builder(
        builder: (innerContext) => Center(
          child: TextButton(
            onPressed: () async {
              opened = true;
              result = await widget.open(innerContext);
              if (mounted) setState(() {});
            },
            child: const Text('Open'),
          ),
        ),
      ),
    ),
  );
}
