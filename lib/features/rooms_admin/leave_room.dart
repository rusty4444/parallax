import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../l10n/app_localizations.dart';
import '../../room_details.dart';
import 'admin_ui.dart';
import 'roles_permissions_screen.dart';
import 'rooms_admin_features.dart';

enum LeaveWarning { conversation, empty, lastAdmin, private, plain }

/// Which Element X leave warning applies, from fresh room state.
LeaveWarning leaveWarningFor(RoomDetails details, {required bool isDirect}) {
  if (isDirect) return LeaveWarning.conversation;
  final joined = details.membersWith(RoomMemberStatus.joined);
  if (joined.length <= 1) return LeaveWarning.empty;
  bool privileged(RoomMemberDetails member) =>
      member.creator && details.creatorsOutrank || member.powerLevel >= 100;
  final me = details.member(details.ownUserId ?? '');
  if (me != null &&
      privileged(me) &&
      !joined.any((member) => member.id != me.id && privileged(member))) {
    return LeaveWarning.lastAdmin;
  }
  if (!details.isPublic) return LeaveWarning.private;
  return LeaveWarning.plain;
}

String leaveWarningText(LeaveWarning warning, [ParallaxLocalizations? l10n]) {
  final t = l10n ?? ParallaxLocalizations.current;
  return switch (warning) {
    LeaveWarning.conversation => t.t('rooms_admin_leave_warning_conversation'),
    LeaveWarning.empty => t.t('rooms_admin_leave_warning_empty'),
    LeaveWarning.lastAdmin => t.t('rooms_admin_leave_warning_last_admin'),
    LeaveWarning.private => t.t('rooms_admin_leave_warning_private'),
    LeaveWarning.plain => t.t('rooms_admin_leave_warning_plain'),
  };
}

/// Confirms with the right warning and leaves. Returns true once left.
Future<bool> leaveRoomFlow(
  BuildContext context, {
  required ChatBackend backend,
  required AppPalette palette,
  required RoomDetails details,
  required bool isDirect,
}) async {
  final warning = leaveWarningFor(details, isDirect: isDirect);
  final choice = await showDialog<String>(
    context: context,
    builder: (dialogContext) {
      final l10n = ParallaxLocalizations.of(dialogContext);
      return AlertDialog(
        title: Text(
          isDirect
              ? l10n.t('rooms_admin_leave_conversation')
              : l10n.t('rooms_admin_leave_room'),
        ),
        content: Text(leaveWarningText(warning, l10n)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.t('common_cancel')),
          ),
          if (warning == LeaveWarning.lastAdmin &&
              roomsAdminFeaturesOf(backend) != null)
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, 'admins'),
              child: Text(l10n.t('rooms_admin_choose_admins')),
            ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFD7263D),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, 'leave'),
            child: Text(
              warning == LeaveWarning.lastAdmin
                  ? l10n.t('rooms_admin_leave_anyway')
                  : l10n.t('common_leave'),
            ),
          ),
        ],
      );
    },
  );
  if (!context.mounted || choice == null) return false;
  if (choice == 'admins') {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChangeRolesScreen(
          backend: backend,
          palette: palette,
          details: details,
          role: RoomRole.admin,
        ),
      ),
    );
    return false;
  }
  final l10n = ParallaxLocalizations.of(context);
  showAdminMessage(context, l10n.t('rooms_admin_leaving'));
  try {
    await backend.leaveRoom(details.roomId);
    return true;
  } catch (_) {
    if (context.mounted) {
      showAdminMessage(
        context,
        ParallaxLocalizations.of(context).t('rooms_admin_could_not_leave_room'),
      );
    }
    return false;
  }
}
