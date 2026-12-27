// Full-screen Element Call (Element X: ElementCallActivity / CallScreenView
// with CallScreenPresenter), with Android ongoing-call foreground service,
// Telecom lifecycle, Picture-in-Picture with Mute/Hang-up actions, and
// platform audio output routing.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../platform_permissions.dart';
import '../../widgets.dart';
import '../chat_lock/chat_lock_gate.dart';
import '../chat_lock/chat_lock_store.dart';
import '../home/home_features.dart' show matrixToRoomLink;
import 'active_call.dart';
import 'call_features.dart';
import 'call_integration.dart';
import 'call_strings.dart';
import 'call_web_host.dart';
import 'widget_driver.dart';

/// Keeps the screen awake during a call. Injectable for tests.
abstract interface class CallScreenKeepAwake {
  Future<void> set(bool enabled);
}

class WakelockKeepAwake implements CallScreenKeepAwake {
  const WakelockKeepAwake();
  @override
  Future<void> set(bool enabled) => WakelockPlus.toggle(enable: enabled);
}

/// Opens the call screen for [roomId] unless another call is on screen.
/// When the room is protected by Chat Lock, requires unlock first.
Future<void> openCallScreen(
  BuildContext context, {
  required ChatBackend backend,
  required String roomId,
  required AppPalette palette,
  NavigatorState? navigator,
  bool audioOnly = false,
  bool answeredIncoming = false,
  String? roomName,
  ChatLockStore? chatLocks,
}) async {
  final current = ActiveCall.roomId.value;
  if (current != null) {
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(
        content: Text(
          current == roomId
              ? 'This call is already open.'
              : 'You’re already in a call. Leave it first.',
        ),
      ),
    );
    return;
  }
  final nav = navigator ?? Navigator.of(context);
  final locks = chatLocks ?? ChatLockStore.shared;
  final screen = CallScreen(
    backend: backend,
    roomId: roomId,
    palette: palette,
    audioOnly: audioOnly,
    answeredIncoming: answeredIncoming,
    roomName: roomName,
  );
  await nav.push(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (routeContext) => _LockedCallWrapper(
        store: locks,
        roomId: roomId,
        lockedLabel: callString(routeContext, 'locked_chat_caller'),
        palette: palette,
        child: screen,
      ),
    ),
  );
}

class _LockedCallWrapper extends StatelessWidget {
  const _LockedCallWrapper({
    required this.store,
    required this.roomId,
    required this.lockedLabel,
    required this.palette,
    required this.child,
  });

  final ChatLockStore store;
  final String roomId;
  final String lockedLabel;
  final AppPalette palette;
  final Widget child;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (context, _) {
      if (!store.needsUnlock(roomId)) return child;
      return ChatUnlockScreen(
        store: store,
        roomId: roomId,
        roomName: lockedLabel,
        palette: palette,
      );
    },
  );
}

enum _Phase { starting, loading, ready, failed }

class CallScreen extends StatefulWidget {
  const CallScreen({
    super.key,
    required this.backend,
    required this.roomId,
    required this.palette,
    this.audioOnly = false,
    this.answeredIncoming = false,
    this.roomName,
    this.permissions = const PlatformPermissions(),
    this.webHostFactory = createPlatformCallWebHost,
    this.keepAwake = const WakelockKeepAwake(),
    this.loadTimeout = const Duration(seconds: 30),
    this.hangupGrace = const Duration(seconds: 2),
    this.negotiationFallback = const Duration(seconds: 3),
    this.supportsPipOverride,
    this.supportsAudioRoutingOverride,
  });

  final ChatBackend backend;
  final String roomId;
  final AppPalette palette;
  final bool audioOnly;
  final bool answeredIncoming;
  final String? roomName;
  final PlatformPermissions permissions;
  final CallWebHostFactory webHostFactory;
  final CallScreenKeepAwake keepAwake;
  final Duration loadTimeout;
  final Duration hangupGrace;
  final Duration negotiationFallback;
  final bool? supportsPipOverride;
  final bool? supportsAudioRoutingOverride;

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  late final BackendSessionOwner _owner = BackendSessionOwner(widget.backend);
  var _phase = _Phase.starting;
  String? _error;
  String? _notice;
  CallWidgetDriver? _driver;
  CallWebHost? _host;
  Timer? _loadTimer;
  Timer? _negotiationFallback;
  Timer? _noticeTimer;
  StreamSubscription<NativeCallEvent>? _nativeEvents;
  StreamSubscription<void>? _audioChanged;
  bool _claimed = false;
  bool _closing = false;
  bool _started = false;
  bool _audioMuted = false;
  bool _ongoingStarted = false;
  AudioOutputKind _activeAudioKind = AudioOutputKind.speaker;

  bool get _supportsPip =>
      widget.supportsPipOverride ?? CallIntegration.supportsPip;

  bool get _supportsAudioRouting =>
      widget.supportsAudioRoutingOverride ??
      CallIntegration.supportsAudioRouting;

  String get _displayName {
    final explicit = widget.roomName?.trim();
    if (explicit != null && explicit.isNotEmpty) return explicit;
    if (ChatLockStore.shared.isLocked(widget.roomId)) {
      return callStringForCode(null, 'locked_chat_caller');
    }
    try {
      for (final room in widget.backend.rooms) {
        if (room.id == widget.roomId && room.name.trim().isNotEmpty) {
          return room.name;
        }
      }
    } catch (_) {
      // Minimal test backends may not implement `rooms`.
    }
    return 'Parallax';
  }

  @override
  void initState() {
    super.initState();
    _claimed = ActiveCall.enter(widget.roomId);
    widget.backend.addListener(_onBackendChanged);
    CallIntegration.inPipMode.addListener(_onPipModeChanged);
    _nativeEvents = CallIntegration.events.listen(_onNativeEvent);
    _audioChanged = CallIntegration.audioOutputsChanged.listen(
      (_) => unawaited(_refreshActiveAudioKind()),
    );
    unawaited(_keepAwake(true));
    if (_supportsPip) {
      unawaited(CallIntegration.setAutoPip(true, muted: _audioMuted));
    }
  }

  void _onPipModeChanged() {
    if (mounted) setState(() {});
  }

  void _onNativeEvent(NativeCallEvent event) {
    if (!_current) return;
    switch (event) {
      case NativeCallHangUp(:final roomId):
        if (roomId.isEmpty || roomId == widget.roomId) {
          unawaited(_leave());
        }
      case NativeCallToggleMute(:final muted):
        _audioMuted = muted;
        unawaited(_driver?.setAudioMuted(muted));
      case NativeCallAnswer() || NativeCallDecline():
        break;
    }
  }

  /// Sign-out or an account switch ends the call screen immediately.
  void _onBackendChanged() {
    if (!mounted || _closing || _owner.isCurrent) return;
    _driver?.dispose();
    _host?.dispose();
    _close();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final options = CallLaunchOptions(
      language:
          Localizations.maybeLocaleOf(context)?.toLanguageTag() ?? 'en-AU',
      theme: widget.palette.isDark ? 'dark' : 'light',
      fontScale: MediaQuery.textScalerOf(context).scale(14) / 14,
      audioOnly: widget.audioOnly,
    );
    unawaited(_start(options));
  }

  bool get _current => mounted && _owner.isCurrent && !_closing;

  Future<void> _keepAwake(bool enabled) async {
    try {
      await widget.keepAwake.set(enabled);
    } catch (_) {
      // Missing plugin or platform refusal: the call still works.
    }
  }

  Future<void> _refreshActiveAudioKind() async {
    if (!_supportsAudioRouting) return;
    final outputs = await CallIntegration.audioOutputs();
    if (!mounted) return;
    for (final output in outputs) {
      if (output.selected) {
        if (_activeAudioKind != output.kind) {
          setState(() => _activeAudioKind = output.kind);
        }
        return;
      }
    }
  }

  Future<void> _start(CallLaunchOptions options) async {
    if (!_claimed) {
      _fail('You’re already in another call. Leave it first.');
      return;
    }
    final features = callFeaturesOf(widget.backend);
    if (features == null) {
      _fail('Calls aren’t available for this account.');
      return;
    }
    Map<String, bool> granted;
    try {
      granted = await widget.permissions.request([
        PlatformPermissions.microphone,
        PlatformPermissions.camera,
      ]);
    } catch (_) {
      granted = const {};
    }
    if (!_current) return;
    final microphone = granted[PlatformPermissions.microphone] ?? false;
    final camera = granted[PlatformPermissions.camera] ?? false;
    if (!microphone) {
      _fail(
        'Parallax needs microphone access for calls. Allow it in Android '
        'settings, then try again.',
      );
      return;
    }
    final CallLaunch launch;
    try {
      launch = await features.prepareCall(widget.roomId, options);
    } catch (error) {
      if (_current) _fail(_describe(error));
      return;
    }
    if (!_current) {
      launch.matrix.dispose();
      return;
    }
    final host = widget.webHostFactory(
      page: launch.url,
      background: widget.palette.background,
      allowCamera: camera,
      allowMicrophone: microphone,
      onMessage: (message) => _driver?.handleMessage(message),
      onLoadError: _onLoadError,
      onPageFinished: _onPageFinished,
    );
    _host = host;
    _driver = CallWidgetDriver(
      widgetId: launch.widgetId,
      matrix: launch.matrix,
      allowedCapabilities: launch.allowedCapabilities,
      send: (json) => unawaited(host.post(json)),
      onContentLoaded: _onContentLoaded,
      onJoined: _onJoined,
      onClose: _close,
      onDeviceMuteChanged: _onWidgetMuteChanged,
    );
    setState(() => _phase = _Phase.loading);
    _startOngoingNativeCall();
    if (!camera) _showNotice('Camera access is off, so others won’t see you.');
    _loadTimer = Timer(widget.loadTimeout, () {
      if (_current && _phase == _Phase.loading) {
        _fail('Element Call took too long to load. Check your connection.');
      }
    });
    try {
      await host.load(launch.url);
    } catch (_) {
      if (_current) _fail('Element Call couldn’t be opened.');
    }
  }

  void _startOngoingNativeCall() {
    if (_ongoingStarted) return;
    _ongoingStarted = true;
    unawaited(
      CallIntegration.startOngoingCall(
        roomId: widget.roomId,
        displayName: _displayName,
        audioOnly: widget.audioOnly,
        outgoing: !widget.answeredIncoming,
        labels: nativeCallLabels(),
      ).then((_) => _refreshActiveAudioKind()),
    );
  }

  void _onJoined() {
    unawaited(CallIntegration.setCallActive(widget.roomId));
  }

  void _onWidgetMuteChanged(bool muted) {
    if (_audioMuted == muted) return;
    _audioMuted = muted;
    unawaited(CallIntegration.setMicrophoneMute(muted));
    if (_supportsPip) {
      unawaited(
        CallIntegration.setAutoPip(
          true,
          muted: _audioMuted,
          labels: nativeCallLabels(),
        ),
      );
    }
  }

  void _showNotice(String text) {
    if (!mounted) return;
    _noticeTimer?.cancel();
    setState(() => _notice = text);
    _noticeTimer = Timer(const Duration(seconds: 6), () {
      if (mounted) setState(() => _notice = null);
    });
  }

  String _describe(Object error) => switch (error) {
    StateError(:final message) => message,
    _ => 'Couldn’t start the call. Check your connection and try again.',
  };

  void _onContentLoaded() {
    _loadTimer?.cancel();
    _negotiationFallback?.cancel();
    if (_current && _phase == _Phase.loading) {
      setState(() => _phase = _Phase.ready);
    }
  }

  /// Shows Element Call once its page has loaded (it renders its own
  /// progress from there) and, if `content_loaded` never arrives, starts
  /// the widget API handshake from this side.
  void _onPageFinished() {
    if (!_current || _phase != _Phase.loading) return;
    _loadTimer?.cancel();
    setState(() => _phase = _Phase.ready);
    _negotiationFallback?.cancel();
    _negotiationFallback = Timer(widget.negotiationFallback, () {
      if (_current) _driver?.startIfIdle();
    });
  }

  void _onLoadError(String description) {
    // Once Element Call is running it recovers from sub-resource errors
    // itself (Element X ignores WebView errors after the first message).
    if (_current && _phase == _Phase.loading) {
      _fail('Element Call couldn’t be loaded ($description).');
    }
  }

  void _fail(String message) {
    _loadTimer?.cancel();
    if (_ongoingStarted) {
      _ongoingStarted = false;
      unawaited(CallIntegration.endCall(roomId: widget.roomId));
    }
    if (!mounted) return;
    setState(() {
      _phase = _Phase.failed;
      _error = message;
    });
  }

  /// Element X: hang up through the widget when joined, then close after a
  /// short grace period even if Element Call never answers.
  Future<void> _leave() async {
    if (_closing) return;
    final driver = _driver;
    if (driver != null && driver.negotiated && _phase == _Phase.ready) {
      _showNotice('Leaving the call…');
      await Future.any([
        driver.hangUp(),
        Future<void>.delayed(widget.hangupGrace),
      ]);
    }
    _close();
  }

  void _close() {
    if (_closing || !mounted) return;
    _closing = true;
    _loadTimer?.cancel();
    final route = ModalRoute.of(context);
    final navigator = Navigator.of(context);
    if (route == null) return;
    // pop() bypasses PopScope. A dialog above (e.g. "Leave the call?") is
    // closed too when Element Call closes itself.
    if (!route.isActive) return;
    navigator.popUntil((r) => r == route);
    navigator.pop();
  }

  Future<void> _handleBackPressed() async {
    if (_phase != _Phase.ready) {
      _close();
      return;
    }
    if (_supportsPip && !CallIntegration.inPipMode.value) {
      final entered = await CallIntegration.enterPip(
        muted: _audioMuted,
        labels: nativeCallLabels(),
      );
      if (entered) return;
    }
    if (mounted) await _confirmLeave();
  }

  Future<void> _confirmLeave() async {
    if (_phase != _Phase.ready) {
      _close();
      return;
    }
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Leave the call?'),
        content: const Text('You can rejoin while the call is still going.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Stay'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Leave'),
          ),
        ],
      ),
    );
    if (leave == true && mounted) await _leave();
  }

  Future<void> _shareCallLink() async {
    final link = matrixToRoomLink(widget.roomId);
    await SharePlus.instance.share(
      ShareParams(
        text: 'Join my Parallax call: $link',
        subject: 'Parallax call',
      ),
    );
  }

  Future<void> _chooseAudioOutput() async {
    final outputs = await CallIntegration.audioOutputs();
    if (!mounted) return;
    if (outputs.isEmpty) {
      _showNotice(callString(context, 'audio_none'));
      return;
    }
    final chosen = await showModalBottomSheet<AudioOutput>(
      context: context,
      backgroundColor: widget.palette.surface,
      showDragHandle: true,
      builder: (sheetContext) =>
          AudioOutputSheet(palette: widget.palette, initialOutputs: outputs),
    );
    if (chosen != null) {
      final ok = await CallIntegration.setAudioOutput(chosen.id);
      if (ok && mounted) {
        setState(() => _activeAudioKind = chosen.kind);
      }
    }
  }

  IconData _audioIconFor(AudioOutputKind kind) => switch (kind) {
    AudioOutputKind.bluetooth => Icons.bluetooth_audio_rounded,
    AudioOutputKind.earpiece => Icons.phone_in_talk_rounded,
    AudioOutputKind.wired || AudioOutputKind.usb => Icons.headset_rounded,
    AudioOutputKind.speaker || AudioOutputKind.other => Icons.volume_up_rounded,
  };

  @override
  void dispose() {
    widget.backend.removeListener(_onBackendChanged);
    CallIntegration.inPipMode.removeListener(_onPipModeChanged);
    unawaited(_nativeEvents?.cancel());
    unawaited(_audioChanged?.cancel());
    _loadTimer?.cancel();
    _negotiationFallback?.cancel();
    _noticeTimer?.cancel();
    _driver?.dispose();
    _host?.dispose();
    if (_claimed) ActiveCall.leave(widget.roomId);
    unawaited(_keepAwake(false));
    if (_supportsPip) {
      unawaited(CallIntegration.setAutoPip(false));
    }
    if (_ongoingStarted) {
      unawaited(CallIntegration.endCall(roomId: widget.roomId));
    }
    _owner.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final host = _host;
    final inPip = CallIntegration.inPipMode.value;
    return PopScope(
      canPop: _closing || _phase == _Phase.failed,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_handleBackPressed());
      },
      child: Scaffold(
        backgroundColor: p.background,
        body: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (host != null && _phase != _Phase.failed) host.build(context),
              if (_phase == _Phase.ready && !inPip)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Row(
                    children: [
                      if (_supportsAudioRouting) ...[
                        _CallControlButton(
                          key: const ValueKey('call-audio-output'),
                          palette: p,
                          icon: _audioIconFor(_activeAudioKind),
                          tooltip: callString(context, 'audio_output'),
                          onTap: _chooseAudioOutput,
                        ),
                        const SizedBox(width: 8),
                      ],
                      if (_supportsPip) ...[
                        _CallControlButton(
                          key: const ValueKey('call-pip'),
                          palette: p,
                          icon: Icons.picture_in_picture_alt_outlined,
                          tooltip: callString(context, 'pip_tooltip'),
                          onTap: () => unawaited(
                            CallIntegration.enterPip(
                              muted: _audioMuted,
                              labels: nativeCallLabels(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                      _CallControlButton(
                        key: const ValueKey('call-share-link'),
                        palette: p,
                        icon: Icons.ios_share_rounded,
                        tooltip: 'Share call link',
                        onTap: _shareCallLink,
                      ),
                    ],
                  ),
                ),
              if (_phase == _Phase.starting || _phase == _Phase.loading)
                _CallStatusPanel(
                  palette: p,
                  title: 'Connecting to Element Call…',
                  onClose: _close,
                ),
              if (_phase == _Phase.failed)
                _CallStatusPanel(
                  palette: p,
                  title: 'Call unavailable',
                  message: _error,
                  onClose: _close,
                  failed: true,
                ),
              if (_notice != null && _phase != _Phase.failed && !inPip)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: _Notice(palette: p, text: _notice!),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Modal bottom sheet allowing the user to pick earpiece, speaker, Bluetooth
/// or wired/USB audio output during an active call. Updates automatically if
/// audio devices are connected or removed while open.
class AudioOutputSheet extends StatefulWidget {
  const AudioOutputSheet({
    super.key,
    required this.palette,
    required this.initialOutputs,
    this.loadOutputs,
  });

  final AppPalette palette;
  final List<AudioOutput> initialOutputs;
  final Future<List<AudioOutput>> Function()? loadOutputs;

  @override
  State<AudioOutputSheet> createState() => _AudioOutputSheetState();
}

class _AudioOutputSheetState extends State<AudioOutputSheet> {
  late List<AudioOutput> _outputs = widget.initialOutputs;
  StreamSubscription<void>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = CallIntegration.audioOutputsChanged.listen(
      (_) => unawaited(_reload()),
    );
  }

  Future<void> _reload() async {
    final loader = widget.loadOutputs ?? CallIntegration.audioOutputs;
    final next = await loader();
    if (mounted && next.isNotEmpty) {
      setState(() => _outputs = next);
    }
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  IconData _iconFor(AudioOutputKind kind) => switch (kind) {
    AudioOutputKind.speaker => Icons.volume_up_rounded,
    AudioOutputKind.earpiece => Icons.phone_in_talk_rounded,
    AudioOutputKind.bluetooth => Icons.bluetooth_audio_rounded,
    AudioOutputKind.wired => Icons.headset_rounded,
    AudioOutputKind.usb => Icons.usb_rounded,
    AudioOutputKind.other => Icons.speaker_rounded,
  };

  String _kindLabel(BuildContext context, AudioOutputKind kind) =>
      switch (kind) {
        AudioOutputKind.speaker => callString(context, 'audio_speaker'),
        AudioOutputKind.earpiece => callString(context, 'audio_earpiece'),
        AudioOutputKind.bluetooth => callString(context, 'audio_bluetooth'),
        AudioOutputKind.wired => callString(context, 'audio_wired'),
        AudioOutputKind.usb => callString(context, 'audio_usb'),
        AudioOutputKind.other => callString(context, 'audio_other'),
      };

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: Text(
                callString(context, 'audio_output'),
                style: TextStyle(
                  color: p.foreground,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            for (final output in _outputs)
              Semantics(
                selected: output.selected,
                button: true,
                child: ListTile(
                  key: ValueKey('audio-output-${output.id}'),
                  minVerticalPadding: 14,
                  leading: Icon(
                    _iconFor(output.kind),
                    color: output.selected ? p.accent : p.foreground,
                  ),
                  title: Text(
                    output.kind == AudioOutputKind.bluetooth &&
                            output.name.trim().isNotEmpty
                        ? output.name
                        : _kindLabel(context, output.kind),
                    style: TextStyle(
                      color: output.selected ? p.accent : p.foreground,
                      fontWeight: output.selected
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                  subtitle: output.selected
                      ? Text(
                          callString(context, 'audio_active'),
                          style: TextStyle(color: p.accent, fontSize: 12),
                        )
                      : (output.kind == AudioOutputKind.bluetooth
                            ? Text(
                                _kindLabel(context, output.kind),
                                style: TextStyle(color: p.muted, fontSize: 12),
                              )
                            : null),
                  trailing: output.selected
                      ? Icon(Icons.check_rounded, color: p.accent)
                      : null,
                  onTap: () => Navigator.pop(context, output),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CallStatusPanel extends StatelessWidget {
  const _CallStatusPanel({
    required this.palette,
    required this.title,
    required this.onClose,
    this.message,
    this.failed = false,
  });

  final AppPalette palette;
  final String title;
  final String? message;
  final VoidCallback onClose;
  final bool failed;

  @override
  Widget build(BuildContext context) => GlowBackdrop(
    palette: palette,
    child: Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Eyebrow('Element Call', palette: palette),
            const SizedBox(height: 18),
            if (failed)
              Icon(Icons.videocam_off_rounded, size: 46, color: palette.accent)
            else
              CircularProgressIndicator(color: palette.accent),
            const SizedBox(height: 20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: palette.foreground,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (message != null) ...[
              const SizedBox(height: 10),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: TextStyle(color: palette.muted, height: 1.4),
              ),
            ],
            const SizedBox(height: 24),
            failed
                ? AccentButton(
                    palette: palette,
                    label: 'Close',
                    icon: Icons.close_rounded,
                    onPressed: onClose,
                  )
                : TextButton(onPressed: onClose, child: const Text('Cancel')),
          ],
        ),
      ),
    ),
  );
}

class _Notice extends StatelessWidget {
  const _Notice({required this.palette, required this.text});
  final AppPalette palette;
  final String text;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: palette.surface.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: palette.stroke),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(color: palette.foreground, fontSize: 13),
      ),
    ),
  );
}

/// A small translucent control button overlaid on the call (PiP, audio).
class _CallControlButton extends StatelessWidget {
  const _CallControlButton({
    super.key,
    required this.palette,
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });
  final AppPalette palette;
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.black.withValues(alpha: 0.45),
    shape: const CircleBorder(),
    child: IconButton(
      tooltip: tooltip,
      onPressed: onTap,
      icon: Icon(icon, color: Colors.white, size: 20),
    ),
  );
}
