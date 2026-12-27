// Hook implementations for the widgets / integrations module.
import 'package:flutter/material.dart';

import '../../hooks/hook_types.dart';
import '../../l10n/app_localizations.dart';
import 'room_widgets_screen.dart';
import 'widgets_host.dart';

/// Room details → "Apps & widgets".
List<Widget> widgetsRoomDetailsSections(
  BuildContext context,
  RoomHookContext ctx,
) {
  final features = widgetsFeaturesOf(ctx.backend);
  if (features == null || (ctx.room?.invited ?? false)) return const [];
  final l10n = ParallaxLocalizations.of(context);
  final count = features.roomWidgets(ctx.roomId).length;
  return [
    ListTile(
      key: const ValueKey('widgets-room-details-tile'),
      leading: const Icon(Icons.widgets_outlined),
      title: Text(l10n.t('widgets_host_title')),
      subtitle: Text(l10n.t('widgets_host_count_summary', {'count': count})),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => RoomWidgetsScreen(
            backend: ctx.backend,
            roomId: ctx.roomId,
            roomName: ctx.room?.name ?? l10n.t('widgets_host_this_room'),
            palette: ctx.palette,
            features: features,
          ),
        ),
      ),
    ),
  ];
}
