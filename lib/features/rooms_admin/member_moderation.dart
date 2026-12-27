import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../l10n/app_localizations.dart';
import '../../room_details.dart';
import 'admin_ui.dart';
import 'rooms_admin_features.dart';

enum MemberChoice { profile, kick, ban, unban }

/// Element X "manage member" sheet. Only actions the fresh state permits are
/// offered; the backend re-checks before writing.
Future<MemberChoice?> showMemberSheet(
  BuildContext context, {
  required ChatBackend backend,
  required AppPalette palette,
  required RoomDetails details,
  required RoomMemberDetails member,
}) {
  final self = member.id == backend.userId;
  return showModalBottomSheet<MemberChoice>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      final l10n = ParallaxLocalizations.of(sheetContext);
      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PersonAvatar(
                backend: backend,
                palette: palette,
                name: member.name,
                url: member.avatarUrl,
                size: 64,
              ),
              const SizedBox(height: 10),
              Text(
                member.name,
                style: TextStyle(
                  color: palette.foreground,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(member.id, style: TextStyle(color: palette.muted)),
              const SizedBox(height: 10),
              ListTile(
                leading: const Icon(Icons.account_circle_outlined),
                title: Text(l10n.t('rooms_admin_view_profile')),
                onTap: () => Navigator.pop(sheetContext, MemberChoice.profile),
              ),
              if (!self && details.can(RoomAction.kick, member))
                ListTile(
                  leading: const Icon(Icons.person_remove_outlined),
                  title: Text(l10n.t('rooms_admin_remove_user')),
                  onTap: () => Navigator.pop(sheetContext, MemberChoice.kick),
                ),
              if (!self && details.can(RoomAction.ban, member))
                ListTile(
                  leading: const Icon(
                    Icons.block_rounded,
                    color: Color(0xFFFF6B5E),
                  ),
                  title: Text(
                    l10n.t('rooms_admin_ban_user'),
                    style: const TextStyle(color: Color(0xFFFF6B5E)),
                  ),
                  onTap: () => Navigator.pop(sheetContext, MemberChoice.ban),
                ),
              if (!self && details.can(RoomAction.unban, member))
                ListTile(
                  leading: const Icon(Icons.undo_rounded),
                  title: Text(l10n.t('rooms_admin_unban_user')),
                  onTap: () => Navigator.pop(sheetContext, MemberChoice.unban),
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      );
    },
  );
}

/// Confirms (with an optional reason) and performs a moderation choice.
/// Returns true when the server accepted it.
Future<bool> moderateFromChoice(
  BuildContext context, {
  required ChatBackend backend,
  required String roomId,
  required RoomMemberDetails member,
  required MemberChoice choice,
  ValueChanged<bool>? onBusy,
}) async {
  final l10n = ParallaxLocalizations.of(context);
  final (action, title, message, confirm, progress, failure) = switch (choice) {
    MemberChoice.kick => (
      RoomAction.kick,
      l10n.t('rooms_admin_confirm_remove_member_title'),
      l10n.t('rooms_admin_confirm_remove_member_message'),
      l10n.t('common_remove'),
      l10n.t('rooms_admin_removing_member', {'name': member.name}),
      l10n.t('rooms_admin_could_not_remove_member', {'name': member.name}),
    ),
    MemberChoice.ban => (
      RoomAction.ban,
      l10n.t('rooms_admin_confirm_ban_member_title'),
      l10n.t('rooms_admin_confirm_ban_member_message'),
      l10n.t('rooms_admin_ban'),
      l10n.t('rooms_admin_banning_member', {'name': member.name}),
      l10n.t('rooms_admin_could_not_ban_member', {'name': member.name}),
    ),
    MemberChoice.unban => (
      RoomAction.unban,
      l10n.t('rooms_admin_confirm_unban_member_title'),
      l10n.t('rooms_admin_confirm_unban_member_message'),
      l10n.t('rooms_admin_unban'),
      l10n.t('rooms_admin_unbanning_member', {'name': member.name}),
      l10n.t('rooms_admin_could_not_unban_member', {'name': member.name}),
    ),
    MemberChoice.profile => throw ArgumentError('Not a moderation choice'),
  };
  final reason = await askReason(
    context,
    title: title,
    message: message,
    confirm: confirm,
    destructive: choice != MemberChoice.unban,
  );
  if (reason == null || !context.mounted) return false;
  showAdminMessage(context, progress);
  onBusy?.call(true);
  try {
    final admin = roomsAdminFeaturesOf(backend);
    if (admin != null) {
      await admin.moderateMember(roomId, member.id, action, reason: reason);
    } else {
      await backend.moderateRoomMember(roomId, member.id, action);
    }
    if (context.mounted) {
      ScaffoldMessenger.maybeOf(context)?.hideCurrentSnackBar();
    }
    return true;
  } catch (_) {
    if (context.mounted) {
      showAdminMessage(context, failure);
    }
    return false;
  } finally {
    onBusy?.call(false);
  }
}
