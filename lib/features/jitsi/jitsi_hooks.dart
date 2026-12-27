import 'package:flutter/material.dart';

import '../../hooks/hook_types.dart';
import 'jitsi_banner.dart';
import 'jitsi_features.dart';

/// Room banner hook for active Jitsi conference widgets.
List<Widget> jitsiRoomBanners(BuildContext context, RoomHookContext ctx) {
  final features = jitsiFeaturesOf(ctx.backend);
  if (features == null || (ctx.room?.invited ?? false)) return const [];
  return [
    JitsiCallBanner(
      key: ValueKey('jitsi-banner-${ctx.roomId}'),
      features: features,
      backend: ctx.backend,
      roomId: ctx.roomId,
      palette: ctx.palette,
    ),
  ];
}
