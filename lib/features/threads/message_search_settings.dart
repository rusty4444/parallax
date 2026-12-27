import 'dart:async';

import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import 'local_message_search.dart';

/// Privacy note shown wherever device search can be turned on or off.
String get deviceSearchPrivacyNote =>
    ParallaxLocalizations.current.t('threads_search_privacy_note');

/// Asks before turning device search off (which deletes the index).
Future<bool> confirmDeviceSearchOff(BuildContext context) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(l10n.t('threads_search_off_title')),
          content: Text(l10n.t('threads_search_off_body')),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l10n.t('common_cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l10n.t('threads_search_turn_off')),
            ),
          ],
        );
      },
    ) ??
    false;

/// Settings card: turn device search on/off and clear the index.
class DeviceSearchSettingsCard extends StatefulWidget {
  const DeviceSearchSettingsCard({
    super.key,
    required this.search,
    required this.palette,
    this.onChanged,
  });
  final LocalMessageSearch search;
  final AppPalette palette;

  /// Called after the enabled state changed or the index was cleared.
  final VoidCallback? onChanged;

  @override
  State<DeviceSearchSettingsCard> createState() =>
      _DeviceSearchSettingsCardState();
}

class _DeviceSearchSettingsCardState extends State<DeviceSearchSettingsCard> {
  bool? _enabled;
  bool _busy = false;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(covariant DeviceSearchSettingsCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.search, widget.search)) {
      _enabled = null;
      unawaited(_load());
    }
  }

  @override
  void dispose() {
    _generation++;
    super.dispose();
  }

  Future<void> _load() async {
    final generation = ++_generation;
    try {
      final enabled = await widget.search.isEnabled();
      if (mounted && generation == _generation) {
        setState(() => _enabled = enabled);
      }
    } catch (_) {
      if (mounted && generation == _generation) {
        setState(() => _enabled = false);
      }
    }
  }

  Future<void> _run(Future<void> Function() action, String failure) async {
    if (_busy) return;
    final generation = ++_generation;
    final messenger = ScaffoldMessenger.maybeOf(context);
    setState(() => _busy = true);
    try {
      await action();
      widget.onChanged?.call();
    } catch (_) {
      messenger?.showSnackBar(SnackBar(content: Text(failure)));
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _busy = false);
        unawaited(_load());
      }
    }
  }

  Future<void> _toggle(bool enabled) async {
    if (!enabled && !await confirmDeviceSearchOff(context)) return;
    if (!mounted) return;
    await _run(
      () => widget.search.setEnabled(enabled),
      ParallaxLocalizations.of(context).t('threads_search_toggle_error'),
    );
  }

  Future<void> _clear() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(l10n.t('threads_search_clear_title')),
          content: Text(l10n.t('threads_search_clear_body')),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l10n.t('common_cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l10n.t('common_clear')),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;
    await _run(
      widget.search.clear,
      ParallaxLocalizations.of(context).t('threads_search_clear_error'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final l10n = ParallaxLocalizations.of(context);
    final enabled = _enabled;
    // Heading above the card, like the other settings sections.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Eyebrow(l10n.t('threads_search_eyebrow'), palette: p),
        const SizedBox(height: 10),
        Material(
          color: p.surface,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: p.stroke),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 8, 12, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _rows(p, l10n, enabled),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _rows(AppPalette p, ParallaxLocalizations l10n, bool? enabled) =>
      [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            l10n.t('threads_search_toggle_title'),
            style: TextStyle(color: p.foreground),
          ),
          subtitle: Text(
            l10n.t('threads_search_toggle_subtitle'),
            style: TextStyle(color: p.muted, fontSize: 12),
          ),
          value: enabled ?? false,
          onChanged: enabled == null || _busy ? null : _toggle,
        ),
        Text(
          l10n.t('threads_search_privacy_note'),
          style: TextStyle(color: p.muted, fontSize: 12, height: 1.4),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: _busy || enabled != true ? null : _clear,
            icon: const Icon(Icons.delete_sweep_outlined),
            label: Text(l10n.t('threads_search_clear_button')),
          ),
        ),
      ];
}
