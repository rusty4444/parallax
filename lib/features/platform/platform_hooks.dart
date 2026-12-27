// Hook implementations for the platform integration feature module.
//
// Share intents, deep links and UnifiedPush.
// Core screens call these through lib/hooks/registry.dart. Keep the function
// signatures stable; return empty lists / null when not applicable.
//
// For in-app link taps, other modules import
// `lib/features/platform/matrix_link_opener.dart` and call
// `openMatrixLink(context, backend, palette, uri)`; it returns false for
// non-Matrix links so the caller can fall back to the browser.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../hooks/hook_types.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import 'matrix_link_opener.dart';
import 'platform_intents_host.dart';
import 'share_shortcuts.dart';
import 'windows_bootstrap.dart';

/// Wraps the signed-in app to route share intents and matrix.to links, and
/// to offer its recent chats in Android's share sheet.
Widget wrapWithPlatformIntents(
  BuildContext context,
  AppHookContext ctx,
  Widget child,
) => PlatformIntentsHost(
  app: ctx,
  child: ShareShortcutsHost(
    // Another account starts from an empty list.
    key: ValueKey(
      'share-shortcuts:${BackendSessionOwner.keyFor(ctx.backend) ?? ''}',
    ),
    app: ctx,
    child: child,
  ),
);

List<Widget> platformSettingsSections(
  BuildContext context,
  SettingsHookContext ctx,
) => [_LinksAndSharingSection(backend: ctx.backend, palette: ctx.palette)];

class _LinksAndSharingSection extends StatelessWidget {
  const _LinksAndSharingSection({required this.backend, required this.palette});
  final ChatBackend backend;
  final AppPalette palette;

  Future<void> _openLink(BuildContext context) async {
    final controller = TextEditingController();
    try {
      final value = await showDialog<String>(
        context: context,
        builder: (dialogContext) {
          final l10n = ParallaxLocalizations.of(dialogContext);
          return AlertDialog(
            title: Text(l10n.t('platform_open_matrix_link')),
            content: TextField(
              controller: controller,
              autofocus: true,
              autocorrect: false,
              keyboardType: TextInputType.url,
              decoration: InputDecoration(
                labelText: l10n.t('platform_link_label'),
                hintText: 'https://matrix.to/#/#room:example.org',
              ),
              onSubmitted: (value) =>
                  Navigator.pop(dialogContext, value.trim()),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(l10n.t('common_cancel')),
              ),
              FilledButton(
                onPressed: () =>
                    Navigator.pop(dialogContext, controller.text.trim()),
                child: Text(l10n.t('common_open')),
              ),
            ],
          );
        },
      );
      if (value == null || value.isEmpty || !context.mounted) return;
      final uri = Uri.tryParse(value);
      final opened =
          uri != null && await openMatrixLink(context, backend, palette, uri);
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(
                context,
              ).t('platform_invalid_matrix_link'),
            ),
          ),
        );
      }
    } finally {
      controller.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = palette;
    final l10n = ParallaxLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Eyebrow(l10n.t('platform_links_and_sharing'), palette: p),
        const SizedBox(height: 10),
        Material(
          color: p.surface,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: p.stroke),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 10, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isWindowsDesktop
                      ? l10n.t('platform_sharing_desc_windows')
                      : (!kIsWeb &&
                            (defaultTargetPlatform == TargetPlatform.iOS ||
                                defaultTargetPlatform == TargetPlatform.macOS))
                      ? l10n.t('platform_sharing_desc_apple')
                      : l10n.t('platform_sharing_desc_android'),
                  style: TextStyle(color: p.muted, fontSize: 12),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.link_rounded, color: p.secondary),
                  title: Text(l10n.t('platform_open_matrix_link')),
                  subtitle: Text(l10n.t('platform_open_matrix_link_subtitle')),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => unawaited(_openLink(context)),
                ),
              ],
            ),
          ),
        ),
        // Same spacing as SettingsGroup on the settings pages.
        const SizedBox(height: 18),
      ],
    );
  }
}
