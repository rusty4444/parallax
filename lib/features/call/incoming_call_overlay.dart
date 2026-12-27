// Incoming call UI and ringing controller (foreground overlay + background
// native/local notification coordination, Telecom answer/decline handling,
// DND/ringer mode, locked chats and privacy settings).

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../widgets.dart';
import '../chat_lock/chat_lock_store.dart';
import '../notifications/notification_content.dart';
import '../notifications/notification_model.dart';
import '../notifications/notification_renderer.dart';
import '../notifications/notification_store.dart';
import 'active_call.dart';
import 'call_features.dart';
import 'call_integration.dart';
import 'call_ringer.dart';
import 'call_screen.dart';
import 'call_strings.dart';
import 'matrix_call_features.dart';

typedef AnswerCall = void Function(IncomingCall call);
typedef ShowBackgroundCallNotification =
    Future<void> Function(IncomingCall call, {required bool showContent});
typedef CancelBackgroundCallNotification = Future<void> Function(String roomId);

class IncomingCallOverlay extends StatefulWidget {
  const IncomingCallOverlay({
    super.key,
    required this.backend,
    required this.palette,
    required this.navigatorKey,
    required this.child,
    this.ringer,
    this.onAnswer,
    this.clock = DateTime.now,
    this.chatLocks,
    this.readShowContent,
    this.showLocalCallNotification,
    this.cancelLocalCallNotification,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;
  final CallRinger? ringer;

  /// Overrides opening the call screen (tests).
  final AnswerCall? onAnswer;
  final DateTime Function() clock;

  /// Per-chat lock store (defaults to [ChatLockStore.shared]).
  final ChatLockStore? chatLocks;

  /// Reads the user's "Show message content" notification privacy toggle.
  final Future<bool> Function()? readShowContent;

  /// Overrides showing a local notification when backgrounded on
  /// iOS/macOS/Windows (tests).
  final ShowBackgroundCallNotification? showLocalCallNotification;

  /// Overrides cancelling the local notification on dismiss (tests).
  final CancelBackgroundCallNotification? cancelLocalCallNotification;

  @override
  State<IncomingCallOverlay> createState() => _IncomingCallOverlayState();
}

class _IncomingCallOverlayState extends State<IncomingCallOverlay>
    with WidgetsBindingObserver {
  late final CallRinger _ringer = widget.ringer ?? AudioCallRinger();
  late final ChatLockStore _chatLocks =
      widget.chatLocks ?? ChatLockStore.shared;
  CallFeatures? _features;
  String? _account;
  StreamSubscription<IncomingCall>? _rings;
  StreamSubscription<String>? _changes;
  StreamSubscription<(String, String)>? _declines;
  StreamSubscription<NativeCallEvent>? _nativeEvents;
  IncomingCall? _ringing;
  Timer? _expiry;
  bool _sawActive = false;
  bool _drainingPending = false;

  bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.backend.addListener(_resolve);
    ActiveCall.roomId.addListener(_onActiveCall);
    _nativeEvents = CallIntegration.events.listen(_onNativeEvent);
    unawaited(CallIntegration.refreshActivityState());
    _resolve();
  }

  @override
  void didUpdateWidget(IncomingCallOverlay old) {
    super.didUpdateWidget(old);
    if (!identical(old.backend, widget.backend)) {
      old.backend.removeListener(_resolve);
      widget.backend.addListener(_resolve);
      _resolve();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_drainPendingNativeActions());
    }
  }

  void _resolve() {
    final ready = widget.backend.connection != SessionStatus.signedOut;
    final features = ready ? callFeaturesOf(widget.backend) : null;
    final account = widget.backend.userId;
    if (identical(features, _features) && account == _account) return;
    _dismiss();
    unawaited(_rings?.cancel());
    unawaited(_declines?.cancel());
    _features = features;
    _account = account;
    _rings = features?.incomingCalls.listen(_onRing);
    if (features is MatrixCallFeatures) {
      _declines = features.declinedCalls.listen(_onRemoteDecline);
    } else {
      _declines = null;
    }
    if (features != null) {
      unawaited(_drainPendingNativeActions());
    }
  }

  Future<void> _drainPendingNativeActions() async {
    if (_drainingPending || _features == null) return;
    _drainingPending = true;
    try {
      final pending = await CallIntegration.takePendingActions();
      if (!mounted || _features == null) return;
      for (final event in pending) {
        _onNativeEvent(event);
      }
    } finally {
      _drainingPending = false;
    }
  }

  void _onNativeEvent(NativeCallEvent event) {
    if (!mounted || _features == null) return;
    switch (event) {
      case NativeCallAnswer(
        :final roomId,
        :final eventId,
        :final audioOnly,
        :final isLocked,
      ):
        final activeRing = _ringing;
        final call = activeRing != null && activeRing.roomId == roomId
            ? activeRing
            : IncomingCall(
                roomId: roomId,
                eventId: eventId,
                senderId: '',
                senderName: '',
                roomName: '',
                expiresAt: widget.clock().add(const Duration(seconds: 30)),
                audioOnly: audioOnly,
                isLocked: isLocked || _chatLocks.isLocked(roomId),
              );
        _dismiss(cancelNative: false);
        _dispatchAnswer(call);
      case NativeCallDecline(:final roomId, :final eventId):
        final activeRing = _ringing;
        final resolvedEventId = eventId.isNotEmpty
            ? eventId
            : (activeRing?.roomId == roomId ? activeRing!.eventId : '');
        if (activeRing?.roomId == roomId) {
          _dismiss(cancelNative: false);
        }
        if (resolvedEventId.isNotEmpty) {
          unawaited(
            _features!
                .declineCall(roomId, resolvedEventId)
                .catchError((Object _) {}),
          );
        }
      case NativeCallHangUp() || NativeCallToggleMute():
        // Handled by CallScreen when active.
        break;
    }
  }

  void _onRemoteDecline((String, String) decline) {
    final call = _ringing;
    if (call == null) return;
    if (decline.$1 == call.roomId && decline.$2 == call.eventId) {
      _dismiss();
    }
  }

  void _onActiveCall() {
    // Joining any call (here or from the timeline) stops the ring.
    if (ActiveCall.inCall) _dismiss();
  }

  Future<bool> _loadShowContent() async {
    final reader = widget.readShowContent;
    if (reader != null) {
      try {
        return await reader();
      } catch (_) {
        return true;
      }
    }
    try {
      final store = await NotificationStore.open();
      return (await store.readPreferences()).showContent;
    } catch (_) {
      return true;
    }
  }

  void _onRing(IncomingCall rawCall) {
    if (!mounted || ActiveCall.inCall || _ringing != null) return;
    final left = rawCall.expiresAt.difference(widget.clock());
    if (left <= Duration.zero) return;
    final locked = rawCall.isLocked || _chatLocks.isLocked(rawCall.roomId);
    final call = locked == rawCall.isLocked
        ? rawCall
        : IncomingCall(
            roomId: rawCall.roomId,
            eventId: rawCall.eventId,
            senderId: rawCall.senderId,
            senderName: rawCall.senderName,
            roomName: rawCall.roomName,
            expiresAt: rawCall.expiresAt,
            audioOnly: rawCall.audioOnly,
            senderAvatar: rawCall.senderAvatar,
            isLocked: locked,
          );
    setState(() {
      _ringing = call;
      _sawActive = false;
    });
    ActiveCall.startRinging(call.roomId);
    _expiry = Timer(left, _dismiss);
    _changes = _features?.callChanges
        .where((room) => room == call.roomId)
        .listen((_) => _checkCall());
    _checkCall();
    unawaited(_startAlerting(call, left));
  }

  Future<void> _startAlerting(IncomingCall call, Duration timeout) async {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    final foreground = switch (lifecycle) {
      AppLifecycleState.resumed => true,
      null => !_isAndroid || CallIntegration.hasForegroundActivity.value,
      _ => false,
    };
    final callerLabel = call.senderName.isNotEmpty
        ? call.senderName
        : call.roomName;

    if (foreground) {
      // On Android: respect DND / ringer mode and report to self-managed
      // Telecom so Bluetooth buttons and other apps know a call is ringing.
      if (_isAndroid) {
        unawaited(
          CallIntegration.showIncomingCall(
            callerLabel,
            roomId: call.roomId,
            eventId: call.eventId,
            audioOnly: call.audioOnly,
            timeout: timeout,
            isLocked: call.isLocked,
            playRingtone: false,
            showNotification: false,
          ),
        );
        if (_ringer is AudioCallRinger) {
          final mode = await CallIntegration.ringMode();
          if (!mounted || _ringing?.eventId != call.eventId) return;
          _ringer.mode = mode;
        }
      }
      await _ringer.start();
      return;
    }

    // Backgrounded while still running.
    if (!_isAndroid) {
      // iOS / macOS / Windows: start ringing immediately, then show a local
      // notification respecting privacy settings.
      await _ringer.start();
      final showContent = await _loadShowContent();
      if (!mounted || _ringing?.eventId != call.eventId) return;
      await _postNonAndroidCallNotification(call, showContent: showContent);
      return;
    }

    final showContent = await _loadShowContent();
    if (!mounted || _ringing?.eventId != call.eventId) return;

    final handledNatively = await CallIntegration.showIncomingCall(
      callerLabel,
      roomId: call.roomId,
      eventId: call.eventId,
      audioOnly: call.audioOnly,
      timeout: timeout,
      isLocked: call.isLocked,
      hideDetails: !showContent,
      playRingtone: true,
      showNotification: true,
      labels: nativeCallLabels(),
    );
    if (!handledNatively && mounted && _ringing?.eventId == call.eventId) {
      await _ringer.start();
    }
  }

  Future<void> _postNonAndroidCallNotification(
    IncomingCall call, {
    required bool showContent,
  }) async {
    final custom = widget.showLocalCallNotification;
    if (custom != null) {
      await custom(call, showContent: showContent);
      return;
    }
    try {
      final plugin = FlutterLocalNotificationsPlugin();
      final rendered = renderCall(
        ResolvedPushEvent(
          roomId: call.roomId,
          eventId: call.eventId,
          kind: NotifiableEventKind.call,
          roomName: call.roomName,
          isDirect: call.roomName == call.senderName || call.roomName.isEmpty,
          ringing: true,
          audioOnly: call.audioOnly,
          ringExpiresAt: call.expiresAt,
          isLocked: call.isLocked,
          line: NotificationLine(
            eventId: call.eventId,
            senderId: call.senderId,
            senderName: call.senderName,
            text: callStringForCode(
              null,
              call.audioOnly ? 'incoming_voice_call' : 'incoming_video_call',
            ),
            timestamp: widget.clock(),
          ),
        ),
        registrationId: '',
        showContent: showContent,
        now: widget.clock(),
      );
      await plugin.show(
        id: rendered.id,
        title: rendered.title,
        body: rendered.body,
        notificationDetails: rendered.details,
        payload: rendered.payload,
      );
    } catch (_) {
      // Best effort: the in-app overlay and ringer still alert.
    }
  }

  Future<void> _cancelLocalCallNotification(String roomId) async {
    final custom = widget.cancelLocalCallNotification;
    if (custom != null) {
      await custom(roomId);
      return;
    }
    try {
      await FlutterLocalNotificationsPlugin().cancel(
        id: callNotificationId(roomId),
      );
    } catch (_) {
      // Plugin may be uninitialised in tests or when notifications are off.
    }
  }

  void _checkCall() {
    final call = _ringing;
    final features = _features;
    if (call == null || features == null) return;
    final summary = features.roomCall(call.roomId);
    if (summary.includesMe) {
      // Answered on another of this user's devices.
      _dismiss();
    } else if (summary.active) {
      _sawActive = true;
    } else if (_sawActive) {
      // The caller hung up before anyone answered.
      _dismiss();
    }
  }

  void _dismiss({bool cancelNative = true}) {
    _expiry?.cancel();
    _expiry = null;
    unawaited(_changes?.cancel());
    _changes = null;
    final call = _ringing;
    if (call == null) return;
    ActiveCall.stopRinging(call.roomId);
    unawaited(_ringer.stop());
    if (cancelNative) {
      unawaited(CallIntegration.dismissIncomingCall(roomId: call.roomId));
    }
    unawaited(_cancelLocalCallNotification(call.roomId));
    if (mounted) setState(() => _ringing = null);
  }

  void _answer() {
    final call = _ringing;
    _dismiss();
    if (call == null) return;
    _dispatchAnswer(call);
  }

  void _dispatchAnswer(IncomingCall call) {
    final custom = widget.onAnswer;
    if (custom != null) {
      custom(call);
      return;
    }
    final navigator = widget.navigatorKey.currentState;
    if (navigator == null) return;
    final roomDisplayName = call.isLocked
        ? callString(navigator.context, 'locked_chat_caller')
        : (call.roomName.isNotEmpty ? call.roomName : call.senderName);
    unawaited(
      openCallScreen(
        navigator.context,
        backend: widget.backend,
        roomId: call.roomId,
        palette: widget.palette,
        navigator: navigator,
        audioOnly: call.audioOnly,
        answeredIncoming: true,
        roomName: roomDisplayName,
        chatLocks: _chatLocks,
      ),
    );
  }

  void _decline() {
    final call = _ringing;
    final features = _features;
    _dismiss();
    if (call == null || features == null) return;
    unawaited(
      features.declineCall(call.roomId, call.eventId).catchError((Object _) {}),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.backend.removeListener(_resolve);
    ActiveCall.roomId.removeListener(_onActiveCall);
    unawaited(_rings?.cancel());
    unawaited(_declines?.cancel());
    unawaited(_nativeEvents?.cancel());
    _expiry?.cancel();
    unawaited(_changes?.cancel());
    if (_ringing != null) ActiveCall.stopRinging(_ringing!.roomId);
    unawaited(_ringer.stop());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final call = _ringing;
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        if (call != null)
          Positioned.fill(
            child: IncomingCallView(
              call: call,
              palette: widget.palette,
              onAnswer: _answer,
              onDecline: _decline,
            ),
          ),
      ],
    );
  }
}

class IncomingCallView extends StatelessWidget {
  const IncomingCallView({
    super.key,
    required this.call,
    required this.palette,
    required this.onAnswer,
    required this.onDecline,
  });

  final IncomingCall call;
  final AppPalette palette;
  final VoidCallback onAnswer;
  final VoidCallback onDecline;

  @override
  Widget build(BuildContext context) {
    final p = palette;
    final locked = call.isLocked;
    final displayTitle = locked
        ? callString(context, 'locked_chat_caller')
        : call.senderName;
    final showRoom =
        !locked &&
        call.roomName.trim().isNotEmpty &&
        call.roomName != call.senderName;
    final subtitle = locked
        ? callString(context, 'unlock_to_answer')
        : (showRoom ? call.roomName : 'Incoming Element Call');
    return Material(
      color: p.background,
      child: GlowBackdrop(
        palette: p,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 72, 24, 56),
            child: Column(
              children: [
                Eyebrow(
                  call.audioOnly
                      ? callString(context, 'incoming_voice_call')
                      : callString(context, 'incoming_call'),
                  palette: p,
                ),
                const SizedBox(height: 28),
                if (locked)
                  Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      color: p.surface,
                      shape: BoxShape.circle,
                      border: Border.all(color: p.stroke, width: 2),
                    ),
                    child: Icon(
                      Icons.lock_rounded,
                      size: 46,
                      color: p.secondary,
                    ),
                  )
                else
                  InitialAvatar(name: call.senderName, palette: p, size: 112),
                const SizedBox(height: 24),
                Text(
                  displayTitle,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: p.foreground,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: p.muted, fontSize: 16),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _RoundAction(
                      label: callString(context, 'decline'),
                      icon: Icons.call_end_rounded,
                      background: ParallaxBrand.crimson,
                      foreground: Colors.white,
                      palette: p,
                      onPressed: onDecline,
                    ),
                    _RoundAction(
                      label: callString(context, 'answer'),
                      icon: call.audioOnly
                          ? Icons.call_rounded
                          : Icons.videocam_rounded,
                      background: p.secondary,
                      foreground: p.background,
                      palette: p,
                      onPressed: onAnswer,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({
    required this.label,
    required this.icon,
    required this.background,
    required this.foreground,
    required this.palette,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final Color background;
  final Color foreground;
  final AppPalette palette;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Semantics(
        button: true,
        label: label,
        child: SizedBox(
          width: 72,
          height: 72,
          child: FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: background,
              foregroundColor: foreground,
              shape: const CircleBorder(),
              padding: EdgeInsets.zero,
            ),
            child: Icon(icon, size: 32),
          ),
        ),
      ),
      const SizedBox(height: 12),
      ExcludeSemantics(
        child: GestureDetector(
          onTap: onPressed,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              label,
              style: TextStyle(
                color: palette.foreground,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
