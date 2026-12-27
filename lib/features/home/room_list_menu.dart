import 'package:flutter/material.dart';

import '../../chat_backend.dart';
import '../../l10n/app_localizations.dart';
import '../chat_lock/chat_lock_gate.dart';
import 'room_list_filters.dart';

/// Choices in the room list long-press menu (Element X RoomListContextMenu).
enum RoomMenuAction {
  markRead,
  markUnread,
  favourite,
  lowPriority,
  mute,
  unmute,

  /// Keeps Note to self first in the chat list, or lets it sort with the
  /// other chats.
  pin,
  unpin,

  /// Opens the saved module's "Add to folder…" sheet.
  addToFolder,

  /// Opens the chat picture sheet (a picture only this phone shows).
  chatPicture,
  lockChat,
  unlockChat,
  copyLink,
  leave,
}

/// What the menu can offer for the current backend.
class RoomMenuCapabilities {
  const RoomMenuCapabilities({
    this.favourites = false,
    this.tags = false,
    this.notifications = false,
    this.folders = false,
  });
  final bool favourites;

  /// Low priority tagging.
  final bool tags;

  /// Per-room mute via push rules.
  final bool notifications;

  /// Chat folders (saved module).
  final bool folders;
}

Future<RoomMenuAction?> showRoomListMenu(
  BuildContext context, {
  required ChatRoom room,
  required bool favourite,
  required RoomMenuCapabilities capabilities,

  /// Offers Pin/Unpin for a chat that can be pinned to the top (Note to
  /// self); null hides it.
  bool? pinned,
}) {
  final unread = isRoomUnread(room, const RoomListContext());
  return showModalBottomSheet<RoomMenuAction>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      final l10n = ParallaxLocalizations.of(sheetContext);
      final chatLock = ChatLockScope.maybeOf(sheetContext);
      final chatLocked = chatLock?.isLocked(room.id) ?? false;
      Widget item(
        RoomMenuAction action,
        IconData icon,
        String label, {
        bool destructive = false,
      }) {
        final colour = destructive
            ? Theme.of(sheetContext).colorScheme.error
            : null;
        return ListTile(
          leading: Icon(icon, color: colour),
          title: Text(label, style: TextStyle(color: colour)),
          onTap: () => Navigator.pop(sheetContext, action),
        );
      }

      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  room.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(l10n.t('home_room_menu_subtitle')),
              ),
              if (unread)
                item(
                  RoomMenuAction.markRead,
                  Icons.mark_email_read_outlined,
                  l10n.t('home_room_menu_mark_read'),
                )
              else
                item(
                  RoomMenuAction.markUnread,
                  Icons.mark_email_unread_outlined,
                  l10n.t('home_room_menu_mark_unread'),
                ),
              if (pinned != null)
                pinned
                    ? item(
                        RoomMenuAction.unpin,
                        Icons.push_pin_outlined,
                        l10n.t('home_room_menu_unpin'),
                      )
                    : item(
                        RoomMenuAction.pin,
                        Icons.push_pin_rounded,
                        l10n.t('home_room_menu_pin'),
                      ),
              if (capabilities.favourites)
                item(
                  RoomMenuAction.favourite,
                  favourite ? Icons.star_rounded : Icons.star_border_rounded,
                  favourite
                      ? l10n.t('home_room_menu_remove_favourite')
                      : l10n.t('home_room_menu_add_favourite'),
                ),
              if (capabilities.tags)
                item(
                  RoomMenuAction.lowPriority,
                  room.lowPriority
                      ? Icons.keyboard_double_arrow_up_rounded
                      : Icons.keyboard_double_arrow_down_rounded,
                  room.lowPriority
                      ? l10n.t('home_room_menu_remove_low_priority')
                      : l10n.t('home_room_menu_mark_low_priority'),
                ),
              if (capabilities.notifications)
                room.muted
                    ? item(
                        RoomMenuAction.unmute,
                        Icons.notifications_active_outlined,
                        l10n.t('home_room_menu_unmute'),
                      )
                    : item(
                        RoomMenuAction.mute,
                        Icons.notifications_off_outlined,
                        l10n.t('home_room_menu_mute'),
                      ),
              if (capabilities.folders)
                item(
                  RoomMenuAction.addToFolder,
                  Icons.create_new_folder_outlined,
                  l10n.t('home_room_menu_add_to_folder'),
                ),
              item(
                RoomMenuAction.chatPicture,
                Icons.add_photo_alternate_outlined,
                l10n.t('home_room_menu_chat_picture'),
              ),
              if (chatLock != null && !room.invited)
                item(
                  chatLocked
                      ? RoomMenuAction.unlockChat
                      : RoomMenuAction.lockChat,
                  chatLocked ? Icons.lock_open_rounded : Icons.lock_rounded,
                  chatLocked
                      ? l10n.t('home_room_menu_unlock_chat')
                      : l10n.t('home_room_menu_lock_chat'),
                ),
              item(
                RoomMenuAction.copyLink,
                Icons.link_rounded,
                l10n.t('home_room_menu_copy_link'),
              ),
              item(
                RoomMenuAction.leave,
                Icons.exit_to_app_rounded,
                room.isDirect
                    ? l10n.t('home_room_menu_leave_conversation')
                    : l10n.t('home_room_menu_leave_room'),
                destructive: true,
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// Element X leave-room confirmation wording.
Future<bool> confirmLeaveRoom(BuildContext context, ChatRoom room) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      final l10n = ParallaxLocalizations.of(dialogContext);
      return AlertDialog(
        title: Text(
          l10n.t('home_leave_room_confirm_title', {'name': room.name}),
        ),
        content: Text(
          room.isDirect
              ? l10n.t('home_leave_dm_confirm_body')
              : l10n.t('home_leave_room_confirm_body'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.t('common_cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.t('common_leave')),
          ),
        ],
      );
    },
  );
  return confirmed == true;
}
