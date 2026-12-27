import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../platform_permissions.dart';
import '../../widgets.dart';
import '../call/active_call.dart';
import 'jitsi_features.dart';
import 'jitsi_strings.dart';
import 'jitsi_web_host.dart';
import 'jitsi_widget.dart';

/// Keeps the screen awake during a Jitsi call. Injectable for tests.
abstract interface class JitsiKeepAwake {
  Future<void> set(bool enabled);
}

class WakelockJitsiKeepAwake implements JitsiKeepAwake {
  const WakelockJitsiKeepAwake();
  @override
  Future<void> set(bool enabled) => WakelockPlus.toggle(enable: enabled);
}

typedef JitsiExternalLauncher = Future<bool> Function(Uri url);

Future<bool> defaultJitsiExternalLauncher(Uri url) =>
    launchUrl(url, mode: LaunchMode.externalApplication);

enum _Phase { starting, loading, ready, failed }

/// Full-screen in-app WebView host for a room's Jitsi conference call.
class JitsiCallScreen extends StatefulWidget {
  const JitsiCallScreen({
    super.key,
    required this.backend,
    required this.roomId,
    required this.jitsi,
    required this.palette,
    this.features,
    this.permissions = const PlatformPermissions(),
    this.webHostFactory = createPlatformJitsiWebHost,
    this.keepAwake = const WakelockJitsiKeepAwake(),
    this.externalLauncher = defaultJitsiExternalLauncher,
    this.loadTimeout = const Duration(seconds: 30),
  });

  final ChatBackend backend;
  final String roomId;
  final JitsiWidget jitsi;
  final AppPalette palette;
  final JitsiFeatures? features;
  final PlatformPermissions permissions;
  final JitsiWebHostFactory webHostFactory;
  final JitsiKeepAwake keepAwake;
  final JitsiExternalLauncher externalLauncher;
  final Duration loadTimeout;

  @override
  State<JitsiCallScreen> createState() => _JitsiCallScreenState();
}

class _JitsiCallScreenState extends State<JitsiCallScreen> {
  late final BackendSessionOwner _owner = BackendSessionOwner(widget.backend);
  var _phase = _Phase.starting;
  String? _error;
  String? _notice;
  bool _canOfferBrowser = false;
  Uri? _conferenceUrl;
  JitsiWebHost? _host;
  Timer? _loadTimer;
  Timer? _noticeTimer;
  String? _claimedRoomId;
  bool _closing = false;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    if (ActiveCall.enter(widget.roomId)) {
      _claimedRoomId = widget.roomId;
    }
    widget.backend.addListener(_onBackendChanged);
    unawaited(_keepAwake(true));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    unawaited(_start());
  }

  @override
  void didUpdateWidget(JitsiCallScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.roomId != widget.roomId || oldWidget.jitsi != widget.jitsi) {
      _host?.dispose();
      _host = null;
      WidgetsBinding.instance.addPostFrameCallback((_) => _close());
    }
  }

  void _onBackendChanged() {
    if (!mounted || _closing || _owner.isCurrent) return;
    _host?.dispose();
    _host = null;
    _close();
  }

  bool get _current => mounted && _owner.isCurrent && !_closing;

  Future<void> _keepAwake(bool enabled) async {
    try {
      await widget.keepAwake.set(enabled);
    } catch (_) {
      // Missing plugin or platform refusal: keep the call running.
    }
  }

  Uri _buildUrl({required bool startWithVideoMuted}) {
    final features = widget.features ?? jitsiFeaturesOf(widget.backend);
    final displayName =
        features?.displayNameForRoom(widget.roomId) ??
        widget.backend.userId ??
        '';
    return buildJitsiConferenceUrl(
      widget.jitsi,
      displayName: displayName,
      startWithVideoMuted: startWithVideoMuted,
    );
  }

  Future<void> _start() async {
    final alreadyInCallMsg = jitsiText(context, 'alreadyInCall');
    final jwtSubtitle = jitsiText(context, 'bannerSubtitleJwt');
    final micErrorMsg = jitsiText(context, 'micPermissionNeeded');
    final camOffNotice = jitsiText(context, 'cameraOffNotice');
    final loadTimeoutMsg = jitsiText(context, 'loadTimeout');
    final loadFailedMsg = jitsiText(context, 'loadFailed', {
      'domain': widget.jitsi.domain,
    });

    if (_claimedRoomId == null) {
      _fail(alreadyInCallMsg, canOpenInBrowser: false);
      return;
    }
    if (widget.jitsi.requiresJwtAuth) {
      _conferenceUrl = _buildUrl(startWithVideoMuted: false);
      _fail(jwtSubtitle, canOpenInBrowser: true);
      return;
    }

    final toRequest = <String>[
      PlatformPermissions.microphone,
      if (!widget.jitsi.isAudioOnly) PlatformPermissions.camera,
    ];
    Map<String, bool> granted;
    try {
      granted = await widget.permissions.request(toRequest);
    } catch (_) {
      granted = const {};
    }
    if (!_current) return;

    final microphone = granted[PlatformPermissions.microphone] ?? false;
    final camera =
        !widget.jitsi.isAudioOnly &&
        (granted[PlatformPermissions.camera] ?? false);
    if (!microphone) {
      _fail(micErrorMsg, canOpenInBrowser: false);
      return;
    }

    final url = _buildUrl(
      startWithVideoMuted: !widget.jitsi.isAudioOnly && !camera,
    );
    _conferenceUrl = url;
    _canOfferBrowser = true;

    final host = widget.webHostFactory(
      page: url,
      allowedDomain: widget.jitsi.domain,
      background: widget.palette.background,
      allowCamera: camera,
      allowMicrophone: microphone,
      onLoadError: _onLoadError,
      onPageFinished: _onPageFinished,
      onHangup: _onHangup,
    );
    _host = host;
    setState(() => _phase = _Phase.loading);
    if (!widget.jitsi.isAudioOnly && !camera) {
      _showNotice(camOffNotice);
    }

    _loadTimer = Timer(widget.loadTimeout, () {
      if (_current && _phase == _Phase.loading) {
        _fail(loadTimeoutMsg, canOpenInBrowser: true);
      }
    });

    try {
      await host.load(url);
    } catch (_) {
      if (_current) {
        _fail(loadFailedMsg, canOpenInBrowser: true);
      }
    }
  }

  void _onPageFinished() {
    _loadTimer?.cancel();
    if (_current && _phase == _Phase.loading) {
      setState(() => _phase = _Phase.ready);
    }
  }

  void _onLoadError(String description) {
    if (!_current || _phase == _Phase.failed) return;
    _host?.dispose();
    _host = null;
    _fail(
      jitsiText(context, 'loadFailed', {'domain': widget.jitsi.domain}),
      canOpenInBrowser: true,
    );
  }

  void _onHangup() {
    if (!_current) return;
    _host?.dispose();
    _host = null;
    _close();
  }

  void _fail(String message, {required bool canOpenInBrowser}) {
    _loadTimer?.cancel();
    if (!mounted) return;
    setState(() {
      _phase = _Phase.failed;
      _error = message;
      _canOfferBrowser = canOpenInBrowser;
    });
  }

  void _showNotice(String text) {
    if (!mounted) return;
    _noticeTimer?.cancel();
    setState(() => _notice = text);
    _noticeTimer = Timer(const Duration(seconds: 6), () {
      if (mounted) setState(() => _notice = null);
    });
  }

  void _close() {
    if (_closing || !mounted) return;
    _closing = true;
    _loadTimer?.cancel();
    final route = ModalRoute.of(context);
    final navigator = Navigator.of(context);
    if (route == null || !route.isActive) return;
    navigator.popUntil((r) => r == route);
    navigator.pop();
  }

  Future<void> _confirmLeave() async {
    if (_phase != _Phase.ready) {
      _close();
      return;
    }
    final leave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(jitsiText(context, 'leaveCallTitle')),
        content: Text(jitsiText(context, 'leaveCallBody')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(jitsiText(context, 'stay')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(jitsiText(context, 'leave')),
          ),
        ],
      ),
    );
    if (leave == true && mounted) {
      _host?.dispose();
      _host = null;
      _close();
    }
  }

  Future<void> _openInBrowser() async {
    final url = _conferenceUrl ?? _buildUrl(startWithVideoMuted: false);
    var launched = false;
    try {
      launched = await widget.externalLauncher(url);
    } catch (_) {
      launched = false;
    }
    if (!mounted) return;
    if (!launched) {
      _showNotice(jitsiText(context, 'browserOpenFailed'));
      return;
    }
    _host?.dispose();
    _host = null;
    _close();
  }

  @override
  void dispose() {
    widget.backend.removeListener(_onBackendChanged);
    _loadTimer?.cancel();
    _noticeTimer?.cancel();
    _host?.dispose();
    _host = null;
    if (_claimedRoomId != null) ActiveCall.leave(_claimedRoomId!);
    unawaited(_keepAwake(false));
    _owner.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final host = _host;
    final windowsDesktop =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.windows;
    final rightInset = windowsDesktop
        ? 12.0 + 3 * kDesktopCaptionButtonWidth
        : 12.0;

    return PopScope(
      canPop: _closing || _phase == _Phase.failed,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_confirmLeave());
      },
      child: Scaffold(
        backgroundColor: p.background,
        body: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (host != null && _phase != _Phase.failed) host.build(context),
              if (_phase == _Phase.ready)
                Positioned(
                  top: 8,
                  right: rightInset,
                  child: Row(
                    children: [
                      _JitsiControlButton(
                        key: const ValueKey('jitsi-open-browser'),
                        icon: Icons.open_in_new_rounded,
                        tooltip: jitsiText(context, 'openInBrowserTooltip'),
                        onTap: _openInBrowser,
                      ),
                      const SizedBox(width: 8),
                      _JitsiControlButton(
                        key: const ValueKey('jitsi-hang-up'),
                        icon: Icons.call_end_rounded,
                        tooltip: jitsiText(context, 'hangUpTooltip'),
                        background: const Color(0xFFD7263D),
                        onTap: _onHangup,
                      ),
                    ],
                  ),
                ),
              if (_phase == _Phase.starting || _phase == _Phase.loading)
                _JitsiStatusPanel(
                  palette: p,
                  title: jitsiText(context, 'connectingTitle'),
                  message: jitsiText(context, 'connectingSubtitle', {
                    'domain': widget.jitsi.domain,
                  }),
                  onClose: _close,
                  onOpenInBrowser: _canOfferBrowser ? _openInBrowser : null,
                ),
              if (_phase == _Phase.failed)
                _JitsiStatusPanel(
                  palette: p,
                  title: jitsiText(context, 'callUnavailable'),
                  message: _error,
                  onClose: _close,
                  onOpenInBrowser: _canOfferBrowser ? _openInBrowser : null,
                  failed: true,
                ),
              if (_notice != null)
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

class _JitsiStatusPanel extends StatelessWidget {
  const _JitsiStatusPanel({
    required this.palette,
    required this.title,
    required this.onClose,
    this.message,
    this.onOpenInBrowser,
    this.failed = false,
  });

  final AppPalette palette;
  final String title;
  final String? message;
  final VoidCallback onClose;
  final VoidCallback? onOpenInBrowser;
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
            Eyebrow('Jitsi Meet', palette: palette),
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
            if (failed && onOpenInBrowser != null) ...[
              AccentButton(
                key: const ValueKey('jitsi-error-open-browser'),
                palette: palette,
                label: jitsiText(context, 'openInBrowser'),
                icon: Icons.open_in_new_rounded,
                onPressed: onOpenInBrowser,
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: onClose,
                child: Text(jitsiText(context, 'close')),
              ),
            ] else if (failed)
              AccentButton(
                palette: palette,
                label: jitsiText(context, 'close'),
                icon: Icons.close_rounded,
                onPressed: onClose,
              )
            else ...[
              if (onOpenInBrowser != null)
                TextButton.icon(
                  onPressed: onOpenInBrowser,
                  icon: const Icon(Icons.open_in_new_rounded, size: 18),
                  label: Text(jitsiText(context, 'openInBrowser')),
                ),
              TextButton(
                onPressed: onClose,
                child: Text(jitsiText(context, 'cancel')),
              ),
            ],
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

class _JitsiControlButton extends StatelessWidget {
  const _JitsiControlButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.background,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final Color? background;

  @override
  Widget build(BuildContext context) => Material(
    color: background ?? Colors.black.withValues(alpha: 0.55),
    shape: const CircleBorder(),
    child: IconButton(
      tooltip: tooltip,
      onPressed: onTap,
      icon: Icon(icon, color: Colors.white, size: 20),
    ),
  );
}
