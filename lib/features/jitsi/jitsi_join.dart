import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../platform_permissions.dart';
import '../call/active_call.dart';
import 'jitsi_call_screen.dart';
import 'jitsi_features.dart';
import 'jitsi_strings.dart';
import 'jitsi_trust_store.dart';
import 'jitsi_web_host.dart';
import 'jitsi_widget.dart';

/// Runs the safety checks and joins [jitsi] in-app (or opens the browser for
/// `openidtoken-jwt` widgets).
Future<void> openJitsiCall(
  BuildContext context, {
  required ChatBackend backend,
  required String roomId,
  required JitsiWidget jitsi,
  required AppPalette palette,
  JitsiFeatures? features,
  JitsiTrustStore? trustStore,
  JitsiExternalLauncher externalLauncher = defaultJitsiExternalLauncher,
  PlatformPermissions permissions = const PlatformPermissions(),
  JitsiWebHostFactory webHostFactory = createPlatformJitsiWebHost,
  JitsiKeepAwake keepAwake = const WakelockJitsiKeepAwake(),
  NavigatorState? navigator,
}) async {
  final current = ActiveCall.roomId.value;
  if (current != null) {
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(
        content: Text(
          current == roomId
              ? jitsiText(context, 'alreadyThisCall')
              : jitsiText(context, 'alreadyInCall'),
        ),
      ),
    );
    return;
  }

  final resolvedFeatures = features ?? jitsiFeaturesOf(backend);
  final displayName =
      resolvedFeatures?.displayNameForRoom(roomId) ?? backend.userId ?? '';
  final conferenceUrl = buildJitsiConferenceUrl(
    jitsi,
    displayName: displayName,
  );

  if (jitsi.requiresJwtAuth) {
    final openBrowser = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(jitsiText(context, 'jwtTitle')),
        content: Text(jitsiText(context, 'jwtBody', {'domain': jitsi.domain})),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(jitsiText(context, 'cancel')),
          ),
          FilledButton(
            key: const ValueKey('jitsi-jwt-open-browser'),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(jitsiText(context, 'openInBrowser')),
          ),
        ],
      ),
    );
    if (openBrowser != true) return;
    var launched = false;
    try {
      launched = await externalLauncher(conferenceUrl);
    } catch (_) {
      launched = false;
    }
    if (!launched && context.mounted) {
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(content: Text(jitsiText(context, 'browserOpenFailed'))),
      );
    }
    return;
  }

  final store = trustStore ?? JitsiTrustStore.instance;
  final trusted = await store.isTrusted(jitsi.domain);
  if (!context.mounted) return;
  if (!trusted) {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          jitsiText(context, 'confirmDomainTitle', {'domain': jitsi.domain}),
        ),
        content: Text(
          jitsiText(context, 'confirmDomainBody', {'domain': jitsi.domain}),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(jitsiText(context, 'cancel')),
          ),
          FilledButton(
            key: const ValueKey('jitsi-domain-confirm'),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(jitsiText(context, 'confirmJoin')),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await store.trust(jitsi.domain);
    if (!context.mounted) return;
  }

  final nav = navigator ?? Navigator.of(context);
  await nav.push(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => JitsiCallScreen(
        backend: backend,
        roomId: roomId,
        jitsi: jitsi,
        palette: palette,
        features: resolvedFeatures,
        permissions: permissions,
        webHostFactory: webHostFactory,
        keepAwake: keepAwake,
        externalLauncher: externalLauncher,
      ),
    ),
  );
}
