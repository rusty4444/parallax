import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:matrix/matrix.dart';
import 'package:parallax/chat_backend.dart';
import 'package:parallax/chat_network.dart';
import 'package:parallax/features/message_history/message_history.dart';
import 'package:parallax/features/message_history/message_history_store.dart';
import 'package:parallax/room_events.dart';
import 'package:sqflite/sqflite.dart' as sqlite;

const _bridgedRoomId = '!wa:matrix.example';
const _nativeRoomId = '!native:matrix.example';
const _otherBridgedRoomId = '!tg:matrix.example';

class _Database extends Fake implements DatabaseApi {
  final cached = <String, List<Map<String, Object?>>>{};
  final reads = <String>[];

  @override
  Future<List<Event>> getEventList(
    Room room, {
    int start = 0,
    bool onlySending = false,
    int? limit,
  }) async {
    if (onlySending) return const [];
    reads.add(room.id);
    final events = cached[room.id] ?? const <Map<String, Object?>>[];
    final end = limit == null
        ? events.length
        : (start + limit).clamp(0, events.length);
    if (start >= events.length) return const [];
    return [
      for (final json in events.sublist(start, end)) Event.fromJson(json, room),
    ];
  }

  @override
  Future<Event?> getEventById(String eventId, Room room) async {
    for (final json in cached[room.id] ?? const <Map<String, Object?>>[]) {
      if (json['event_id'] == eventId) return Event.fromJson(json, room);
    }
    return null;
  }

  @override
  Future<List<Event>> getUnimportantRoomEventStatesForRoom(
    List<String> events,
    Room room,
  ) async => const [];

  @override
  Future<User?> getUser(String userId, Room room) async => null;

  @override
  Future<void> close() async {}
}

class _Client extends Client {
  _Client(_Database db)
    : super(
        'history-test',
        database: db,
        httpClient: MockClient((_) async => http.Response('{}', 500)),
      ) {
    homeserver = Uri.parse('https://matrix.example');
    accessToken = 'test-token';
  }

  String user = '@me:matrix.example';
  String device = 'DEVICE';

  @override
  String get userID => user;

  @override
  String get deviceID => device;
}

class _Access implements MatrixSdkAccess {
  _Access(this.client);
  final Client client;
  bool current = true;

  @override
  Client? get sdkClient => current ? client : null;

  @override
  bool isSessionCurrent(Client client) => current;
}

class _HybridBackend extends ChatBackend
    implements MatrixSdkAccess, MessageHistory {
  _HybridBackend(this._access, this._history);
  final _Access _access;
  final MessageHistory _history;

  @override
  Client? get sdkClient => _access.sdkClient;

  @override
  bool isSessionCurrent(Client client) => _access.isSessionCurrent(client);

  @override
  void ensureStarted() => _history.ensureStarted();

  @override
  Future<List<MessageVersion>> versionsOf(String roomId, String eventId) =>
      _history.versionsOf(roomId, eventId);

  @override
  Future<bool> hasHistory(String roomId, String eventId) =>
      _history.hasHistory(roomId, eventId);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Batch extends Fake implements sqlite.Batch {
  final ops = <(String, String, List<Object?>?)>[];
  int commits = 0;
  bool? noResult;

  @override
  void rawInsert(String sql, [List<Object?>? arguments]) =>
      ops.add(('insert', sql, arguments));

  @override
  void rawDelete(String sql, [List<Object?>? arguments]) =>
      ops.add(('delete', sql, arguments));

  @override
  Future<List<Object?>> commit({
    bool? exclusive,
    bool? noResult,
    bool? continueOnError,
  }) async {
    commits++;
    this.noResult = noResult;
    return const [];
  }
}

class _SqliteDatabase extends Fake implements sqlite.Database {
  final batches = <_Batch>[];
  var rows = <Map<String, Object?>>[];
  String? lastQuerySql;
  List<Object?>? lastQueryArgs;

  @override
  sqlite.Batch batch() {
    final batch = _Batch();
    batches.add(batch);
    return batch;
  }

  @override
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]) async {
    lastQuerySql = sql;
    lastQueryArgs = arguments;
    return rows;
  }
}

Room _addRoom(
  Client client,
  String id, {
  required bool bridged,
  String protocol = 'whatsapp',
  Membership membership = Membership.join,
}) {
  final room = Room(id: id, client: client, membership: membership);
  if (bridged) {
    room.setState(
      Event.fromJson({
        'event_id': '\$bridge-$id',
        'type': 'm.bridge',
        'state_key': 'bridge',
        'sender': '@whatsappbot:matrix.example',
        'origin_server_ts': 1,
        'room_id': id,
        'content': {
          'protocol': {'id': protocol},
          'bridgebot': '@whatsappbot:matrix.example',
        },
      }, room),
    );
  } else {
    room.setState(
      Event.fromJson({
        'event_id': '\$member-$id',
        'type': 'm.room.member',
        'state_key': '@alice:matrix.example',
        'sender': '@alice:matrix.example',
        'origin_server_ts': 1,
        'room_id': id,
        'content': {'membership': 'join', 'displayname': 'Alice'},
      }, room),
    );
  }
  client.rooms.add(room);
  return room;
}

Map<String, Object?> _msg(
  String id,
  String body, {
  String room = _bridgedRoomId,
  int ts = 1000,
  String sender = '@whatsapp_123:matrix.example',
  String msgtype = 'm.text',
  Map<String, Object?>? relatesTo,
  Map<String, Object?>? newContent,
  Map<String, Object?>? unsigned,
}) => {
  'event_id': id,
  'type': 'm.room.message',
  'sender': sender,
  'origin_server_ts': ts,
  'room_id': room,
  'content': {
    'msgtype': msgtype,
    'body': body,
    'm.relates_to': ?relatesTo,
    'm.new_content': ?newContent,
  },
  'unsigned': ?unsigned,
};

Map<String, Object?> _edit(
  String id,
  String targetId,
  String newBody, {
  String room = _bridgedRoomId,
  int ts = 2000,
  String sender = '@whatsapp_123:matrix.example',
  String msgtype = 'm.text',
}) => _msg(
  id,
  '* $newBody',
  room: room,
  ts: ts,
  sender: sender,
  msgtype: msgtype,
  relatesTo: {'rel_type': 'm.replace', 'event_id': targetId},
  newContent: {'msgtype': msgtype, 'body': newBody},
);

Map<String, Object?> _redaction(
  String id,
  String targetId, {
  String room = _bridgedRoomId,
  int ts = 3000,
  String sender = '@whatsapp_123:matrix.example',
}) => {
  'event_id': id,
  'type': 'm.room.redaction',
  'sender': sender,
  'origin_server_ts': ts,
  'room_id': room,
  'redacts': targetId,
  'content': <String, Object?>{},
};

StoredMessageVersion _stored(
  String roomId,
  String eventId,
  String versionEventId,
  String body,
  int ts, {
  String sender = '@whatsapp_123:matrix.example',
  String? senderName,
}) => StoredMessageVersion(
  roomId: roomId,
  eventId: eventId,
  versionEventId: versionEventId,
  sender: sender,
  senderName: senderName,
  body: body,
  msgtype: 'm.text',
  time: DateTime.fromMillisecondsSinceEpoch(ts),
);

void main() {
  group('ChatNetwork.isBridged', () {
    test('is false for matrix and unknown, true for all bridges', () {
      expect(ChatNetwork.matrix.isBridged, isFalse);
      expect(ChatNetwork.unknown.isBridged, isFalse);
      for (final network in ChatNetwork.values) {
        if (network == ChatNetwork.matrix || network == ChatNetwork.unknown) {
          continue;
        }
        expect(network.isBridged, isTrue, reason: network.name);
      }
    });
  });

  group('MessageHistoryStore', () {
    test('original upsert is idempotent and preserves seq', () async {
      final store = InMemoryMessageHistoryStore();
      await store.appendVersion(
        _stored(_bridgedRoomId, r'$orig', r'$orig', 'hello', 1000),
      );
      await store.appendVersion(
        _stored(_bridgedRoomId, r'$orig', r'$edit1', 'hello!', 1000),
      );
      // Upsert original again with updated display name; seq must stay before edit.
      await store.appendVersion(
        _stored(
          _bridgedRoomId,
          r'$orig',
          r'$orig',
          'hello',
          1000,
          senderName: 'Sam',
        ),
      );

      final versions = await store.versionsOf(_bridgedRoomId, r'$orig');
      expect(versions, hasLength(2));
      expect(versions[0].versionEventId, r'$orig');
      expect(versions[0].senderName, 'Sam');
      expect(versions[1].versionEventId, r'$edit1');
      expect(versions[0].seq, lessThan(versions[1].seq));
      expect(await store.hasVersions(_bridgedRoomId, r'$orig'), isTrue);
      expect(await store.hasVersions(_bridgedRoomId, r'$missing'), isFalse);
    });

    test('orders versions oldest to newest by (time, seq)', () async {
      final store = InMemoryMessageHistoryStore();
      await store.appendVersion(
        _stored(_bridgedRoomId, r'$m', r'$e2', 'third', 3000),
      );
      await store.appendVersion(
        _stored(_bridgedRoomId, r'$m', r'$m', 'first', 1000),
      );
      await store.appendVersion(
        _stored(_bridgedRoomId, r'$m', r'$e1a', 'second-a', 2000),
      );
      await store.appendVersion(
        _stored(_bridgedRoomId, r'$m', r'$e1b', 'second-b', 2000),
      );

      final versions = await store.versionsOf(_bridgedRoomId, r'$m');
      expect(versions.map((v) => v.body).toList(), [
        'first',
        'second-a',
        'second-b',
        'third',
      ]);
    });

    test(
      'enforces per-message cap of 30 versions evicting oldest by time/seq',
      () async {
        final store = InMemoryMessageHistoryStore();
        for (var i = 0; i < 35; i++) {
          await store.appendVersion(
            _stored(_bridgedRoomId, r'$m', '\$v$i', 'v$i', 1000 + i),
          );
        }
        final versions = await store.versionsOf(_bridgedRoomId, r'$m');
        expect(versions, hasLength(maxVersionsPerMessage));
        expect(versions.first.versionEventId, r'$v5');
        expect(versions.last.versionEventId, r'$v34');
      },
    );

    test(
      'enforces per-room cap of 3000 rows without evicting other rooms',
      () async {
        final store = InMemoryMessageHistoryStore();
        await store.appendVersion(
          _stored(_otherBridgedRoomId, r'$keep', r'$keep', 'keep me', 1),
        );
        final ops = [
          for (var i = 0; i < 3010; i++)
            HistoryAppendVersion(
              _stored(_bridgedRoomId, '\$m$i', '\$m$i', 'body $i', 1000 + i),
            ),
        ];
        await store.apply(ops);

        // Oldest 10 messages in _bridgedRoomId were evicted.
        expect(await store.hasVersions(_bridgedRoomId, r'$m0'), isFalse);
        expect(await store.hasVersions(_bridgedRoomId, r'$m9'), isFalse);
        expect(await store.hasVersions(_bridgedRoomId, r'$m10'), isTrue);
        expect(await store.hasVersions(_bridgedRoomId, r'$m3009'), isTrue);
        expect(
          store.file.rows.values.where((v) => v.roomId == _bridgedRoomId),
          hasLength(maxVersionsPerRoom),
        );
        // Other room untouched.
        expect(await store.hasVersions(_otherBridgedRoomId, r'$keep'), isTrue);
      },
    );

    test('deleteOthers removes stale accounts and keeps current', () async {
      final storage = InMemoryMessageHistoryStorage();
      final oldStore = await storage.open('account-old');
      await oldStore.appendVersion(
        _stored(_bridgedRoomId, r'$old', r'$old', 'old', 100),
      );
      await oldStore.close();

      await storage.deleteOthers('account-new');
      expect(storage.files.keys, isNot(contains('account-old')));

      final newStore = await storage.open('account-new');
      await newStore.appendVersion(
        _stored(_bridgedRoomId, r'$new', r'$new', 'new', 200),
      );
      await storage.deleteOthers('account-new');
      expect(storage.files.keys, ['account-new']);
      expect(await newStore.hasVersions(_bridgedRoomId, r'$new'), isTrue);
    });

    test(
      'SqfliteMessageHistoryStore batches insert and cap pruning atomically',
      () async {
        final db = _SqliteDatabase();
        final store = SqfliteMessageHistoryStore.forDatabase(db);
        await store.appendVersion(
          _stored(_bridgedRoomId, r'$m1', r'$m1', 'hi', 1000),
        );
        expect(db.batches, hasLength(1));
        final batch = db.batches.single;
        expect(batch.commits, 1);
        expect(batch.noResult, isTrue);
        expect(
          batch.ops.map((o) => o.$2),
          containsAll([
            SqfliteMessageHistoryStore.insertVersionSql,
            SqfliteMessageHistoryStore.pruneMessageSql,
            SqfliteMessageHistoryStore.pruneRoomSql,
          ]),
        );
      },
    );
  });

  group('historyOpsFor & bridged gating', () {
    late _Client client;
    late Room bridged;
    late Room native;

    setUp(() {
      client = _Client(_Database());
      bridged = _addRoom(client, _bridgedRoomId, bridged: true);
      native = _addRoom(client, _nativeRoomId, bridged: false);
    });

    test('archives text, notice, emote in bridged rooms only', () {
      for (final type in ['m.text', 'm.notice', 'm.emote']) {
        final ops = historyOpsFor(
          Event.fromJson(_msg('\$$type', 'hello', msgtype: type), bridged),
        );
        expect(ops, hasLength(1));
        final v = (ops.single as HistoryAppendVersion).version;
        expect(v.eventId, '\$$type');
        expect(v.versionEventId, '\$$type');
        expect(v.body, 'hello');
      }

      // Non-bridged native room is skipped.
      expect(
        historyOpsFor(
          Event.fromJson(_msg(r'$nat', 'hello', room: _nativeRoomId), native),
        ),
        isEmpty,
      );

      // Non-text msgtypes and local echoes are skipped.
      expect(
        historyOpsFor(
          Event.fromJson(_msg(r'$img', 'pic.jpg', msgtype: 'm.image'), bridged),
        ),
        isEmpty,
      );
      expect(
        historyOpsFor(Event.fromJson(_msg('local-echo', 'sending'), bridged)),
        isEmpty,
      );
    });

    test('strips reply fallback on originals and archives edits', () {
      final replyOps = historyOpsFor(
        Event.fromJson(
          _msg(
            r'$reply',
            '> <@bob:matrix.example> quoted\n\nactual reply',
            relatesTo: {
              'm.in_reply_to': {'event_id': r'$prev'},
            },
          ),
          bridged,
        ),
      );
      expect(
        (replyOps.single as HistoryAppendVersion).version.body,
        'actual reply',
      );

      final editOps = historyOpsFor(
        Event.fromJson(_edit(r'$e1', r'$reply', 'edited reply'), bridged),
      );
      expect(editOps, hasLength(1));
      final v = (editOps.single as HistoryAppendVersion).version;
      expect(v.eventId, r'$reply');
      expect(v.versionEventId, r'$e1');
      expect(v.body, 'edited reply');
    });

    test('redactions and redacted events are no-ops (archive preserved)', () {
      expect(
        historyOpsFor(Event.fromJson(_redaction(r'$red', r'$orig'), bridged)),
        isEmpty,
      );
      expect(
        historyOpsFor(
          Event.fromJson({
            'event_id': r'$orig',
            'type': 'm.room.message',
            'sender': '@whatsapp_123:matrix.example',
            'origin_server_ts': 1000,
            'room_id': _bridgedRoomId,
            'content': <String, Object?>{},
            'unsigned': {'redacted_because': _redaction(r'$red', r'$orig')},
          }, bridged),
        ),
        isEmpty,
      );
    });
  });

  group('MatrixMessageHistory live & backfill', () {
    test(
      'archives bridged live events, keeps history on redaction, skips native',
      () async {
        final db = _Database();
        final client = _Client(db);
        client.onSync.add(SyncUpdate(nextBatch: 's1'));
        final bridged = _addRoom(client, _bridgedRoomId, bridged: true);
        final native = _addRoom(client, _nativeRoomId, bridged: false);
        final storage = InMemoryMessageHistoryStorage();
        final history = MatrixMessageHistory(
          _Access(client),
          storage: storage,
          liveBatchDelay: Duration.zero,
        );
        history.ensureStarted();
        await history.idle;

        client.onTimelineEvent.add(
          Event.fromJson(_msg(r'$m1', 'initial text', ts: 1000), bridged),
        );
        client.onTimelineEvent.add(
          Event.fromJson(
            _edit(r'$e1', r'$m1', 'fixed typo', ts: 2000),
            bridged,
          ),
        );
        client.onTimelineEvent.add(
          Event.fromJson(_redaction(r'$r1', r'$m1', ts: 3000), bridged),
        );
        client.onTimelineEvent.add(
          Event.fromJson(
            _msg(r'$nat1', 'native secret', room: _nativeRoomId, ts: 1500),
            native,
          ),
        );
        await history.idle;

        expect(await history.hasHistory(_bridgedRoomId, r'$m1'), isTrue);
        final versions = await history.versionsOf(_bridgedRoomId, r'$m1');
        expect(versions.map((v) => v.body).toList(), [
          'initial text',
          'fixed typo',
        ]);
        expect(versions[0].isOriginal, isTrue);
        expect(versions[1].isOriginal, isFalse);

        // Native room was not archived.
        expect(await history.hasHistory(_nativeRoomId, r'$nat1'), isFalse);

        // Session cleared wipes the archive.
        client.onSessionCleared.add(SessionClearReason.logout);
        await Future<void>.delayed(Duration.zero);
        await history.idle;
        expect(storage.deleteAllCalls, 1);
        expect(storage.files, isEmpty);
      },
    );

    test(
      'backfill reads bridged rooms once and ignores native rooms',
      () async {
        final db = _Database();
        // Stored newest-first as the SDK does.
        db.cached[_bridgedRoomId] = [
          _edit(r'$e1', r'$orig', 'after edit', ts: 2000),
          _msg(r'$orig', 'before edit', ts: 1000),
        ];
        db.cached[_nativeRoomId] = [
          _msg(r'$n1', 'native msg', room: _nativeRoomId, ts: 1000),
        ];
        final client = _Client(db);
        client.onSync.add(SyncUpdate(nextBatch: 's1'));
        _addRoom(client, _bridgedRoomId, bridged: true);
        _addRoom(client, _nativeRoomId, bridged: false);

        final storage = InMemoryMessageHistoryStorage();
        final history = MatrixMessageHistory(
          _Access(client),
          storage: storage,
          liveBatchDelay: Duration.zero,
        );
        history.ensureStarted();
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await history.idle;

        expect(db.reads, [_bridgedRoomId]);
        final versions = await history.versionsOf(_bridgedRoomId, r'$orig');
        expect(versions.map((v) => v.body).toList(), [
          'before edit',
          'after edit',
        ]);
        expect(await history.hasHistory(_nativeRoomId, r'$n1'), isFalse);
      },
    );
  });

  group('loadMessageHistory', () {
    test(
      'merges archive and live aggregated edits, dedups, and sorts oldest to newest',
      () async {
        final db = _Database();
        // Live DB has original + edit1 + edit2 (edit2 was missed by archive).
        db.cached[_bridgedRoomId] = [
          _edit(r'$e2', r'$orig', 'third version (live only)', ts: 3000),
          _edit(r'$e1', r'$orig', 'second version', ts: 2000),
          _msg(r'$orig', 'first version', ts: 1000),
        ];
        final client = _Client(db);
        client.onSync.add(SyncUpdate(nextBatch: 's1'));
        final bridged = _addRoom(client, _bridgedRoomId, bridged: true);
        bridged.setState(
          Event.fromJson({
            'event_id': r'$mem1',
            'type': 'm.room.member',
            'state_key': '@whatsapp_123:matrix.example',
            'sender': '@whatsapp_123:matrix.example',
            'origin_server_ts': 1,
            'room_id': _bridgedRoomId,
            'content': {'membership': 'join', 'displayname': 'Jordan'},
          }, bridged),
        );

        final storage = InMemoryMessageHistoryStorage();
        final account = MatrixMessageHistory.accountHash(client);
        final preStore = await storage.open(account);
        // Archive has an earlier version ($e0) not in live DB, plus duplicate $e1.
        await preStore.appendVersion(
          _stored(_bridgedRoomId, r'$orig', r'$e0', 'archived edit', 1500),
        );
        await preStore.appendVersion(
          _stored(_bridgedRoomId, r'$orig', r'$e1', 'second version', 2000),
        );
        await preStore.close();

        final access = _Access(client);
        final history = MatrixMessageHistory(
          access,
          storage: storage,
          liveBatchDelay: Duration.zero,
        );
        final backend = _HybridBackend(access, history);

        final merged = await loadMessageHistory(
          backend,
          _bridgedRoomId,
          r'$orig',
        );
        expect(merged.map((v) => v.versionEventId).toList(), [
          r'$orig',
          r'$e0',
          r'$e1',
          r'$e2',
        ]);
        expect(merged.map((v) => v.body).toList(), [
          'first version',
          'archived edit',
          'second version',
          'third version (live only)',
        ]);
        expect(merged[0].isOriginal, isTrue);
        expect(merged.skip(1).every((v) => !v.isOriginal), isTrue);
        // Live sender display name fills in missing archive senderName on dedup.
        expect(merged[2].senderName, 'Jordan');
      },
    );

    test('returns archived versions when live event is redacted', () async {
      final db = _Database();
      db.cached[_bridgedRoomId] = [
        {
          'event_id': r'$del',
          'type': 'm.room.message',
          'sender': '@whatsapp_123:matrix.example',
          'origin_server_ts': 1000,
          'room_id': _bridgedRoomId,
          'content': <String, Object?>{},
          'unsigned': {
            'redacted_because': _redaction(r'$r1', r'$del', ts: 2500),
          },
        },
      ];
      final client = _Client(db);
      client.onSync.add(SyncUpdate(nextBatch: 's1'));
      _addRoom(client, _bridgedRoomId, bridged: true);

      final storage = InMemoryMessageHistoryStorage();
      final account = MatrixMessageHistory.accountHash(client);
      final preStore = await storage.open(account);
      await preStore.appendVersion(
        _stored(_bridgedRoomId, r'$del', r'$del', 'before deletion', 1000),
      );
      await preStore.close();

      final access = _Access(client);
      final history = MatrixMessageHistory(
        access,
        storage: storage,
        liveBatchDelay: Duration.zero,
      );
      final backend = _HybridBackend(access, history);

      final versions = await loadMessageHistory(
        backend,
        _bridgedRoomId,
        r'$del',
      );
      expect(versions, hasLength(1));
      expect(versions.single.body, 'before deletion');
      expect(versions.single.isOriginal, isTrue);
    });
  });
}
