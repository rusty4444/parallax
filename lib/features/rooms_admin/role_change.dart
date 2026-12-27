import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../room_details.dart';
import 'admin_ui.dart';

/// Lets the user pick Admin / Moderator / Member for [member]. Returns the
/// new power level, or null when cancelled. Irreversible changes (promoting
/// to your own level, demoting yourself) need a second confirmation, with
/// Element X wording.
Future<int?> chooseRole(
  BuildContext context, {
  required RoomDetails details,
  required RoomMemberDetails member,
}) async {
  final options = [
    for (final role in const [
      RoomRole.admin,
      RoomRole.moderator,
      RoomRole.member,
    ])
      if (role.powerLevel == member.powerLevel ||
          details.canSetPowerLevel(member, role.powerLevel))
        role,
  ];
  if (options.isEmpty) return null;
  final chosen = await showDialog<RoomRole>(
    context: context,
    builder: (_) =>
        _RoleDialog(name: member.name, options: options, current: member.role),
  );
  if (chosen == null || chosen.powerLevel == member.powerLevel) return null;
  if (!context.mounted) return null;
  final l10n = ParallaxLocalizations.of(context);
  final self = member.id == details.ownUserId;
  if (self && chosen.powerLevel < member.powerLevel) {
    final confirmed = await confirmAction(
      context,
      title: l10n.t('rooms_admin_demote_yourself_title'),
      message: l10n.t('rooms_admin_demote_yourself_message'),
      confirm: l10n.t('rooms_admin_demote'),
      destructive: true,
    );
    return confirmed ? chosen.powerLevel : null;
  }
  if (!self && chosen.powerLevel >= details.ownPowerLevel) {
    final confirmed = await confirmAction(
      context,
      title: l10n.t('rooms_admin_add_admin_title'),
      message: l10n.t('rooms_admin_add_admin_message'),
      confirm: l10n.t('rooms_admin_add_admin'),
    );
    return confirmed ? chosen.powerLevel : null;
  }
  return chosen.powerLevel;
}

class _RoleDialog extends StatefulWidget {
  const _RoleDialog({
    required this.name,
    required this.options,
    required this.current,
  });
  final String name;
  final List<RoomRole> options;
  final RoomRole current;

  @override
  State<_RoleDialog> createState() => _RoleDialogState();
}

class _RoleDialogState extends State<_RoleDialog> {
  late RoomRole _role = widget.current;

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.t('rooms_admin_role_for_user', {'name': widget.name})),
      content: RadioGroup<RoomRole>(
        groupValue: _role,
        onChanged: (role) => setState(() => _role = role ?? _role),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final role in widget.options)
              RadioListTile<RoomRole>(
                value: role,
                contentPadding: EdgeInsets.zero,
                title: Text(role.label),
                subtitle: Text(switch (role) {
                  RoomRole.admin => l10n.t('rooms_admin_role_admin_desc'),
                  RoomRole.moderator => l10n.t(
                    'rooms_admin_role_moderator_desc',
                  ),
                  _ => l10n.t('rooms_admin_role_member_desc'),
                }),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.t('common_cancel')),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _role),
          child: Text(l10n.t('common_save')),
        ),
      ],
    );
  }
}
