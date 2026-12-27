// Hook implementations for the chat-export module.
import 'package:flutter/material.dart';

import '../../hooks/hook_types.dart';
import '../../l10n/app_localizations.dart';
import 'chat_export_features.dart';
import 'chat_export_screen.dart';

/// Room details → "Export chat".
List<Widget> chatExportRoomDetailsSections(
  BuildContext context,
  RoomHookContext ctx,
) {
  final features = chatExportFeaturesOf(ctx.backend);
  if (features == null || (ctx.room?.invited ?? false)) return const [];
  final l10n = ParallaxLocalizations.of(context);
  return [
    ListTile(
      key: const ValueKey('chat-export-tile'),
      leading: const Icon(Icons.ios_share_outlined),
      title: Text(l10n.t('chat_export_title')),
      subtitle: Text(l10n.t('chat_export_tile_subtitle')),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => ChatExportScreen(
            features: features,
            roomId: ctx.roomId,
            roomName: ctx.room?.name ?? l10n.t('chat_export_this_room'),
            palette: ctx.palette,
          ),
        ),
      ),
    ),
  ];
}
