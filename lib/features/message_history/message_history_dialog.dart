import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../l10n/app_localizations.dart';
import 'message_history.dart';

String _formatVersionTime(BuildContext context, DateTime time) {
  final local = time.toLocal();
  final localizations = MaterialLocalizations.of(context);
  final date = localizations.formatShortDate(local);
  final clock = localizations.formatTimeOfDay(TimeOfDay.fromDateTime(local));
  return '$date · $clock';
}

/// Shows the edit history or last known content of a bridged message.
Future<void> showMessageHistory(
  BuildContext context, {
  required List<MessageVersion> versions,
  required bool deleted,
  String? removedBy,
  DateTime? removedAt,
  AppPalette? palette,
}) {
  final theme = Theme.of(context);
  final mutedColor = palette?.muted ?? theme.colorScheme.onSurfaceVariant;
  final cardBg =
      palette?.surface ??
      theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.55);
  final borderColor = palette?.stroke ?? theme.colorScheme.outlineVariant;
  final accentColor = palette?.secondary ?? theme.colorScheme.primary;
  final bodyColor = palette?.foreground ?? theme.colorScheme.onSurface;
  final remover = removedBy?.trim();
  final hasRemover = remover != null && remover.isNotEmpty;

  return showDialog<void>(
    context: context,
    builder: (dialogContext) {
      final l10n = ParallaxLocalizations.of(dialogContext);
      final removedHeader = deleted && (hasRemover || removedAt != null)
          ? [
              if (hasRemover)
                l10n.t('msg_history_removed_by', {'remover': remover})
              else
                l10n.t('msg_history_removed'),
              if (removedAt != null)
                _formatVersionTime(dialogContext, removedAt),
            ].join(' · ')
          : null;
      return AlertDialog(
        title: Text(
          deleted
              ? l10n.t('msg_history_deleted_title')
              : l10n.t('msg_history_edit_title'),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (removedHeader != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    removedHeader,
                    style: TextStyle(fontSize: 12, color: mutedColor),
                  ),
                ),
              if (versions.isEmpty)
                Text(
                  l10n.t('msg_history_empty'),
                  style: TextStyle(fontSize: 14, color: mutedColor),
                )
              else
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < versions.length; i++) ...[
                          if (i > 0) const SizedBox(height: 8),
                          _VersionCard(
                            version: versions[i],
                            timestamp: _formatVersionTime(
                              dialogContext,
                              versions[i].time,
                            ),
                            background: cardBg,
                            border: borderColor,
                            accent: accentColor,
                            muted: mutedColor,
                            foreground: bodyColor,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.t('common_close')),
          ),
        ],
      );
    },
  );
}

class _VersionCard extends StatelessWidget {
  const _VersionCard({
    required this.version,
    required this.timestamp,
    required this.background,
    required this.border,
    required this.accent,
    required this.muted,
    required this.foreground,
  });

  final MessageVersion version;
  final String timestamp;
  final Color background;
  final Color border;
  final Color accent;
  final Color muted;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 2,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                version.isOriginal
                    ? l10n.t('msg_history_original')
                    : l10n.t('msg_history_edited'),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: accent,
                ),
              ),
              Text(
                version.senderLabel,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: foreground,
                ),
              ),
              Text(timestamp, style: TextStyle(fontSize: 11, color: muted)),
            ],
          ),
          const SizedBox(height: 6),
          SelectableText(
            version.body,
            style: TextStyle(fontSize: 14, height: 1.35, color: foreground),
          ),
        ],
      ),
    );
  }
}
