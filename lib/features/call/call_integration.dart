import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'call_ringer.dart';
import 'call_strings.dart';

/// Semantic kind of an audio output route.
enum AudioOutputKind {
  speaker,
  earpiece,
  bluetooth,
  wired,
  usb,
  other;

  static AudioOutputKind parse(String? raw, {String? fallbackType}) {
    switch (raw?.toLowerCase()) {
      case 'speaker':
        return AudioOutputKind.speaker;
      case 'earpiece':
        return AudioOutputKind.earpiece;
      case 'bluetooth':
        return AudioOutputKind.bluetooth;
      case 'wired':
        return AudioOutputKind.wired;
      case 'usb':
        return AudioOutputKind.usb;
    }
    final type = fallbackType?.toLowerCase() ?? '';
    if (type.contains('speaker')) return AudioOutputKind.speaker;
    if (type.contains('earpiece')) return AudioOutputKind.earpiece;
    if (type.contains('bluetooth')) return AudioOutputKind.bluetooth;
    if (type.contains('usb')) return AudioOutputKind.usb;
    if (type.contains('headphone') || type.contains('wired')) {
      return AudioOutputKind.wired;
    }
    return AudioOutputKind.other;
  }
}

/// One audio output device reported by the platform.
@immutable
class AudioOutput {
  const AudioOutput({
    required this.id,
    required this.name,
    required this.type,
    this.kind = AudioOutputKind.other,
    this.selected = false,
  });

  final int id;
  final String name;
  final String type;
  final AudioOutputKind kind;
  final bool selected;

  AudioOutput copyWith({bool? selected}) => AudioOutput(
    id: id,
    name: name,
    type: type,
    kind: kind,
    selected: selected ?? this.selected,
  );
}

/// Call events raised natively (notification Answer/Decline, Telecom
/// Bluetooth headset controls, ongoing-call Hang up, PiP Mute/Hang up).
@immutable
sealed class NativeCallEvent {
  const NativeCallEvent();
}

@immutable
final class NativeCallAnswer extends NativeCallEvent {
  const NativeCallAnswer({
    required this.roomId,
    this.eventId = '',
    this.audioOnly = false,
    this.isLocked = false,
  });

  final String roomId;
  final String eventId;
  final bool audioOnly;
  final bool isLocked;
}

@immutable
final class NativeCallDecline extends NativeCallEvent {
  const NativeCallDecline({required this.roomId, this.eventId = ''});

  final String roomId;
  final String eventId;
}

@immutable
final class NativeCallHangUp extends NativeCallEvent {
  const NativeCallHangUp({this.roomId = ''});

  final String roomId;
}

@immutable
final class NativeCallToggleMute extends NativeCallEvent {
  const NativeCallToggleMute({required this.muted});

  final bool muted;
}

/// Parses one native call action map sent over `parallax/call_integration`.
NativeCallEvent? parseNativeCallEvent(Object? raw) {
  if (raw is! Map) return null;
  final action = raw['action'];
  if (action is! String) return null;
  final roomId = raw['roomId'] is String ? raw['roomId'] as String : '';
  final eventId = raw['eventId'] is String ? raw['eventId'] as String : '';
  return switch (action) {
    'answer' when roomId.isNotEmpty => NativeCallAnswer(
      roomId: roomId,
      eventId: eventId,
      audioOnly: raw['audioOnly'] == true,
      isLocked: raw['isLocked'] == true,
    ),
    'decline' when roomId.isNotEmpty => NativeCallDecline(
      roomId: roomId,
      eventId: eventId,
    ),
    'hangUp' => NativeCallHangUp(roomId: roomId),
    'toggleMute' => NativeCallToggleMute(muted: raw['muted'] == true),
    _ => null,
  };
}

/// Dart bridge to the native call integration (Android):
/// - Incoming call CallStyle notification, lock-screen UI, ringtone/DND,
///   timeout and Telecom reporting.
/// - Self-managed Telecom outgoing/ongoing call lifecycle.
/// - Ongoing-call foreground notification with Hang up.
/// - Picture-in-picture with Mute / Hang up actions and mode callbacks.
/// - In-call audio routing.
/// On other platforms the calls are inert no-ops.
class CallIntegration {
  static const channel = MethodChannel('parallax/call_integration');

  static bool get _android =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Whether the current platform supports native picture-in-picture for calls.
  static bool get supportsPip => _android;

  /// Whether the current platform allows the app to switch audio routes.
  static bool get supportsAudioRouting => _android;

  /// True while the Android activity is currently in picture-in-picture mode.
  static final inPipMode = ValueNotifier<bool>(false);

  /// Whether Android currently has a foreground MainActivity attached.
  /// Defaults to true (tests and non-Android); updated from native
  /// `attachActivity` / `detachActivity` and [refreshActivityState].
  static final hasForegroundActivity = ValueNotifier<bool>(true);

  static final _events = StreamController<NativeCallEvent>.broadcast();
  static final _audioChanged = StreamController<void>.broadcast();
  static bool _listening = false;

  /// Stream of native call actions (Answer, Decline, Hang up, Toggle mute).
  static Stream<NativeCallEvent> get events {
    ensureListening();
    return _events.stream;
  }

  /// Fires when connected audio output devices change during a call.
  static Stream<void> get audioOutputsChanged {
    ensureListening();
    return _audioChanged.stream;
  }

  /// Installs the Kotlin -> Dart callback handler once.
  static void ensureListening() {
    if (_listening || !_android) return;
    try {
      channel.setMethodCallHandler(_handleNativeCall);
      _listening = true;
    } catch (_) {
      // No Flutter ServicesBinding (pure Dart unit tests).
    }
  }

  static Future<Object?> _handleNativeCall(MethodCall call) async {
    switch (call.method) {
      case 'callAction':
        final event = parseNativeCallEvent(call.arguments);
        if (event != null) _events.add(event);
      case 'pipModeChanged':
        final args = call.arguments;
        final inPip = args is Map && args['inPip'] == true;
        inPipMode.value = inPip;
      case 'activityChanged':
        final args = call.arguments;
        hasForegroundActivity.value = args is Map && args['attached'] == true;
      case 'audioOutputsChanged':
        _audioChanged.add(null);
    }
    return null;
  }

  /// Notifies the in-app call overlay that a ringing call was declined from a
  /// non-native local notification action (iOS/macOS/Android fallback).
  static void dispatchLocalDecline(String roomId, String eventId) {
    if (roomId.isEmpty) return;
    _events.add(NativeCallDecline(roomId: roomId, eventId: eventId));
  }

  /// Injects a native event directly (for unit and widget tests).
  @visibleForTesting
  static void emitTestEvent(NativeCallEvent event) {
    _events.add(event);
  }

  /// Notifies audio output listeners (for tests).
  @visibleForTesting
  static void emitTestAudioChanged() {
    _audioChanged.add(null);
  }

  /// Resets test-only state.
  @visibleForTesting
  static void resetForTest() {
    inPipMode.value = false;
    hasForegroundActivity.value = true;
  }

  static Future<bool> enterPip({
    bool muted = false,
    Map<String, String>? labels,
  }) async {
    if (!_android) return false;
    ensureListening();
    try {
      return await channel.invokeMethod<bool>('enterPip', {
            'muted': muted,
            'labels': labels ?? nativeCallLabels(),
          }) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<bool> setAutoPip(
    bool enabled, {
    bool muted = false,
    Map<String, String>? labels,
  }) async {
    if (!_android) return false;
    ensureListening();
    try {
      return await channel.invokeMethod<bool>('setAutoPip', {
            'enabled': enabled,
            'muted': muted,
            'labels': labels ?? nativeCallLabels(),
          }) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<bool> setMicrophoneMute(bool muted) async {
    if (!_android) return false;
    try {
      return await channel.invokeMethod<bool>('setMicrophoneMute', {
            'muted': muted,
          }) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<List<AudioOutput>> audioOutputs() async {
    if (!_android) return const [];
    try {
      final list = await channel.invokeMethod<List<dynamic>>('audioOutputs');
      return [
        for (final item in list ?? const [])
          if (item is Map)
            AudioOutput(
              id: (item['id'] as num?)?.toInt() ?? 0,
              name: item['name'] as String? ?? 'Audio device',
              type: item['type'] as String? ?? '',
              kind: AudioOutputKind.parse(
                item['kind'] as String?,
                fallbackType: item['type'] as String?,
              ),
              selected: item['selected'] == true,
            ),
      ];
    } on PlatformException {
      return const [];
    } on MissingPluginException {
      return const [];
    }
  }

  static Future<bool> setAudioOutput(int id) async {
    if (!_android) return false;
    try {
      return await channel.invokeMethod<bool>('setAudioOutput', {'id': id}) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Queries Android for whether a foreground MainActivity is attached and
  /// updates [hasForegroundActivity]. Safe no-op on other platforms and tests.
  static Future<bool> refreshActivityState() async {
    if (!_android) return true;
    try {
      final attached = await channel.invokeMethod<bool>('hasActivity');
      if (attached != null) hasForegroundActivity.value = attached;
      return hasForegroundActivity.value;
    } on PlatformException {
      return hasForegroundActivity.value;
    } on MissingPluginException {
      return hasForegroundActivity.value;
    }
  }

  /// Queries Android DND + ringer mode so foreground ringing respects both.
  static Future<RingAlertMode> ringMode() async {
    if (!_android) return RingAlertMode.ring;
    try {
      final mode = await channel.invokeMethod<String>('ringMode');
      return switch (mode) {
        'silent' => RingAlertMode.silent,
        'vibrate' => RingAlertMode.vibrateOnly,
        _ => RingAlertMode.ring,
      };
    } on PlatformException {
      return RingAlertMode.ring;
    } on MissingPluginException {
      return RingAlertMode.ring;
    }
  }

  /// Shows the Android incoming-call notification / lock-screen UI, starts
  /// ringtone + vibration (respecting DND), schedules the ring timeout and
  /// reports the call to self-managed Telecom. Returns true when handled
  /// natively, false when unavailable (non-Android or unbound isolate).
  static Future<bool> showIncomingCall(
    String name, {
    String roomId = '',
    String eventId = '',
    bool audioOnly = false,
    Duration timeout = const Duration(seconds: 30),
    bool isLocked = false,
    bool hideDetails = false,
    bool playRingtone = true,
    bool showNotification = true,
    Map<String, String>? labels,
  }) async {
    if (!_android) return false;
    ensureListening();
    try {
      return await channel.invokeMethod<bool>('showIncomingCall', {
            'roomId': roomId,
            'eventId': eventId,
            'name': name,
            'audioOnly': audioOnly,
            'timeoutMs': timeout.inMilliseconds,
            'isLocked': isLocked,
            'hideDetails': hideDetails,
            'playRingtone': playRingtone,
            'showNotification': showNotification,
            'labels': labels ?? nativeCallLabels(),
          }) ??
          true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> dismissIncomingCall({String? roomId}) async {
    if (!_android) return;
    try {
      await channel.invokeMethod<void>('dismissIncomingCall', {
        'roomId': ?roomId,
      });
    } catch (_) {
      // Best effort (other platforms, unbound isolate, or pure Dart tests).
    }
  }

  /// Starts the Android ongoing-call foreground notification, configures
  /// communication audio mode, and places an outgoing self-managed Telecom
  /// call when [outgoing] is true.
  static Future<bool> startOngoingCall({
    required String roomId,
    required String displayName,
    bool audioOnly = false,
    bool outgoing = true,
    Map<String, String>? labels,
  }) async {
    if (!_android) return false;
    ensureListening();
    try {
      return await channel.invokeMethod<bool>('startOngoingCall', {
            'roomId': roomId,
            'displayName': displayName,
            'audioOnly': audioOnly,
            'outgoing': outgoing,
            'labels': labels ?? nativeCallLabels(),
          }) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Marks the active Telecom connection as connected once Element Call joins.
  static Future<void> setCallActive(String roomId) async {
    if (!_android) return;
    try {
      await channel.invokeMethod<void>('setCallActive', {'roomId': roomId});
    } on PlatformException {
      // Best effort.
    } on MissingPluginException {
      // Other platforms.
    }
  }

  /// Ends the ongoing call: stops the foreground service, disconnects Telecom,
  /// restores audio mode and disables auto-PiP.
  static Future<void> endCall({String? roomId}) async {
    if (!_android) return;
    try {
      await channel.invokeMethod<void>('endCall', {'roomId': ?roomId});
    } on PlatformException {
      // Best effort.
    } on MissingPluginException {
      // Other platforms.
    }
  }

  /// Pulls any Answer / Decline actions queued before the Flutter UI attached
  /// (for example answering from a closed-app notification or declining while
  /// closed).
  static Future<List<NativeCallEvent>> takePendingActions() async {
    if (!_android) return const [];
    ensureListening();
    try {
      final raw = await channel.invokeMethod<List<dynamic>>(
        'takePendingActions',
      );
      return [for (final item in raw ?? const []) ?parseNativeCallEvent(item)];
    } on PlatformException {
      return const [];
    } on MissingPluginException {
      return const [];
    }
  }
}
