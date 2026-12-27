// Hook implementations for the on-device translation module.
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../hooks/hook_types.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import 'translation.dart';

/// Long-press message action: "Translate".
List<MessageActionItem> translationMessageActions(
  BuildContext context,
  EntryHookContext ctx,
) {
  final entry = ctx.entry;
  final translatable =
      entry.kind == EntryKind.text ||
      entry.kind == EntryKind.emote ||
      entry.kind == EntryKind.notice;
  if (!translatable || entry.redacted || entry.body.trim().isEmpty) {
    return const [];
  }
  final l10n = ParallaxLocalizations.of(context);
  return [
    MessageActionItem(
      id: 'translation.translate',
      icon: Icons.translate_rounded,
      label: l10n.t('translation_translate'),
      onSelected: (context) =>
          showTranslationSheet(context, text: entry.body, palette: ctx.palette),
    ),
  ];
}

Future<void> showTranslationSheet(
  BuildContext context, {
  required String text,
  required AppPalette palette,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: palette.background,
    builder: (_) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: _TranslationSheet(text: text, palette: palette),
    ),
  );
}

class _TranslationSheet extends StatefulWidget {
  const _TranslationSheet({required this.text, required this.palette});
  final String text;
  final AppPalette palette;

  @override
  State<_TranslationSheet> createState() => _TranslationSheetState();
}

class _TranslationSheetState extends State<_TranslationSheet> {
  String _target = 'en';
  bool _busy = false;
  String? _result;
  String? _error;

  Future<void> _translate() async {
    if (!await TranslationConsent.hasConsented()) {
      if (!mounted) return;
      final agreed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) {
          final l10n = ParallaxLocalizations.of(dialogContext);
          return AlertDialog(
            title: Text(l10n.t('translation_consent_title')),
            content: Text(l10n.t('translation_consent_body')),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(l10n.t('common_cancel')),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: Text(l10n.t('common_continue')),
              ),
            ],
          );
        },
      );
      if (agreed != true) return;
      await TranslationConsent.record();
    }
    if (!mounted) return;
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    try {
      final result = await TranslationTools.translate(
        widget.text,
        target: _target,
      );
      if (mounted) setState(() => _result = result);
    } on TranslationUnavailable catch (error) {
      if (mounted) setState(() => _error = error.message);
    } catch (_) {
      if (mounted) {
        setState(
          () => _error = ParallaxLocalizations.of(
            context,
          ).t('translation_failed_retry'),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.translate_rounded, color: p.secondary),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  l10n.t('translation_translate'),
                  style: TextStyle(
                    color: p.foreground,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: p.raised,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(widget.text, style: TextStyle(color: p.muted)),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                l10n.t('translation_into'),
                style: TextStyle(color: p.foreground),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButton<String>(
                  key: const ValueKey('translation-target'),
                  value: _target,
                  isExpanded: true,
                  dropdownColor: p.surface,
                  style: TextStyle(color: p.foreground),
                  items: [
                    for (final (code, _) in translationLanguages)
                      DropdownMenuItem(
                        value: code,
                        child: Text(languageName(code, l10n)),
                      ),
                  ],
                  onChanged: _busy
                      ? null
                      : (value) => setState(() => _target = value ?? 'en'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AccentButton(
            key: const ValueKey('translation-run'),
            palette: p,
            label: _busy
                ? l10n.t('translation_working')
                : l10n.t('translation_translate'),
            icon: Icons.translate_rounded,
            onPressed: _busy ? null : _translate,
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!, style: TextStyle(color: p.accent)),
          ],
          if (_result != null) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: p.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: p.stroke),
              ),
              child: SelectableText(
                _result!,
                style: TextStyle(color: p.foreground, fontSize: 15),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
