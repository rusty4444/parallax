import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import 'live_location_features.dart';
import 'live_location_format.dart';
import 'live_location_model.dart';
import 'position_source.dart';

/// Element X disclaimer shown before sharing.
String get liveLocationDisclaimer =>
    ParallaxLocalizations.current.t('live_loc_disclaimer');

String get liveLocationBackgroundNote =>
    ParallaxLocalizations.current.t('live_loc_background_note');

String get liveLocationNoPermission =>
    ParallaxLocalizations.current.t('live_loc_no_permission');

/// "Share live location": checks the room's power levels, offers 15 minutes
/// / 1 hour / 8 hours, then asks for location access (prompting only now,
/// because the user tapped) and starts sharing. Returns whether sharing
/// started.
Future<bool> startLiveLocationFlow(
  BuildContext context, {
  required LiveLocationFeatures features,
  required String roomId,
  required AppPalette palette,
}) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final l10n = ParallaxLocalizations.of(context);
  if (!features.canShareIn(roomId)) {
    messenger?.showSnackBar(
      SnackBar(content: Text(l10n.t('live_loc_no_permission'))),
    );
    return false;
  }
  final duration = await showLiveLocationDurationSheet(context, palette);
  if (duration == null || !context.mounted) return false;
  final access = await features.positions.request();
  if (!context.mounted) return false;
  if (access != LocationAccess.granted) {
    await explainLocationAccess(context, access, features.positions);
    return false;
  }
  try {
    await features.startSharing(roomId, duration.duration);
  } catch (_) {
    messenger?.showSnackBar(
      SnackBar(content: Text(l10n.t('live_loc_start_error'))),
    );
    return false;
  }
  return true;
}

/// Explains why location is unavailable, offering the relevant settings.
Future<void> explainLocationAccess(
  BuildContext context,
  LocationAccess access,
  LivePositionSource positions,
) async {
  final l10n = ParallaxLocalizations.of(context);
  final (message, settings) = switch (access) {
    LocationAccess.serviceDisabled => (
      l10n.t('live_loc_gps_disabled'),
      positions.openLocationSettings,
    ),
    LocationAccess.deniedForever => (
      l10n.t('live_loc_permission_denied_forever'),
      positions.openAppSettings,
    ),
    LocationAccess.denied => (l10n.t('live_loc_permission_denied'), null),
    LocationAccess.unavailable ||
    LocationAccess.granted => (l10n.t('live_loc_permission_unavailable'), null),
  };
  final open = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      final dialogL10n = ParallaxLocalizations.of(dialogContext);
      return AlertDialog(
        title: Text(dialogL10n.t('live_loc_title')),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(
              settings == null
                  ? dialogL10n.t('common_ok')
                  : dialogL10n.t('common_cancel'),
            ),
          ),
          if (settings != null)
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(dialogL10n.t('live_loc_open_settings')),
            ),
        ],
      );
    },
  );
  if (open == true && settings != null) await settings();
}

/// Duration picker: 15 minutes, 1 hour or 8 hours (as Element offers).
Future<LiveShareDuration?> showLiveLocationDurationSheet(
  BuildContext context,
  AppPalette palette,
) => showModalBottomSheet<LiveShareDuration>(
  context: context,
  backgroundColor: palette.surface,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => _DurationSheet(palette: palette),
);

class _DurationSheet extends StatefulWidget {
  const _DurationSheet({required this.palette});
  final AppPalette palette;

  @override
  State<_DurationSheet> createState() => _DurationSheetState();
}

class _DurationSheetState extends State<_DurationSheet> {
  LiveShareDuration _selected = LiveShareDuration.fifteenMinutes;

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final l10n = ParallaxLocalizations.of(context);
    final now = DateTime.now();
    final use24 = use24HourOf(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Eyebrow(l10n.t('live_loc_title'), palette: p),
            const SizedBox(height: 6),
            Text(
              l10n.t('live_loc_share_action'),
              style: TextStyle(
                color: p.foreground,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.t('live_loc_choose_duration'),
              style: TextStyle(color: p.muted, fontSize: 13),
            ),
            const SizedBox(height: 8),
            for (final option in LiveShareDuration.values)
              ListTile(
                key: ValueKey('live-duration-${option.name}'),
                contentPadding: EdgeInsets.zero,
                selected: option == _selected,
                leading: Icon(
                  option == _selected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  color: option == _selected ? p.accent : p.muted,
                ),
                title: Text(
                  option.labelOf(l10n),
                  style: TextStyle(color: p.foreground),
                ),
                subtitle: Text(
                  l10n.t('live_loc_until_time', {
                    'time': formatEndTime(
                      now.add(option.duration),
                      now,
                      use24Hour: use24,
                      l10n: l10n,
                    ),
                  }),
                  style: TextStyle(color: p.muted, fontSize: 12),
                ),
                onTap: () => setState(() => _selected = option),
              ),
            const SizedBox(height: 8),
            Text(
              l10n.t('live_loc_disclaimer'),
              style: TextStyle(color: p.muted, fontSize: 12),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.t('live_loc_background_note'),
              style: TextStyle(color: p.muted, fontSize: 12),
            ),
            const SizedBox(height: 14),
            AccentButton(
              palette: p,
              label: l10n.t('live_loc_share_action'),
              icon: Icons.share_location_rounded,
              onPressed: () => Navigator.pop(context, _selected),
            ),
          ],
        ),
      ),
    );
  }
}
