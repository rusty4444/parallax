import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart' as sqlite;

/// One archived version of a bridged message (either the original event or an
/// edit event carrying `m.new_content`).
@immutable
class StoredMessageVersion {
  const StoredMessageVersion({
    required this.roomId,
    required this.eventId,
    required this.versionEventId,
    required this.sender,
    this.senderName,
    required this.body,
    this.formattedBody,
    this.msgtype,
    required this.time,
    this.seq = 0,
  });

  final String roomId;

  /// Event ID of the original message.
  final String eventId;

  /// Event ID that carried this version (equals [eventId] for the original,
  /// or the edit event's ID for an edit).
  final String versionEventId;

  final String sender;
  final String? senderName;
  final String body;
  final String? formattedBody;
  final String? msgtype;
  final DateTime time;

  /// Monotonic insert order used to break timestamp ties deterministically.
  final int seq;

  StoredMessageVersion withSeq(int seq) => StoredMessageVersion(
    roomId: roomId,
    eventId: eventId,
    versionEventId: versionEventId,
    sender: sender,
    senderName: senderName,
    body: body,
    formattedBody: formattedBody,
    msgtype: msgtype,
    time: time,
    seq: seq,
  );
}

/// A write operation for the bridged message history archive.
@immutable
sealed class HistoryOp {
  const HistoryOp();
}

/// Inserts or updates a version of a message (idempotent on
/// `(roomId, eventId, versionEventId)`).
final class HistoryAppendVersion extends HistoryOp {
  const HistoryAppendVersion(this.version);
  final StoredMessageVersion version;
}

/// Records that [roomId]'s stored history has been backfilled at
/// [historyBackfillVersion].
final class HistoryRoomBackfilled extends HistoryOp {
  const HistoryRoomBackfilled(this.roomId);
  final String roomId;
}

/// Backfill schema version stored in `meta`. Bump when archived fields change.
const historyBackfillVersion = 1;

/// Maximum versions retained per `(room_id, event_id)`.
const maxVersionsPerMessage = 30;

/// Maximum version rows retained per room.
const maxVersionsPerRoom = 3000;

/// Longest body stored per version; longer bodies are truncated.
const maxArchivedBodyLength = 16000;

/// Storage for one account's bridged message history archive.
abstract interface class MessageHistoryStore {
  /// Inserts or replaces [version] (idempotent) and enforces retention caps.
  Future<void> appendVersion(StoredMessageVersion version);

  /// Applies [ops] in order, atomically, enforcing retention caps.
  Future<void> apply(List<HistoryOp> ops);

  /// Rooms already backfilled at [historyBackfillVersion].
  Future<Set<String>> backfilledRooms();

  /// Archived versions for `(roomId, eventId)`, ordered oldest to newest by
  /// `(time, seq)`.
  Future<List<StoredMessageVersion>> versionsOf(String roomId, String eventId);

  /// Whether any archived version exists for `(roomId, eventId)`.
  Future<bool> hasVersions(String roomId, String eventId);

  Future<void> close();
}

/// Creates and deletes per-account history archive files.
abstract interface class MessageHistoryStorage {
  /// Opens (creating if needed) the archive for [account], a hashed account key.
  Future<MessageHistoryStore> open(String account);

  /// Deletes archive files for every account except [account].
  Future<void> deleteOthers(String account);

  /// Deletes every archive file. Stores must be closed first.
  Future<void> deleteAll();
}

/// Archive files under the app-support directory (inside the app sandbox,
/// mirroring `SqfliteMessageIndexStorage`).
class SqfliteMessageHistoryStorage implements MessageHistoryStorage {
  const SqfliteMessageHistoryStorage();

  static Future<Directory> _directory() async {
    final support = await getApplicationSupportDirectory();
    return Directory(path.join(support.path, 'message_history'));
  }

  @override
  Future<MessageHistoryStore> open(String account) async {
    final directory = await _directory();
    await directory.create(recursive: true);
    return SqfliteMessageHistoryStore.open(
      path.join(directory.path, '$account.db'),
    );
  }

  @override
  Future<void> deleteOthers(String account) async {
    final directory = await _directory();
    if (!await directory.exists()) return;
    await for (final entity in directory.list()) {
      final name = path.basename(entity.path);
      if (entity is File && name.endsWith('.db') && name != '$account.db') {
        await sqlite.deleteDatabase(entity.path);
      }
    }
  }

  @override
  Future<void> deleteAll() async {
    final directory = await _directory();
    if (!await directory.exists()) return;
    await for (final entity in directory.list()) {
      if (entity is File && entity.path.endsWith('.db')) {
        await sqlite.deleteDatabase(entity.path);
      }
    }
    if (await directory.exists()) await directory.delete(recursive: true);
  }
}

/// SQLite-backed bridged message history archive.
class SqfliteMessageHistoryStore implements MessageHistoryStore {
  SqfliteMessageHistoryStore._(
    this._db,
    this._nextSeq, {
    this.maxPerMessage = maxVersionsPerMessage,
    this.maxPerRoom = maxVersionsPerRoom,
  });

  /// Wraps an already open database (host tests use a recording fake).
  @visibleForTesting
  SqfliteMessageHistoryStore.forDatabase(
    this._db, {
    this.maxPerMessage = maxVersionsPerMessage,
    this.maxPerRoom = maxVersionsPerRoom,
  }) : _nextSeq = 1;

  final sqlite.Database _db;
  final int maxPerMessage;
  final int maxPerRoom;
  int _nextSeq;

  static Future<SqfliteMessageHistoryStore> open(
    String file, {
    int maxPerMessage = maxVersionsPerMessage,
    int maxPerRoom = maxVersionsPerRoom,
  }) async {
    final db = await sqlite.openDatabase(
      file,
      version: 1,
      onCreate: (db, _) async {
        for (final statement in baseSchema) {
          await db.execute(statement);
        }
      },
    );
    try {
      final rows = await db.rawQuery(maxSeqSql);
      final maxSeq = (rows.firstOrNull?['max_seq'] as num?)?.toInt() ?? 0;
      return SqfliteMessageHistoryStore._(
        db,
        maxSeq + 1,
        maxPerMessage: maxPerMessage,
        maxPerRoom: maxPerRoom,
      );
    } catch (_) {
      await db.close();
      rethrow;
    }
  }

  @override
  Future<void> appendVersion(StoredMessageVersion version) =>
      apply([HistoryAppendVersion(version)]);

  @override
  Future<void> apply(List<HistoryOp> ops) async {
    if (ops.isEmpty) return;
    final batch = _db.batch();
    final touchedMessages = <(String, String)>{};
    final touchedRooms = <String>{};
    for (final op in ops) {
      switch (op) {
        case HistoryAppendVersion(:final version):
          final seq = _nextSeq++;
          batch.rawInsert(insertVersionSql, [
            version.roomId,
            version.eventId,
            version.versionEventId,
            version.sender,
            version.senderName,
            _bounded(version.body),
            version.formattedBody == null
                ? null
                : _bounded(version.formattedBody!),
            version.msgtype,
            version.time.millisecondsSinceEpoch,
            version.roomId,
            version.eventId,
            version.versionEventId,
            seq,
          ]);
          touchedMessages.add((version.roomId, version.eventId));
          touchedRooms.add(version.roomId);
        case HistoryRoomBackfilled(:final roomId):
          batch.rawInsert(backfilledSql, [
            '$backfillKeyPrefix$roomId',
            '$historyBackfillVersion',
          ]);
      }
    }
    for (final (roomId, eventId) in touchedMessages) {
      batch.rawDelete(pruneMessageSql, [
        roomId,
        eventId,
        roomId,
        eventId,
        maxPerMessage,
      ]);
    }
    for (final roomId in touchedRooms) {
      batch.rawDelete(pruneRoomSql, [roomId, maxPerRoom]);
    }
    await batch.commit(noResult: true);
  }

  @override
  Future<Set<String>> backfilledRooms() async {
    final rows = await _db.rawQuery(backfilledRoomsSql, [
      '$historyBackfillVersion',
    ]);
    return {
      for (final row in rows)
        if (row['key'] case final String key
            when key.startsWith(backfillKeyPrefix))
          key.substring(backfillKeyPrefix.length),
    };
  }

  @override
  Future<List<StoredMessageVersion>> versionsOf(
    String roomId,
    String eventId,
  ) async {
    final rows = await _db.rawQuery(versionsOfSql, [roomId, eventId]);
    return [
      for (final row in rows)
        StoredMessageVersion(
          roomId: row['room_id']! as String,
          eventId: row['event_id']! as String,
          versionEventId: row['version_event_id']! as String,
          sender: row['sender']! as String,
          senderName: row['sender_name'] as String?,
          body: row['body']! as String,
          formattedBody: row['formatted_body'] as String?,
          msgtype: row['msgtype'] as String?,
          time: DateTime.fromMillisecondsSinceEpoch(
            (row['time']! as num).toInt(),
          ),
          seq: (row['seq']! as num).toInt(),
        ),
    ];
  }

  @override
  Future<bool> hasVersions(String roomId, String eventId) async {
    final rows = await _db.rawQuery(hasVersionsSql, [roomId, eventId]);
    return rows.isNotEmpty;
  }

  @override
  Future<void> close() => _db.close();

  static String _bounded(String body) => body.length > maxArchivedBodyLength
      ? body.substring(0, maxArchivedBodyLength)
      : body;

  static const baseSchema = [
    'CREATE TABLE IF NOT EXISTS meta(key TEXT PRIMARY KEY, value TEXT)',
    'CREATE TABLE IF NOT EXISTS versions('
        'room_id TEXT NOT NULL, '
        'event_id TEXT NOT NULL, '
        'version_event_id TEXT NOT NULL, '
        'sender TEXT NOT NULL, '
        'sender_name TEXT, '
        'body TEXT NOT NULL, '
        'formatted_body TEXT, '
        'msgtype TEXT, '
        'time INTEGER NOT NULL, '
        'seq INTEGER NOT NULL, '
        'PRIMARY KEY(room_id, event_id, version_event_id))',
    'CREATE INDEX IF NOT EXISTS versions_room_event_time '
        'ON versions(room_id, event_id, time, seq)',
    'CREATE INDEX IF NOT EXISTS versions_room_time '
        'ON versions(room_id, time, seq)',
  ];

  static const maxSeqSql =
      'SELECT COALESCE(MAX(seq), 0) AS max_seq FROM versions';

  /// Inserts or replaces a version while preserving its original [seq] when
  /// the same `(room_id, event_id, version_event_id)` is written again.
  static const insertVersionSql =
      'INSERT OR REPLACE INTO versions('
      'room_id, event_id, version_event_id, sender, sender_name, body, '
      'formatted_body, msgtype, time, seq'
      ') VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, '
      'COALESCE((SELECT seq FROM versions '
      'WHERE room_id = ? AND event_id = ? AND version_event_id = ?), ?))';

  static const versionsOfSql =
      'SELECT room_id, event_id, version_event_id, sender, sender_name, '
      'body, formatted_body, msgtype, time, seq '
      'FROM versions '
      'WHERE room_id = ? AND event_id = ? '
      'ORDER BY time ASC, seq ASC';

  static const hasVersionsSql =
      'SELECT 1 FROM versions WHERE room_id = ? AND event_id = ? LIMIT 1';

  static const pruneMessageSql =
      'DELETE FROM versions '
      'WHERE room_id = ? AND event_id = ? '
      'AND version_event_id IN ('
      'SELECT version_event_id FROM versions '
      'WHERE room_id = ? AND event_id = ? '
      'ORDER BY time DESC, seq DESC LIMIT -1 OFFSET ?)';

  static const pruneRoomSql =
      'DELETE FROM versions '
      'WHERE rowid IN ('
      'SELECT rowid FROM versions '
      'WHERE room_id = ? '
      'ORDER BY time DESC, seq DESC LIMIT -1 OFFSET ?)';

  static const backfillKeyPrefix = 'backfill:';
  static const backfilledSql =
      'INSERT OR REPLACE INTO meta(key, value) VALUES (?, ?)';
  static const backfilledRoomsSql =
      "SELECT key FROM meta WHERE key LIKE 'backfill:%' AND value = ?";
}

/// Backing data for an [InMemoryMessageHistoryStore] that outlives a closed
/// store handle until deleted (for tests).
@visibleForTesting
class InMemoryHistoryFile {
  final rows = <(String, String, String), StoredMessageVersion>{};
  final backfilled = <String>{};
  int lastSeq = 0;
  bool failWrites = false;
}

/// In-memory [MessageHistoryStore] matching [SqfliteMessageHistoryStore]
/// semantics (idempotency, ordering, per-message and per-room caps).
@visibleForTesting
class InMemoryMessageHistoryStore implements MessageHistoryStore {
  InMemoryMessageHistoryStore({
    InMemoryHistoryFile? file,
    this.maxPerMessage = maxVersionsPerMessage,
    this.maxPerRoom = maxVersionsPerRoom,
  }) : file = file ?? InMemoryHistoryFile();

  final InMemoryHistoryFile file;
  final int maxPerMessage;
  final int maxPerRoom;
  bool closed = false;
  int applies = 0;
  final batches = <List<HistoryOp>>[];

  static int _compare(StoredMessageVersion a, StoredMessageVersion b) {
    final cmp = a.time.millisecondsSinceEpoch.compareTo(
      b.time.millisecondsSinceEpoch,
    );
    return cmp != 0 ? cmp : a.seq.compareTo(b.seq);
  }

  @override
  Future<void> appendVersion(StoredMessageVersion version) =>
      apply([HistoryAppendVersion(version)]);

  @override
  Future<void> apply(List<HistoryOp> ops) async {
    if (closed) throw StateError('closed');
    if (file.failWrites) throw StateError('disk full');
    if (ops.isEmpty) return;
    applies++;
    batches.add(List.of(ops));
    final touchedMessages = <(String, String)>{};
    final touchedRooms = <String>{};
    for (final op in ops) {
      switch (op) {
        case HistoryAppendVersion(:final version):
          final key = (version.roomId, version.eventId, version.versionEventId);
          final existing = file.rows[key];
          final seq = existing?.seq ?? ++file.lastSeq;
          file.rows[key] = version.withSeq(seq);
          touchedMessages.add((version.roomId, version.eventId));
          touchedRooms.add(version.roomId);
        case HistoryRoomBackfilled(:final roomId):
          file.backfilled.add(roomId);
      }
    }
    for (final (roomId, eventId) in touchedMessages) {
      final list =
          file.rows.values
              .where((v) => v.roomId == roomId && v.eventId == eventId)
              .toList()
            ..sort(_compare);
      final excess = list.length - maxPerMessage;
      for (var i = 0; i < excess; i++) {
        final oldest = list[i];
        file.rows.remove((
          oldest.roomId,
          oldest.eventId,
          oldest.versionEventId,
        ));
      }
    }
    for (final roomId in touchedRooms) {
      final list = file.rows.values.where((v) => v.roomId == roomId).toList()
        ..sort(_compare);
      final excess = list.length - maxPerRoom;
      for (var i = 0; i < excess; i++) {
        final oldest = list[i];
        file.rows.remove((
          oldest.roomId,
          oldest.eventId,
          oldest.versionEventId,
        ));
      }
    }
  }

  @override
  Future<Set<String>> backfilledRooms() async {
    if (closed) throw StateError('closed');
    return {...file.backfilled};
  }

  @override
  Future<List<StoredMessageVersion>> versionsOf(
    String roomId,
    String eventId,
  ) async {
    if (closed) throw StateError('closed');
    final list =
        file.rows.values
            .where((v) => v.roomId == roomId && v.eventId == eventId)
            .toList()
          ..sort(_compare);
    return list;
  }

  @override
  Future<bool> hasVersions(String roomId, String eventId) async {
    if (closed) throw StateError('closed');
    return file.rows.values.any(
      (v) => v.roomId == roomId && v.eventId == eventId,
    );
  }

  @override
  Future<void> close() async => closed = true;
}

/// In-memory [MessageHistoryStorage] for unit and widget tests.
@visibleForTesting
class InMemoryMessageHistoryStorage implements MessageHistoryStorage {
  InMemoryMessageHistoryStorage({
    this.maxPerMessage = maxVersionsPerMessage,
    this.maxPerRoom = maxVersionsPerRoom,
  });

  final int maxPerMessage;
  final int maxPerRoom;
  final files = <String, InMemoryHistoryFile>{};
  final opened = <String>[];
  final keptOnly = <String>[];
  int deleteAllCalls = 0;
  InMemoryMessageHistoryStore? store;

  @override
  Future<MessageHistoryStore> open(String account) async {
    opened.add(account);
    return store = InMemoryMessageHistoryStore(
      file: files.putIfAbsent(account, InMemoryHistoryFile.new),
      maxPerMessage: maxPerMessage,
      maxPerRoom: maxPerRoom,
    );
  }

  @override
  Future<void> deleteOthers(String account) async {
    keptOnly.add(account);
    files.removeWhere((name, _) => name != account);
  }

  @override
  Future<void> deleteAll() async {
    deleteAllCalls++;
    files.clear();
    store = null;
  }
}
