import '../../chat_backend.dart';
import '../../l10n/app_localizations.dart';
import '../../timeline_kinds.dart' show chatThemeEventType;
import '../appearance/chat_theme.dart' show describeChatThemeChange;
import 'rich_timeline_features.dart';

/// Whether [entry] needs its previous state to be described precisely
/// (membership joins/leaves, power levels and pins).
bool stateEventNeedsPrevious(ChatEntry entry) {
  switch (entry.eventType) {
    case 'm.room.member':
      final membership = entry.content['membership'];
      return membership == 'join' || membership == 'leave';
    case 'm.room.power_levels':
    case 'm.room.pinned_events':
      return true;
    default:
      return false;
  }
}

/// Describes a state event in Element X wording. Returns null when the
/// description depends on previous state that is not known yet ([previous]
/// is null) — callers then show the SDK's fallback body ([ChatEntry.body]).
String? describeStateEvent(
  ChatEntry entry, {
  required String? ownUserId,
  PreviousState? previous,
  String? Function(String userId)? nameOf,
  ParallaxLocalizations? l10n,
}) {
  final t = l10n ?? ParallaxLocalizations.current;
  final content = entry.content;
  final senderIsYou = entry.sender == ownUserId;
  final sender = entry.senderLabel;
  String text(Object? value) => value is String ? value.trim() : '';

  switch (entry.eventType) {
    case chatThemeEventType:
      return describeChatThemeChange(
        content['change'],
        sender: senderIsYou ? null : sender,
      );
    case 'm.room.member':
      return _membership(entry, ownUserId, previous, nameOf, t);
    case 'm.room.name':
      final name = text(content['name']);
      if (name.isEmpty) {
        return senderIsYou
            ? t.t('rich_timeline_state_you_removed_room_name')
            : t.t('rich_timeline_state_removed_room_name', {'sender': sender});
      }
      return senderIsYou
          ? t.t('rich_timeline_state_you_changed_room_name', {'name': name})
          : t.t('rich_timeline_state_changed_room_name', {
              'sender': sender,
              'name': name,
            });
    case 'm.room.topic':
      final topic = text(content['topic']);
      if (topic.isEmpty) {
        return senderIsYou
            ? t.t('rich_timeline_state_you_removed_topic')
            : t.t('rich_timeline_state_removed_topic', {'sender': sender});
      }
      return senderIsYou
          ? t.t('rich_timeline_state_you_changed_topic', {'topic': topic})
          : t.t('rich_timeline_state_changed_topic', {
              'sender': sender,
              'topic': topic,
            });
    case 'm.room.avatar':
      final hasAvatar = text(content['url']).isNotEmpty;
      return switch ((senderIsYou, hasAvatar)) {
        (true, true) => t.t('rich_timeline_state_you_changed_room_avatar'),
        (true, false) => t.t('rich_timeline_state_you_removed_room_avatar'),
        (false, true) => t.t('rich_timeline_state_changed_room_avatar', {
          'sender': sender,
        }),
        (false, false) => t.t('rich_timeline_state_removed_room_avatar', {
          'sender': sender,
        }),
      };
    case 'm.room.create':
      return senderIsYou
          ? t.t('rich_timeline_state_you_created_room')
          : t.t('rich_timeline_state_created_room', {'sender': sender});
    case 'm.room.encryption':
      return t.t('rich_timeline_state_encryption_enabled');
    case 'm.room.tombstone':
      return t.t('rich_timeline_state_room_replaced');
    case 'm.room.pinned_events':
      return _pins(entry, senderIsYou, sender, previous, t);
    case 'm.room.power_levels':
      return _powerLevels(entry, senderIsYou, sender, previous, nameOf, t);
    case 'm.room.join_rules':
      return switch (content['join_rule']) {
        'public' =>
          senderIsYou
              ? t.t('rich_timeline_state_you_join_public')
              : t.t('rich_timeline_state_join_public', {'sender': sender}),
        'invite' =>
          senderIsYou
              ? t.t('rich_timeline_state_you_join_invite')
              : t.t('rich_timeline_state_join_invite', {'sender': sender}),
        'knock' =>
          senderIsYou
              ? t.t('rich_timeline_state_you_join_knock')
              : t.t('rich_timeline_state_join_knock', {'sender': sender}),
        'restricted' || 'knock_restricted' =>
          senderIsYou
              ? t.t('rich_timeline_state_you_join_restricted')
              : t.t('rich_timeline_state_join_restricted', {'sender': sender}),
        _ =>
          senderIsYou
              ? t.t('rich_timeline_state_you_join_changed')
              : t.t('rich_timeline_state_join_changed', {'sender': sender}),
      };
    case 'm.room.history_visibility':
      return switch (content['history_visibility']) {
        'world_readable' =>
          senderIsYou
              ? t.t('rich_timeline_state_you_history_world')
              : t.t('rich_timeline_state_history_world', {'sender': sender}),
        'shared' =>
          senderIsYou
              ? t.t('rich_timeline_state_you_history_shared')
              : t.t('rich_timeline_state_history_shared', {'sender': sender}),
        'invited' =>
          senderIsYou
              ? t.t('rich_timeline_state_you_history_invited')
              : t.t('rich_timeline_state_history_invited', {'sender': sender}),
        'joined' =>
          senderIsYou
              ? t.t('rich_timeline_state_you_history_joined')
              : t.t('rich_timeline_state_history_joined', {'sender': sender}),
        _ =>
          senderIsYou
              ? t.t('rich_timeline_state_you_history_changed')
              : t.t('rich_timeline_state_history_changed', {'sender': sender}),
      };
    case 'm.room.canonical_alias':
      final alias = text(content['alias']);
      if (alias.isEmpty) {
        return senderIsYou
            ? t.t('rich_timeline_state_you_removed_alias')
            : t.t('rich_timeline_state_removed_alias', {'sender': sender});
      }
      return senderIsYou
          ? t.t('rich_timeline_state_you_set_alias', {'alias': alias})
          : t.t('rich_timeline_state_set_alias', {
              'sender': sender,
              'alias': alias,
            });
    case 'm.room.guest_access':
      return content['guest_access'] == 'can_join'
          ? (senderIsYou
                ? t.t('rich_timeline_state_you_allowed_guests')
                : t.t('rich_timeline_state_allowed_guests', {'sender': sender}))
          : (senderIsYou
                ? t.t('rich_timeline_state_you_prevented_guests')
                : t.t('rich_timeline_state_prevented_guests', {
                    'sender': sender,
                  }));
    case 'm.room.server_acl':
      return senderIsYou
          ? t.t('rich_timeline_state_you_changed_server_acl')
          : t.t('rich_timeline_state_changed_server_acl', {'sender': sender});
    default:
      return null;
  }
}

String? _membership(
  ChatEntry entry,
  String? ownUserId,
  PreviousState? previous,
  String? Function(String userId)? nameOf,
  ParallaxLocalizations t,
) {
  final content = entry.content;
  final target = entry.stateKey ?? entry.sender;
  final senderIsYou = entry.sender == ownUserId;
  final memberIsYou = target == ownUserId;
  final sender = entry.senderLabel;
  final prev = previous?.content;
  String? nonEmpty(Object? value) =>
      value is String && value.trim().isNotEmpty ? value.trim() : null;
  final targetName =
      nonEmpty(content['displayname']) ??
      nonEmpty(prev?['displayname']) ??
      nameOf?.call(target) ??
      target;
  final reason = nonEmpty(content['reason']);
  final membership = content['membership'];
  final oldMembership = previous == null
      ? null
      : (nonEmpty(prev?['membership']) ?? 'leave');

  String withReason(String text) => reason == null ? text : '$text: $reason';

  switch (membership) {
    case 'invite':
      if (oldMembership == 'knock') {
        return senderIsYou
            ? t.t('rich_timeline_state_you_allowed_join', {
                'target': targetName,
              })
            : t.t('rich_timeline_state_granted_access', {
                'sender': sender,
                'target': targetName,
              });
      }
      if (senderIsYou) {
        return t.t('rich_timeline_state_you_invited', {'target': targetName});
      }
      if (memberIsYou) {
        return t.t('rich_timeline_state_invited_you', {'sender': sender});
      }
      return t.t('rich_timeline_state_invited', {
        'sender': sender,
        'target': targetName,
      });
    case 'ban':
      return senderIsYou
          ? withReason(
              t.t('rich_timeline_state_you_banned', {'target': targetName}),
            )
          : withReason(
              t.t('rich_timeline_state_banned', {
                'sender': sender,
                'target': targetName,
              }),
            );
    case 'knock':
      return memberIsYou
          ? t.t('rich_timeline_state_you_requested_join')
          : t.t('rich_timeline_state_requested_join', {'sender': sender});
  }
  if (oldMembership == null) return null; // Ambiguous until loaded.
  if (membership == 'join') {
    if (oldMembership == 'invite') {
      return memberIsYou
          ? t.t('rich_timeline_state_you_accepted_invite')
          : t.t('rich_timeline_state_accepted_invite', {'target': targetName});
    }
    if (oldMembership == 'join') {
      return _profileChange(entry, prev ?? const {}, senderIsYou, t);
    }
    return memberIsYou
        ? t.t('rich_timeline_state_you_joined')
        : t.t('rich_timeline_state_joined', {'sender': sender});
  }
  if (membership == 'leave') {
    final self = entry.sender == target;
    switch (oldMembership) {
      case 'invite':
        if (self) {
          return memberIsYou
              ? t.t('rich_timeline_state_you_rejected_invite')
              : t.t('rich_timeline_state_rejected_invite', {
                  'target': targetName,
                });
        }
        return senderIsYou
            ? t.t('rich_timeline_state_you_revoked_invite', {
                'target': targetName,
              })
            : t.t('rich_timeline_state_revoked_invite', {
                'sender': sender,
                'target': targetName,
              });
      case 'ban':
        return senderIsYou
            ? t.t('rich_timeline_state_you_unbanned', {'target': targetName})
            : t.t('rich_timeline_state_unbanned', {
                'sender': sender,
                'target': targetName,
              });
      case 'knock':
        if (self) {
          return memberIsYou
              ? t.t('rich_timeline_state_you_cancelled_knock')
              : t.t('rich_timeline_state_cancelled_knock', {'sender': sender});
        }
        if (senderIsYou) {
          return t.t('rich_timeline_state_you_rejected_knock', {
            'target': targetName,
          });
        }
        if (memberIsYou) {
          return t.t('rich_timeline_state_rejected_your_knock', {
            'sender': sender,
          });
        }
        return t.t('rich_timeline_state_rejected_knock', {
          'sender': sender,
          'target': targetName,
        });
      case 'leave':
        return senderIsYou
            ? t.t('rich_timeline_state_you_no_changes')
            : t.t('rich_timeline_state_no_changes', {'sender': sender});
      default:
        if (self) {
          return memberIsYou
              ? t.t('rich_timeline_state_you_left')
              : t.t('rich_timeline_state_left', {'sender': sender});
        }
        return senderIsYou
            ? withReason(
                t.t('rich_timeline_state_you_removed_member', {
                  'target': targetName,
                }),
              )
            : withReason(
                t.t('rich_timeline_state_removed_member', {
                  'sender': sender,
                  'target': targetName,
                }),
              );
    }
  }
  return null;
}

String _profileChange(
  ChatEntry entry,
  Map<String, Object?> prev,
  bool senderIsYou,
  ParallaxLocalizations t,
) {
  String? value(Object? v) => v is String && v.trim().isNotEmpty ? v : null;
  final oldName = value(prev['displayname']);
  final newName = value(entry.content['displayname']);
  final avatarChanged =
      value(prev['avatar_url']) != value(entry.content['avatar_url']);
  final who = oldName ?? entry.senderLabel;
  String? name;
  if (oldName != newName) {
    if (newName != null && oldName != null) {
      name = senderIsYou
          ? t.t('rich_timeline_state_you_changed_display_name', {
              'oldName': oldName,
              'newName': newName,
            })
          : t.t('rich_timeline_state_changed_display_name', {
              'sender': who,
              'oldName': oldName,
              'newName': newName,
            });
    } else if (newName != null) {
      name = senderIsYou
          ? t.t('rich_timeline_state_you_set_display_name', {
              'newName': newName,
            })
          : t.t('rich_timeline_state_set_display_name', {
              'sender': entry.sender,
              'newName': newName,
            });
    } else {
      name = senderIsYou
          ? t.t('rich_timeline_state_you_removed_display_name', {
              'oldName': oldName,
            })
          : t.t('rich_timeline_state_removed_display_name', {
              'sender': entry.sender,
              'oldName': oldName,
            });
    }
  }
  if (name != null) {
    return avatarChanged
        ? t.t('rich_timeline_state_avatar_changed_too', {'change': name})
        : name;
  }
  if (avatarChanged) {
    return senderIsYou
        ? t.t('rich_timeline_state_you_changed_avatar')
        : t.t('rich_timeline_state_changed_avatar', {'sender': who});
  }
  return senderIsYou
      ? t.t('rich_timeline_state_you_no_changes')
      : t.t('rich_timeline_state_no_changes', {'sender': who});
}

String? _pins(
  ChatEntry entry,
  bool senderIsYou,
  String sender,
  PreviousState? previous,
  ParallaxLocalizations t,
) {
  Set<String> ids(Object? value) =>
      value is List ? value.whereType<String>().toSet() : <String>{};
  final changed = senderIsYou
      ? t.t('rich_timeline_state_you_changed_pins')
      : t.t('rich_timeline_state_changed_pins', {'sender': sender});
  if (previous == null) return null;
  final now = ids(entry.content['pinned']);
  final before = ids(previous.content?['pinned']);
  final added = now.difference(before);
  final removed = before.difference(now);
  if (added.length == 1 && removed.isEmpty) {
    return senderIsYou
        ? t.t('rich_timeline_state_you_pinned')
        : t.t('rich_timeline_state_pinned', {'sender': sender});
  }
  if (removed.length == 1 && added.isEmpty) {
    return senderIsYou
        ? t.t('rich_timeline_state_you_unpinned')
        : t.t('rich_timeline_state_unpinned', {'sender': sender});
  }
  return changed;
}

String? _powerLevels(
  ChatEntry entry,
  bool senderIsYou,
  String sender,
  PreviousState? previous,
  String? Function(String userId)? nameOf,
  ParallaxLocalizations t,
) {
  final generic = senderIsYou
      ? t.t('rich_timeline_state_you_changed_permissions')
      : t.t('rich_timeline_state_changed_permissions', {'sender': sender});
  if (previous == null) return null;
  Map<String, int> users(Map<String, Object?>? content) {
    final value = content?['users'];
    if (value is! Map) return const {};
    return {
      for (final e in value.entries)
        if (e.key is String && e.value is int) e.key as String: e.value as int,
    };
  }

  int defaultLevel(Map<String, Object?>? content) {
    final value = content?['users_default'];
    return value is int ? value : 0;
  }

  final before = users(previous.content);
  final after = users(entry.content);
  final beforeDefault = defaultLevel(previous.content);
  final afterDefault = defaultLevel(entry.content);
  final changes = <String>[];
  for (final userId in {...before.keys, ...after.keys}.toList()..sort()) {
    final old = before[userId] ?? beforeDefault;
    final now = after[userId] ?? afterDefault;
    if (old == now) continue;
    final name = nameOf?.call(userId) ?? userId;
    final isMember = now < 50;
    final role = t.t(
      now >= 100
          ? 'rich_timeline_role_admin'
          : now >= 50
          ? 'rich_timeline_role_moderator'
          : 'rich_timeline_role_member',
    );
    if (now > old) {
      changes.add(
        isMember
            ? t.t('rich_timeline_state_power_level_changed', {
                'name': name,
                'level': now,
              })
            : t.t('rich_timeline_state_promoted', {'name': name, 'role': role}),
      );
    } else {
      changes.add(
        t.t('rich_timeline_state_demoted', {'name': name, 'role': role}),
      );
    }
  }
  if (changes.isEmpty || changes.length > 3) return generic;
  return changes.join(', ');
}
