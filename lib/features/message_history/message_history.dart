import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:matrix/matrix.dart' as matrix;

import '../../chat_backend.dart';
import '../../matrix_room_names.dart';
import '../../message_text.dart';
import '../../room_events.dart';
import 'message_history_store.dart';

/// One known version of a bridged message (either the original or an edit).
@immutable
class MessageVersion {
  const MessageVersion({
    required this.versionEventId,
    required this.sender,
    this.senderName,
    required this.body,
    this.formattedBody,
    this.msgtype,
    required this.time,
    required this.isOriginal,
  });

  final String versionEventId;
  final String sender;
  final String? senderName;
  final String body;
  final String? formattedBody;
  final String? msgtype;
  final DateTime time;
  final bool isOriginal;

  /// Display name if known, otherwise the Matrix user ID.
  String get senderLabel =>
      (senderName?.trim().isNotEmpty ?? false) ? senderName!.trim() : sender;
}

/// On-device archive of original and edited text messages in bridged chats so
/// users can inspect edit history and deleted messages.
abstract interface class MessageHistory {
  /// Starts archiving for the signed-in session (idempotent and cheap).
  void ensureStarted();

  /// Archived versions of `(roomId, eventId)`, ordered oldest to newest.
  Future<List<MessageVersion>> versionsOf(String roomId, String eventId);

  /// Whether at least one archived version exists for `(roomId, eventId)`.
  Future<bool> hasHistory(String roomId, String eventId);
}

final _histories = Expando<MessageHistory>('bridged message history');

/// Bridged message history for [backend], or null when it has no Matrix
/// session access.
MessageHistory? messageHistoryOf(ChatBackend backend) =>
    backend is MessageHistory
    ? backend as MessageHistory
    : backend is MatrixSdkAccess
    ? _histories[backend] ??= MatrixMessageHistory(backend as MatrixSdkAccess)
    : null;

const _archivableMsgTypes = {
  matrix.MessageTypes.Text,
  matrix.MessageTypes.Notice,
  matrix.MessageTypes.Emote,
};

String? _cachedSenderName(matrix.Room room, String senderId) {
  final member = room.getState(matrix.EventTypes.RoomMember, senderId);
  final name = member?.content['displayname'];
  return name is String && name.trim().isNotEmpty ? name.trim() : null;
}

String? _htmlFormattedBody(Map<Object?, Object?> content) {
  final format = content['format'];
  final formatted = content['formatted_body'];
  return format == 'org.matrix.custom.html' && formatted is String
      ? formatted
      : null;
}

StoredMessageVersion? _storedFromOriginal(matrix.Event event) {
  if (event.redacted) return null;
  if (!event.eventId.startsWith(r'$')) return null;
  if (event.type != matrix.EventTypes.Message) return null;
  if (event.relationshipType == matrix.RelationshipTypes.edit) return null;
  final msgtype = event.messageType;
  if (!_archivableMsgTypes.contains(msgtype)) return null;
  final raw = event.content['body'];
  if (raw is! String) return null;
  final body = visibleMessageBody(
    raw,
    isReply: event.inReplyToEventId(includingFallback: false) != null,
  );
  if (body.trim().isEmpty) return null;
  return StoredMessageVersion(
    roomId: event.room.id,
    eventId: event.eventId,
    versionEventId: event.eventId,
    sender: event.senderId,
    senderName: _cachedSenderName(event.room, event.senderId),
    body: body,
    formattedBody: _htmlFormattedBody(event.content),
    msgtype: msgtype,
    time: event.originServerTs,
  );
}

StoredMessageVersion? _storedFromEdit(matrix.Event event) {
  if (event.redacted) return null;
  if (!event.eventId.startsWith(r'$')) return null;
  if (event.type != matrix.EventTypes.Message) return null;
  if (event.relationshipType != matrix.RelationshipTypes.edit) return null;
  final target = event.relationshipEventId;
  if (target == null || target.isEmpty) return null;
  final replacement = event.content['m.new_content'];
  if (replacement is! Map) return null;
  final msgtype = replacement['msgtype'];
  final body = replacement['body'];
  if (body is! String ||
      msgtype is! String ||
      !_archivableMsgTypes.contains(msgtype)) {
    return null;
  }
  if (body.trim().isEmpty) return null;
  return StoredMessageVersion(
    roomId: event.room.id,
    eventId: target,
    versionEventId: event.eventId,
    sender: event.senderId,
    senderName: _cachedSenderName(event.room, event.senderId),
    body: body,
    formattedBody: _htmlFormattedBody(replacement),
    msgtype: msgtype,
    time: event.originServerTs,
  );
}

/// Archive operations derived from one timeline event. Only events in bridged
/// rooms are archived. Redactions are no-ops so prior versions are preserved.
List<HistoryOp> historyOpsFor(matrix.Event event) {
  if (!event.room.parallaxNetwork.isBridged) return const [];
  if (event.type == matrix.EventTypes.Redaction) return const [];
  if (event.redacted) return const [];
  if (!event.eventId.startsWith(r'$')) return const [];
  if (event.type != matrix.EventTypes.Message) return const [];

  final stored = event.relationshipType == matrix.RelationshipTypes.edit
      ? _storedFromEdit(event)
      : _storedFromOriginal(event);
  return stored == null ? const [] : [HistoryAppendVersion(stored)];
}

/// [MessageHistory] fed by the SDK's timeline and history streams, plus a
/// bounded one-time backfill of bridged rooms from the SDK's local event store.
class MatrixMessageHistory implements MessageHistory {
  MatrixMessageHistory(
    this._access, {
    this._storage = const SqfliteMessageHistoryStorage(),
    this.backfillRooms = 100,
    this.backfillEventsPerRoom = 300,
    this.firstSyncTimeout = const Duration(seconds: 30),
    this.liveBatchDelay = const Duration(milliseconds: 250),
  });

  final MatrixSdkAccess _access;
  final MessageHistoryStorage _storage;
  final int backfillRooms;
  final int backfillEventsPerRoom;
  final Duration firstSyncTimeout;
  final Duration liveBatchDelay;

  matrix.Client? _client;
  String? _session;
  final _subscriptions = <StreamSubscription<Object?>>[];
  String? _account;
  Future<MessageHistoryStore?>? _store;
  Future<void> _io = Future<void>.value();
  int _epoch = 0;
  final _pending = <({String account, int epoch, HistoryOp op})>[];
  Future<void>? _draining;
  Timer? _flushTimer;
  final _backfilled = <String>{};

  Uri? _hashedHomeserver;
  String? _hashedUser;
  String? _hashedDevice;
  String? _hashed;

  /// Stable, non-reversible archive file name for one signed-in session.
  static String accountHash(matrix.Client client) => sha256
      .convert(
        utf8.encode(
          jsonEncode(['${client.homeserver}', client.userID, client.deviceID]),
        ),
      )
      .toString()
      .substring(0, 32);

  String _accountOf(matrix.Client client) {
    final homeserver = client.homeserver;
    final user = client.userID;
    final device = client.deviceID;
    final hashed = _hashed;
    if (hashed != null &&
        homeserver == _hashedHomeserver &&
        user == _hashedUser &&
        device == _hashedDevice) {
      return hashed;
    }
    _hashedHomeserver = homeserver;
    _hashedUser = user;
    _hashedDevice = device;
    return _hashed = accountHash(client);
  }

  /// Completes when queued archive writes, including live events still waiting
  /// for [liveBatchDelay], have been applied (for tests).
  @visibleForTesting
  Future<void> get idle async {
    while (_draining != null || _flushTimer != null) {
      if (_flushTimer != null) _drain();
      await _draining;
    }
    await _io;
  }

  matrix.Client? _currentClient() {
    final client = _access.sdkClient;
    if (client == null ||
        client.userID == null ||
        !_access.isSessionCurrent(client)) {
      return null;
    }
    return client;
  }

  Future<T> _serial<T>(Future<T> Function() task) {
    final result = _io.then((_) => task());
    _io = result.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return result;
  }

  @override
  void ensureStarted() {
    final client = _currentClient();
    if (client == null) return;
    if (!identical(client, _client)) _attach(client);
    final session = '${client.homeserver}|${client.userID}|${client.deviceID}';
    if (session == _session && _store != null) return;
    _session = session;
    unawaited(_prepare(client).catchError((Object _) {}));
  }

  void _attach(matrix.Client client) {
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    _subscriptions
      ..clear()
      ..add(client.onTimelineEvent.stream.listen((e) => _onEvent(client, e)))
      ..add(client.onHistoryEvent.stream.listen((e) => _onEvent(client, e)))
      ..add(
        // ignore: deprecated_member_use
        client.onEvent.stream.listen((update) {
          if (update.type != matrix.EventUpdateType.decryptedTimelineQueue) {
            return;
          }
          final room = client.getRoomById(update.roomID);
          if (room == null) return;
          final matrix.Event event;
          try {
            event = matrix.Event.fromJson(update.content, room);
          } catch (_) {
            return;
          }
          _onEvent(client, event);
        }),
      )
      ..add(
        client.onSessionCleared.stream.listen((_) {
          _backfilled.clear();
          unawaited(_wipe().catchError((Object _) {}));
        }),
      );
    _client = client;
  }

  Future<void> _prepare(matrix.Client client) async {
    if (!_access.isSessionCurrent(client) || client.userID == null) return;
    final account = _accountOf(client);
    final store = await _storeFor(account);
    if (store == null || !_access.isSessionCurrent(client)) return;
    if (_backfilled.add(account)) await _backfill(client, account);
  }

  Future<MessageHistoryStore?> _storeFor(String account) {
    final existing = _store;
    if (_account == account && existing != null) return existing;
    _account = account;
    final epoch = _epoch;
    late final Future<MessageHistoryStore?> opening;
    opening =
        _serial(() async {
          try {
            await (await existing)?.close();
          } catch (_) {}
          if (epoch != _epoch || _account != account) return null;
          try {
            await _storage.deleteOthers(account);
            final store = await _storage.open(account);
            if (epoch != _epoch || _account != account) {
              await store.close();
              return null;
            }
            return store;
          } catch (_) {
            return null;
          }
        }).then((store) {
          if (store == null && identical(_store, opening)) _store = null;
          return store;
        });
    return _store = opening;
  }

  void _onEvent(matrix.Client client, matrix.Event event) {
    if (!_access.isSessionCurrent(client) || client.userID == null) return;
    final List<HistoryOp> ops;
    try {
      ops = historyOpsFor(event);
    } catch (_) {
      return;
    }
    if (ops.isEmpty) return;
    final account = _accountOf(client);
    for (final op in ops) {
      _pending.add((account: account, epoch: _epoch, op: op));
    }
    if (_draining == null) {
      _flushTimer ??= Timer(liveBatchDelay, _drain);
    }
  }

  void _drain() {
    _flushTimer?.cancel();
    _flushTimer = null;
    if (_draining != null) return;
    _draining = _drainPending().whenComplete(() {
      _draining = null;
      if (_pending.isNotEmpty) _drain();
    });
  }

  Future<void> _drainPending() async {
    while (_pending.isNotEmpty) {
      final batch = List.of(_pending);
      _pending.clear();
      final account = batch.first.account;
      final epoch = _epoch;
      final ops = [
        for (final item in batch)
          if (item.epoch == epoch && item.account == account) item.op,
      ];
      _pending.insertAll(0, [
        for (final item in batch)
          if (item.epoch == epoch && item.account != account) item,
      ]);
      if (ops.isEmpty) continue;
      final store = await _storeFor(account);
      if (store == null || epoch != _epoch) continue;
      try {
        await store.apply(ops);
      } catch (_) {}
    }
  }

  Future<void> _backfill(matrix.Client client, String account) async {
    final epoch = _epoch;
    bool current() => epoch == _epoch && _access.isSessionCurrent(client);
    await _firstSync(client);
    if (!current()) return;
    final store = await _storeFor(account);
    if (store == null || !current()) return;
    final Set<String> done;
    try {
      done = await store.backfilledRooms();
    } catch (_) {
      return;
    }
    if (!current()) return;
    final rooms = client.rooms
        .where(
          (room) =>
              room.membership == matrix.Membership.join &&
              room.parallaxNetwork.isBridged,
        )
        .take(backfillRooms)
        .where((room) => !done.contains(room.id))
        .toList();
    for (final room in rooms) {
      await Future<void>.delayed(Duration.zero);
      if (!current()) return;
      List<matrix.Event> events;
      try {
        events = await client.database.getEventList(
          room,
          limit: backfillEventsPerRoom,
        );
      } catch (_) {
        continue;
      }
      if (!current()) return;
      for (final event in events.reversed) {
        try {
          for (final op in historyOpsFor(event)) {
            _pending.add((account: account, epoch: epoch, op: op));
          }
        } catch (_) {}
      }
      _pending.add((
        account: account,
        epoch: epoch,
        op: HistoryRoomBackfilled(room.id),
      ));
      _drain();
      await _draining;
    }
  }

  Future<void> _firstSync(matrix.Client client) async {
    if (client.onSync.value != null) return;
    final synced = Completer<void>();
    void done([Object? _]) {
      if (!synced.isCompleted) synced.complete();
    }

    final subscription = client.onSync.stream.listen(done, onError: done);
    final timer = Timer(firstSyncTimeout, done);
    try {
      await synced.future;
    } finally {
      timer.cancel();
      unawaited(subscription.cancel());
    }
  }

  Future<void> _wipe() async {
    _epoch++;
    _flushTimer?.cancel();
    _flushTimer = null;
    _pending.clear();
    final store = _store;
    _store = null;
    _account = null;
    final draining = _draining;
    if (draining != null) await draining.catchError((Object _) {});
    await _serial(() async {
      try {
        await (await store)?.close();
      } catch (_) {}
      await _storage.deleteAll();
    });
  }

  Future<void> _flushPending() async {
    while (_draining != null || _flushTimer != null) {
      if (_flushTimer != null) _drain();
      await _draining;
    }
  }

  @override
  Future<List<MessageVersion>> versionsOf(String roomId, String eventId) async {
    final client = _currentClient();
    if (client == null) return const [];
    ensureStarted();
    await _flushPending();
    if (!_access.isSessionCurrent(client)) return const [];
    final store = await _storeFor(_accountOf(client));
    if (store == null || !_access.isSessionCurrent(client)) return const [];
    final rows = await store.versionsOf(roomId, eventId);
    if (!_access.isSessionCurrent(client) || rows.isEmpty) return const [];
    final room = client.getRoomById(roomId);
    return [
      for (var i = 0; i < rows.length; i++)
        MessageVersion(
          versionEventId: rows[i].versionEventId,
          sender: rows[i].sender,
          senderName:
              rows[i].senderName ??
              (room == null ? null : _cachedSenderName(room, rows[i].sender)),
          body: rows[i].body,
          formattedBody: rows[i].formattedBody,
          msgtype: rows[i].msgtype,
          time: rows[i].time,
          isOriginal: i == 0,
        ),
    ];
  }

  @override
  Future<bool> hasHistory(String roomId, String eventId) async {
    final client = _currentClient();
    if (client == null) return false;
    ensureStarted();
    await _flushPending();
    if (!_access.isSessionCurrent(client)) return false;
    final store = await _storeFor(_accountOf(client));
    if (store == null || !_access.isSessionCurrent(client)) return false;
    return store.hasVersions(roomId, eventId);
  }
}

MessageVersion _toMessageVersion(
  StoredMessageVersion stored, {
  required bool isOriginal,
}) => MessageVersion(
  versionEventId: stored.versionEventId,
  sender: stored.sender,
  senderName: stored.senderName,
  body: stored.body,
  formattedBody: stored.formattedBody,
  msgtype: stored.msgtype,
  time: stored.time,
  isOriginal: isOriginal,
);

/// Loads the best available version list for `(roomId, eventId)`:
/// starts from the local archive ([messageHistoryOf]), supplements with live
/// SDK event + aggregated edits when available, deduplicates by
/// [MessageVersion.versionEventId], sorts oldest to newest, and marks the
/// earliest version as original.
Future<List<MessageVersion>> loadMessageHistory(
  ChatBackend backend,
  String roomId,
  String eventId,
) async {
  final archived = <MessageVersion>[];
  final history = messageHistoryOf(backend);
  if (history != null) {
    try {
      archived.addAll(await history.versionsOf(roomId, eventId));
    } catch (_) {}
  }

  final live = <MessageVersion>[];
  if (backend is MatrixSdkAccess) {
    final access = backend as MatrixSdkAccess;
    final client = access.sdkClient;
    if (client != null && access.isSessionCurrent(client)) {
      final room = client.getRoomById(roomId);
      if (room != null) {
        matrix.Timeline? timeline;
        try {
          timeline = await room.getTimeline();
        } catch (_) {}
        try {
          if (access.isSessionCurrent(client)) {
            matrix.Event? event;
            try {
              event = timeline != null
                  ? await timeline.getEventById(eventId)
                  : await room.getEventById(eventId);
            } catch (_) {}
            if (event != null && access.isSessionCurrent(client)) {
              final original = _storedFromOriginal(event);
              if (original != null) {
                live.add(_toMessageVersion(original, isOriginal: true));
              }
              if (timeline != null) {
                for (final edit in event.aggregatedEvents(
                  timeline,
                  matrix.RelationshipTypes.edit,
                )) {
                  final edited = _storedFromEdit(edit);
                  if (edited != null) {
                    live.add(_toMessageVersion(edited, isOriginal: false));
                  }
                }
              }
              // Bundled server aggregation fallback (`unsigned.m.relations.m.replace`).
              final relations = event.unsigned?['m.relations'];
              final bundled = relations is Map ? relations['m.replace'] : null;
              if (bundled is Map) {
                try {
                  final bundledEvent = matrix.Event.fromJson(
                    Map<String, Object?>.from(bundled),
                    room,
                  );
                  final edited = _storedFromEdit(bundledEvent);
                  if (edited != null) {
                    live.add(_toMessageVersion(edited, isOriginal: false));
                  }
                } catch (_) {}
              }
            }
          }
        } finally {
          timeline?.cancelSubscriptions();
        }
      }
    }
  }

  final archiveOrder = <String, int>{};
  final byId = <String, MessageVersion>{};
  for (var i = 0; i < archived.length; i++) {
    final version = archived[i];
    archiveOrder[version.versionEventId] = i;
    byId[version.versionEventId] = version;
  }
  for (final version in live) {
    final existing = byId[version.versionEventId];
    if (existing == null ||
        (existing.senderName == null && version.senderName != null)) {
      byId[version.versionEventId] = version;
    }
  }
  if (byId.isEmpty) return const [];

  final merged = byId.values.toList()
    ..sort((a, b) {
      final timeCmp = a.time.millisecondsSinceEpoch.compareTo(
        b.time.millisecondsSinceEpoch,
      );
      if (timeCmp != 0) return timeCmp;
      if (a.versionEventId == eventId && b.versionEventId != eventId) return -1;
      if (b.versionEventId == eventId && a.versionEventId != eventId) return 1;
      final aOrder = archiveOrder[a.versionEventId];
      final bOrder = archiveOrder[b.versionEventId];
      if (aOrder != null && bOrder != null) return aOrder.compareTo(bOrder);
      return a.versionEventId.compareTo(b.versionEventId);
    });

  return [
    for (var i = 0; i < merged.length; i++)
      MessageVersion(
        versionEventId: merged[i].versionEventId,
        sender: merged[i].sender,
        senderName: merged[i].senderName,
        body: merged[i].body,
        formattedBody: merged[i].formattedBody,
        msgtype: merged[i].msgtype,
        time: merged[i].time,
        isOriginal: i == 0,
      ),
  ];
}
