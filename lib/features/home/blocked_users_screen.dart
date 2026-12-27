import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import 'home_features.dart';
import 'settings_widgets.dart';

/// Ignored users with unblock (Element X BlockedUsersView).
class BlockedUsersScreen extends StatefulWidget {
  const BlockedUsersScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.features,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final AccountFeatures features;

  @override
  State<BlockedUsersScreen> createState() => _BlockedUsersScreenState();
}

class _BlockedUsersScreenState extends State<BlockedUsersScreen> {
  late final _owner = BackendSessionOwner(widget.backend);
  String? _unblocking;
  final _removed = <String>{};

  @override
  void dispose() {
    _owner.release();
    super.dispose();
  }

  Future<void> _unblock(String userId) async {
    if (_unblocking != null || !_owner.isCurrent) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final dialogL10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(dialogL10n.t('home_blocked_unblock_title')),
          content: Text(
            dialogL10n.t('home_blocked_unblock_body', {'userId': userId}),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(dialogL10n.t('common_cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(dialogL10n.t('home_blocked_unblock')),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted || !_owner.isCurrent) return;
    setState(() => _unblocking = userId);
    try {
      await widget.features.unblockUser(userId);
      if (mounted && _owner.isCurrent) setState(() => _removed.add(userId));
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('home_blocked_unblock_error'),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _unblocking = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return AnimatedBuilder(
      animation: widget.backend,
      builder: (context, _) {
        final l10n = ParallaxLocalizations.of(context);
        final users = widget.features.blockedUsers
            .where((user) => !_removed.contains(user))
            .toList();
        return SettingsPage(
          palette: p,
          eyebrow: l10n.t('privacy'),
          title: l10n.t('home_blocked_title'),
          children: [
            SettingsGroup(
              palette: p,
              footer: l10n.t('home_blocked_footer'),
              children: [
                if (users.isEmpty)
                  ListTile(
                    leading: const Icon(Icons.block_rounded),
                    title: Text(l10n.t('home_blocked_empty')),
                  )
                else
                  for (final user in users)
                    ListTile(
                      leading: const Icon(Icons.person_off_outlined),
                      title: Text(user),
                      trailing: TextButton(
                        onPressed: _unblocking != null
                            ? null
                            : () => _unblock(user),
                        child: Text(
                          _unblocking == user
                              ? l10n.t('home_blocked_unblocking')
                              : l10n.t('home_blocked_unblock'),
                        ),
                      ),
                    ),
              ],
            ),
          ],
        );
      },
    );
  }
}
