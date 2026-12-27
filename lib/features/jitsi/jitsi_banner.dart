import 'dart:async';

import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import 'jitsi_call_screen.dart';
import 'jitsi_features.dart';
import 'jitsi_join.dart';
import 'jitsi_strings.dart';
import 'jitsi_trust_store.dart';
import 'jitsi_widget.dart';

/// Room banner matching `OngoingCallBanner` when a Jitsi call widget exists.
class JitsiCallBanner extends StatefulWidget {
  const JitsiCallBanner({
    super.key,
    required this.features,
    required this.backend,
    required this.roomId,
    required this.palette,
    this.trustStore,
    this.externalLauncher = defaultJitsiExternalLauncher,
  });

  final JitsiFeatures features;
  final ChatBackend backend;
  final String roomId;
  final AppPalette palette;
  final JitsiTrustStore? trustStore;
  final JitsiExternalLauncher externalLauncher;

  @override
  State<JitsiCallBanner> createState() => _JitsiCallBannerState();
}

class _JitsiCallBannerState extends State<JitsiCallBanner> {
  StreamSubscription<String>? _subscription;
  late List<JitsiWidget> _calls;

  @override
  void initState() {
    super.initState();
    _attach();
  }

  @override
  void didUpdateWidget(JitsiCallBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.features, widget.features) ||
        !identical(oldWidget.backend, widget.backend) ||
        oldWidget.roomId != widget.roomId) {
      _detach();
      _attach();
    }
  }

  void _attach() {
    _calls = _read();
    widget.backend.addListener(_refresh);
    _subscription = widget.features.jitsiChanges
        .where((room) => room == widget.roomId)
        .listen((_) => _refresh());
  }

  void _detach() {
    widget.backend.removeListener(_refresh);
    unawaited(_subscription?.cancel());
    _subscription = null;
  }

  List<JitsiWidget> _read() {
    try {
      return widget.features.roomJitsiCalls(widget.roomId);
    } catch (_) {
      return const [];
    }
  }

  void _refresh() {
    if (!mounted) return;
    setState(() => _calls = _read());
  }

  @override
  void dispose() {
    _detach();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_calls.isEmpty) return const SizedBox.shrink();
    final jitsi = _calls.first;
    final p = widget.palette;
    final allowed = widget.features.canJoinJitsiCall(widget.roomId);
    final jwt = jitsi.requiresJwtAuth;
    final title = jwt
        ? jitsiText(context, 'bannerTitleJwt')
        : jitsiText(context, 'bannerTitle');
    final subtitle = jwt
        ? jitsiText(context, 'bannerSubtitleJwt')
        : jitsiText(
            context,
            jitsi.isAudioOnly ? 'bannerSubtitleAudio' : 'bannerSubtitleVideo',
            {'domain': jitsi.domain},
          );
    final buttonLabel = jwt
        ? jitsiText(context, 'openInBrowser')
        : jitsiText(context, 'joinButton');

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 6),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: p.accent.withValues(alpha: 0.55)),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                gradient: accentGradient(p),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                jwt
                    ? Icons.open_in_browser_rounded
                    : jitsi.isAudioOnly
                    ? Icons.call_rounded
                    : Icons.videocam_rounded,
                color: p.accentOn,
                size: 21,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: p.foreground,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: p.muted, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              key: ValueKey('jitsi-banner-action-${widget.roomId}'),
              onPressed: allowed
                  ? () => unawaited(
                      openJitsiCall(
                        context,
                        backend: widget.backend,
                        roomId: widget.roomId,
                        jitsi: jitsi,
                        palette: p,
                        features: widget.features,
                        trustStore: widget.trustStore,
                        externalLauncher: widget.externalLauncher,
                      ),
                    )
                  : null,
              style: FilledButton.styleFrom(
                backgroundColor: p.accent,
                foregroundColor: p.accentOn,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(buttonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
