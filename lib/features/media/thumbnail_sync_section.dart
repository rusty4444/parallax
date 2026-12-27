import 'dart:async';

import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import 'thumbnail_sync.dart';

/// Settings → Media → Offline thumbnails: "Sync thumbnails" with progress,
/// the space they use, and clearing them.
class ThumbnailSyncSection extends StatefulWidget {
  const ThumbnailSyncSection({
    super.key,
    required this.sync,
    required this.palette,
  });

  final ThumbnailSync sync;
  final AppPalette palette;

  @override
  State<ThumbnailSyncSection> createState() => _ThumbnailSyncSectionState();
}

class _ThumbnailSyncSectionState extends State<ThumbnailSyncSection> {
  bool _clearing = false;

  @override
  void initState() {
    super.initState();
    unawaited(widget.sync.refreshUsage());
  }

  @override
  void didUpdateWidget(ThumbnailSyncSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.sync, widget.sync)) {
      unawaited(widget.sync.refreshUsage());
    }
  }

  Future<void> _clear() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final dialogL10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(dialogL10n.t('media_thumbnails_clear_title')),
          content: Text(dialogL10n.t('media_thumbnails_clear_body')),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(dialogL10n.t('common_cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(dialogL10n.t('common_clear')),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;
    setState(() => _clearing = true);
    try {
      await widget.sync.clear();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(
                context,
              ).t('media_thumbnails_clear_failed'),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _clearing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    final muted = TextStyle(color: p.muted, fontSize: 12, height: 1.35);
    return ListenableBuilder(
      listenable: widget.sync,
      builder: (context, _) {
        final state = widget.sync.state;
        final usage = widget.sync.usage;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Eyebrow(l10n.t('media_thumbnails_section'), palette: p),
            const SizedBox(height: 10),
            Material(
              color: p.surface,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: p.stroke),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.download_for_offline_outlined,
                      color: p.secondary,
                    ),
                    title: Text(l10n.t('media_thumbnails_sync_title')),
                    subtitle: Text(l10n.t('media_thumbnails_sync_subtitle')),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    child: state.running
                        ? _progress(l10n, p, state, muted)
                        : _idle(l10n, state, muted),
                  ),
                  Divider(height: 1, color: p.stroke),
                  ListTile(
                    key: const ValueKey('thumbnails.usage'),
                    leading: Icon(
                      Icons.sd_storage_outlined,
                      color: p.secondary,
                    ),
                    title: Text(l10n.t('media_thumbnails_saved_on_device')),
                    subtitle: Text(
                      usage == null
                          ? l10n.t('media_thumbnails_checking')
                          : usage.files == 0
                          ? l10n.t('media_thumbnails_nothing_saved')
                          : l10n.t('media_thumbnails_usage', {
                              'size': formatBytes(usage.bytes),
                              'count': usage.files,
                              'formattedCount': formatCount(usage.files),
                            }),
                    ),
                    trailing: TextButton(
                      key: const ValueKey('thumbnails.clear'),
                      onPressed:
                          state.running ||
                              _clearing ||
                              usage == null ||
                              usage.files == 0
                          ? null
                          : _clear,
                      child: Text(l10n.t('common_clear')),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 8, 6, 0),
              child: Text(
                l10n.t('media_thumbnails_footnote'),
                style: TextStyle(color: p.muted, fontSize: 12),
              ),
            ),
            const SizedBox(height: 18),
          ],
        );
      },
    );
  }

  Widget _progress(
    ParallaxLocalizations l10n,
    AppPalette p,
    ThumbnailSyncState state,
    TextStyle muted,
  ) => Column(
    key: const ValueKey('thumbnails.progress'),
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: LinearProgressIndicator(
          value: state.fraction,
          minHeight: 6,
          color: p.accent,
          backgroundColor: p.raised,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        state.roomsTotal == 0
            ? l10n.t('media_thumbnails_finding_chats')
            : l10n.t('media_thumbnails_progress_chats', {
                'done': formatCount(state.roomsDone),
                'total': formatCount(state.roomsTotal),
                'counts': _counts(l10n, state),
              }),
        style: muted,
      ),
      const SizedBox(height: 10),
      Align(
        // Same place as the start button, so it doesn't jump.
        alignment: Alignment.centerLeft,
        child: OutlinedButton.icon(
          key: const ValueKey('thumbnails.stop'),
          onPressed: widget.sync.stop,
          icon: const Icon(Icons.stop_circle_outlined),
          label: Text(l10n.t('media_thumbnails_stop')),
        ),
      ),
    ],
  );

  Widget _idle(
    ParallaxLocalizations l10n,
    ThumbnailSyncState state,
    TextStyle muted,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (_summary(l10n, state) case final summary?) ...[
        Text(summary, key: const ValueKey('thumbnails.summary'), style: muted),
        const SizedBox(height: 10),
      ],
      FilledButton.icon(
        key: const ValueKey('thumbnails.start'),
        onPressed: _clearing ? null : () => unawaited(widget.sync.start()),
        icon: const Icon(Icons.sync_rounded),
        label: Text(
          state.finished || state.stopped
              ? l10n.t('media_thumbnails_sync_again')
              : l10n.t('media_thumbnails_start_sync'),
        ),
      ),
    ],
  );

  static String _counts(ParallaxLocalizations l10n, ThumbnailSyncState state) =>
      [
        l10n.t('media_thumbnails_count_saved', {
          'count': formatCount(state.saved),
        }),
        if (state.alreadySaved > 0)
          l10n.t('media_thumbnails_count_already_saved', {
            'count': formatCount(state.alreadySaved),
          }),
        if (state.failed > 0)
          l10n.t('media_thumbnails_count_failed', {
            'count': formatCount(state.failed),
          }),
      ].join(' · ');

  static String? _summary(
    ParallaxLocalizations l10n,
    ThumbnailSyncState state,
  ) {
    if (state.error case final error?) {
      return state.roomsDone == 0
          ? error
          : l10n.t('media_thumbnails_error_with_counts', {
              'error': error,
              'counts': _counts(l10n, state),
            });
    }
    if (state.stopped) {
      return l10n.t('media_thumbnails_stopped_summary', {
        'done': formatCount(state.roomsDone),
        'total': formatCount(state.roomsTotal),
        'counts': _counts(l10n, state),
      });
    }
    if (state.finished) {
      final counts = _counts(l10n, state);
      return state.failed > 0
          ? l10n.t('media_thumbnails_done_with_failures', {'counts': counts})
          : l10n.t('media_thumbnails_done', {'counts': counts});
    }
    return null;
  }
}

/// "1,234".
String formatCount(int value) {
  final digits = value.abs().toString();
  final grouped = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) grouped.write(',');
    grouped.write(digits[i]);
  }
  return value < 0 ? '-$grouped' : grouped.toString();
}

/// "512 KB", "84 MB", "1.2 GB".
String formatBytes(int bytes) {
  const kb = 1024;
  const mb = kb * 1024;
  const gb = mb * 1024;
  if (bytes >= gb) return '${(bytes / gb).toStringAsFixed(1)} GB';
  if (bytes >= mb) return '${(bytes / mb).round()} MB';
  if (bytes >= kb) return '${(bytes / kb).round()} KB';
  return '$bytes B';
}
