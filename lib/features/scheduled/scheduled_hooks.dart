// Hook implementations for the scheduled messages and undo send feature module.
//
// Send later (MSC4140 delayed events) and the undo-send grace period.
// Core screens call these through lib/hooks/registry.dart. Keep the function
// signatures stable; return empty lists / null / the input when not applicable.
import 'package:flutter/material.dart';

import '../../hooks/hook_types.dart';
import '../../l10n/app_localizations.dart';
import 'scheduled_features.dart';
import 'scheduled_list.dart';
import 'send_later_sheet.dart';
import 'undo_send_settings.dart';

/// Long-press send option: "Send later…".
List<ComposerSendOption> scheduledSendOptions(
  BuildContext context,
  RoomHookContext ctx,
) {
  if (scheduledFeaturesOf(ctx.backend) == null) return const [];
  final l10n = ParallaxLocalizations.of(context);
  return [
    ComposerSendOption(
      id: 'scheduled.send_later',
      icon: Icons.schedule_send_outlined,
      label: l10n.t('scheduled_send_later_ellipsis'),
      onSelected: (context, draft) => sendDraftLater(context, ctx, draft),
    ),
  ];
}

/// "1 scheduled message" banner under the room header.
List<Widget> scheduledRoomBanners(BuildContext context, RoomHookContext ctx) {
  if (scheduledFeaturesOf(ctx.backend) == null) return const [];
  return [
    ScheduledMessagesBanner(
      key: ValueKey('scheduled.banner.${ctx.roomId}'),
      backend: ctx.backend,
      palette: ctx.palette,
      roomId: ctx.roomId,
      encrypted: ctx.encrypted,
    ),
  ];
}

/// Settings → Chats → Sending: the undo send grace period. Shown whether or
/// not the homeserver supports send later, because undo send is local.
List<Widget> scheduledSettingsSections(
  BuildContext context,
  SettingsHookContext ctx,
) => [UndoSendSettingsSection(palette: ctx.palette)];
