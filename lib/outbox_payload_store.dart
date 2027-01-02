import 'dart:io';
import 'dart:typed_data';

import 'package:matrix/matrix.dart' as matrix;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Where a large outbox attachment is kept, and the key that opens it. The key
/// lives only in the outbox snapshot, which is in the platform's secure store;
/// the file beside it is useless without it.
class OutboxPayloadRef {
  const OutboxPayloadRef({
    required this.size,
    required this.key,
    required this.iv,
    required this.sha256,
  });

  factory OutboxPayloadRef.fromJson(Map<String, dynamic> json) =>
      OutboxPayloadRef(
        size: json['size'] as int,
        key: json['key'] as String,
        iv: json['iv'] as String,
        sha256: json['sha256'] as String,
      );

  /// Plaintext bytes (AES-CTR keeps the length).
  final int size;
  final String key;
  final String iv;

  /// Hash of the ciphertext.
  final String sha256;

  Map<String, Object?> toJson() => {
    'size': size,
    'key': key,
    'iv': iv,
    'sha256': sha256,
  };
}

/// Durable storage for attachments too large for the secure value store.
/// [scope] separates accounts; [id] is the outbox record ID.
abstract interface class OutboxPayloadStore {
  /// Finishes only once the payload is durable.
  Future<OutboxPayloadRef> write(String scope, String id, Uint8List bytes);

  /// Null when the payload is gone or damaged. An unavailable store throws.
  Future<Uint8List?> read(String scope, String id, OutboxPayloadRef ref);

  Future<void> delete(String scope, String id);

  /// Deletes every payload in [scope] except [ids] (left by an interrupted
  /// write or removal).
  Future<void> retainOnly(String scope, Set<String> ids);
}

typedef PayloadEncrypter =
    Future<matrix.EncryptedFile> Function(Uint8List bytes);
typedef PayloadDecrypter =
    Future<Uint8List?> Function(matrix.EncryptedFile file);

/// One file per payload in the app's private support directory, encrypted with
/// a fresh AES-256-CTR key and checked against its SHA-256, the same scheme
/// Matrix uses for attachments in encrypted rooms.
class FileOutboxPayloadStore implements OutboxPayloadStore {
  FileOutboxPayloadStore({
    this.root,
    this.encrypt = matrix.encryptFile,
    this.decrypt = matrix.decryptFileImplementation,
  });

  /// Overrides the support directory (tests).
  final Directory? root;
  final PayloadEncrypter encrypt;
  final PayloadDecrypter decrypt;

  static final _safeName = RegExp(r'^[A-Za-z0-9_.-]+$');

  Future<Directory> _directory(String scope) async {
    if (!_safeName.hasMatch(scope) || scope.startsWith('.')) {
      throw ArgumentError.value(scope, 'scope');
    }
    final base = root ?? await getApplicationSupportDirectory();
    return Directory(p.join(base.path, 'outbox_payloads', scope));
  }

  Future<File> _file(String scope, String id) async {
    if (!_safeName.hasMatch(id) || id.startsWith('.')) {
      throw ArgumentError.value(id, 'id');
    }
    return File(p.join((await _directory(scope)).path, '$id.bin'));
  }

  @override
  Future<OutboxPayloadRef> write(
    String scope,
    String id,
    Uint8List bytes,
  ) async {
    final file = await _file(scope, id);
    await file.parent.create(recursive: true);
    final encrypted = await encrypt(bytes);
    final partial = File('${file.path}.part');
    try {
      await partial.writeAsBytes(encrypted.data, flush: true);
      await partial.rename(file.path);
    } catch (_) {
      await _remove(partial);
      rethrow;
    }
    return OutboxPayloadRef(
      size: bytes.length,
      key: encrypted.k,
      iv: encrypted.iv,
      sha256: encrypted.sha256,
    );
  }

  @override
  Future<Uint8List?> read(String scope, String id, OutboxPayloadRef ref) async {
    final file = await _file(scope, id);
    if (!await file.exists() || await file.length() != ref.size) return null;
    final bytes = await decrypt(
      matrix.EncryptedFile(
        data: await file.readAsBytes(),
        k: ref.key,
        iv: ref.iv,
        sha256: ref.sha256,
      ),
    );
    return bytes == null || bytes.length != ref.size ? null : bytes;
  }

  @override
  Future<void> delete(String scope, String id) async =>
      _remove(await _file(scope, id));

  @override
  Future<void> retainOnly(String scope, Set<String> ids) async {
    final directory = await _directory(scope);
    if (!await directory.exists()) return;
    final keep = {for (final id in ids) '$id.bin'};
    await for (final entry in directory.list(followLinks: false)) {
      if (entry is File && !keep.contains(p.basename(entry.path))) {
        await _remove(entry);
      }
    }
  }

  Future<void> _remove(File file) async {
    try {
      await file.delete();
    } on PathNotFoundException {
      // Already gone.
    }
  }
}
