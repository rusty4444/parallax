import '../../chat_backend.dart';
import '../../room_events.dart';
import 'jitsi_widget.dart';
import 'matrix_jitsi_features.dart';

/// Feature interface for detecting and joining Jitsi call widgets in a room.
///
/// Live backends are wrapped via [MatrixSdkAccess] + [WidgetsFeatures]; test
/// fakes implement [JitsiFeatures] directly.
abstract interface class JitsiFeatures {
  /// Validated active Jitsi widgets in [roomId], primary call first.
  List<JitsiWidget> roomJitsiCalls(String roomId);

  /// Room IDs whose Jitsi widget state may have changed (broadcast).
  Stream<String> get jitsiChanges;

  /// Whether the user is joined to [roomId] and able to open its Jitsi call.
  bool canJoinJitsiCall(String roomId);

  /// Display name to pass to Jitsi for the current user in [roomId].
  String displayNameForRoom(String roomId);
}

final _matrixFeatures = Expando<JitsiFeatures>('jitsiFeatures');

/// Resolves Jitsi call support for [backend], or null when unavailable.
JitsiFeatures? jitsiFeaturesOf(ChatBackend backend) {
  if (backend is JitsiFeatures) return backend as JitsiFeatures;
  if (backend is MatrixSdkAccess && backend is RoomEventFeatures) {
    return _matrixFeatures[backend] ??= MatrixJitsiFeatures(backend);
  }
  return null;
}
