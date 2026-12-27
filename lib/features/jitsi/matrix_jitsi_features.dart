import 'dart:async';

import 'package:matrix/matrix.dart' as matrix;

import '../../chat_backend.dart';
import '../../room_events.dart';
import '../widgets_host/widgets_host.dart';
import 'jitsi_features.dart';
import 'jitsi_widget.dart';

/// Matrix SDK implementation of [JitsiFeatures], reusing [WidgetsFeatures].
class MatrixJitsiFeatures implements JitsiFeatures {
  MatrixJitsiFeatures(this._backend) {
    assert(_backend is MatrixSdkAccess && _backend is RoomEventFeatures);
  }

  final ChatBackend _backend;

  MatrixSdkAccess get _access => _backend as MatrixSdkAccess;

  matrix.Client? get _client {
    final client = _access.sdkClient;
    return client != null && _access.isSessionCurrent(client) ? client : null;
  }

  @override
  List<JitsiWidget> roomJitsiCalls(String roomId) {
    final client = _client;
    final room = client?.getRoomById(roomId);
    if (room == null || room.membership != matrix.Membership.join) {
      return const [];
    }
    final widgets =
        widgetsFeaturesOf(_backend)?.roomWidgets(roomId) ?? const [];
    final entries = <(JitsiWidget, DateTime)>[];
    for (final w in widgets) {
      if (!isJitsiWidgetType(w.type)) continue;
      final jitsi = JitsiWidget.fromFields(
        id: w.id,
        type: w.type,
        data: w.data,
        name: w.name,
        stateType: w.stateType,
      );
      if (jitsi == null) continue;
      final state = room.states[w.stateType]?[w.id];
      final ts = state is matrix.MatrixEvent
          ? state.originServerTs
          : DateTime.fromMillisecondsSinceEpoch(0);
      entries.add((jitsi, ts));
    }
    entries.sort((a, b) => b.$2.compareTo(a.$2));
    final seenIds = <String>{};
    return [
      for (final entry in entries)
        if (seenIds.add(entry.$1.id)) entry.$1,
    ];
  }

  @override
  bool canJoinJitsiCall(String roomId) {
    final room = _client?.getRoomById(roomId);
    return room != null && room.membership == matrix.Membership.join;
  }

  @override
  String displayNameForRoom(String roomId) {
    final client = _client;
    final userId = client?.userID;
    if (client == null || userId == null) return '';
    final room = client.getRoomById(roomId);
    final raw = room
        ?.getState(matrix.EventTypes.RoomMember, userId)
        ?.content['displayname'];
    if (raw is String && raw.trim().isNotEmpty) return raw.trim();
    return userId;
  }

  late final _changes = StreamController<String>.broadcast(
    onListen: _bind,
    onCancel: _maybeUnbind,
  );
  matrix.Client? _boundClient;
  StreamSubscription<Object?>? _stateSubscription;
  bool _watchingBackend = false;

  @override
  Stream<String> get jitsiChanges => _changes.stream;

  void _bind() {
    if (!_watchingBackend) {
      _watchingBackend = true;
      _backend.addListener(_rebind);
    }
    _rebind();
  }

  void _rebind() {
    final client = _client;
    if (identical(client, _boundClient)) return;
    unawaited(_stateSubscription?.cancel());
    _stateSubscription = null;
    _boundClient = client;
    if (client == null) return;
    _stateSubscription = client.onRoomState.stream.listen((update) {
      final type = update.state.type;
      if ((type == MatrixWidget.roomStateType ||
              type == MatrixWidget.newStateType) &&
          _access.isSessionCurrent(client)) {
        _changes.add(update.roomId);
      }
    });
  }

  void _maybeUnbind() {
    if (_changes.hasListener) return;
    if (_watchingBackend) {
      _watchingBackend = false;
      _backend.removeListener(_rebind);
    }
    unawaited(_stateSubscription?.cancel());
    _stateSubscription = null;
    _boundClient = null;
  }
}
