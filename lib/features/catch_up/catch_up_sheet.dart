import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../l10n/app_localizations.dart';
import 'catch_up.dart';

/// Shows an on-device catch-up summary as a scrollable sheet.
Future<void> showCatchUpSheet(
  BuildContext context, {
  required CatchUpSummary summary,
  required String roomName,
  required AppPalette palette,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: palette.background,
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      builder: (context, scrollController) => CatchUpSheet(
        summary: summary,
        roomName: roomName,
        palette: palette,
        scrollController: scrollController,
      ),
    ),
  );
}

class CatchUpSheet extends StatelessWidget {
  const CatchUpSheet({
    super.key,
    required this.summary,
    required this.roomName,
    required this.palette,
    this.scrollController,
  });

  final CatchUpSummary summary;
  final String roomName;
  final AppPalette palette;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = palette;
    final s = summary;
    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
      children: [
        Row(
          children: [
            Icon(Icons.auto_awesome_rounded, color: p.secondary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l10n.t('catch_up_sheet_title', {'room': roomName}),
                style: TextStyle(
                  color: p.foreground,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.t('catch_up_privacy_note'),
          style: TextStyle(color: p.muted, fontSize: 12),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.t('catch_up_summary_counts', {
            'messages': s.messageCount,
            'senders': s.senderCount,
          }),
          style: TextStyle(color: p.foreground, fontWeight: FontWeight.w600),
        ),
        if (s.topSenders.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            l10n.t('catch_up_most_active', {
              'senders': s.topSenders
                  .map((e) => '${e.$1} (${e.$2})')
                  .join(', '),
            }),
            style: TextStyle(color: p.muted, fontSize: 13),
          ),
        ],
        if (s.mediaCount > 0 || s.linkCount > 0) ...[
          const SizedBox(height: 8),
          Text(
            l10n.t('catch_up_media_and_links', {
              'media': s.mediaCount,
              'links': s.linkCount,
            }),
            style: TextStyle(color: p.muted, fontSize: 13),
          ),
        ],
        _section(
          p,
          l10n.t('catch_up_section_mentions'),
          Icons.alternate_email_rounded,
          s.mentions,
        ),
        _section(
          p,
          l10n.t('catch_up_section_questions'),
          Icons.help_outline_rounded,
          s.questions,
        ),
        _section(
          p,
          l10n.t('catch_up_section_threads'),
          Icons.forum_outlined,
          s.threads,
        ),
        _section(
          p,
          l10n.t('catch_up_section_polls'),
          Icons.poll_outlined,
          s.polls,
        ),
        if (s.mentions.isEmpty &&
            s.questions.isEmpty &&
            s.threads.isEmpty &&
            s.polls.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(
              l10n.t('catch_up_empty_highlights'),
              style: TextStyle(color: p.muted),
            ),
          ),
      ],
    );
  }

  Widget _section(
    AppPalette p,
    String title,
    IconData icon,
    List<CatchUpItem> items,
  ) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: p.secondary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: p.foreground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(color: p.foreground, fontSize: 13.5),
                  children: [
                    TextSpan(
                      text: '${item.sender}: ',
                      style: TextStyle(
                        color: p.secondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(text: item.text),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
