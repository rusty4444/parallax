// Hook implementations for the multiple-accounts module.
import 'package:flutter/material.dart';

import '../../hooks/hook_types.dart';
import '../../l10n/app_localizations.dart';
import 'account_store.dart';
import 'account_switcher.dart';

/// Settings → Account → "Switch or add account".
List<Widget> accountsSettingsRows(
  BuildContext context,
  SettingsHookContext ctx,
) {
  return [
    ListenableBuilder(
      listenable: AccountStore.instance,
      builder: (context, _) {
        final l10n = ParallaxLocalizations.of(context);
        final count = AccountStore.instance.slots
            .where((s) => !s.pending)
            .length;
        return ListTile(
          key: const ValueKey('accounts-switch-row'),
          leading: const Icon(Icons.switch_account_outlined),
          title: Text(l10n.t('accounts_switch_or_add')),
          subtitle: Text(
            count <= 1
                ? l10n.t('accounts_sign_in_another')
                : l10n.t('accounts_count_on_device', {'count': count}),
          ),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => showAccountSwitcher(context, ctx.palette),
        );
      },
    ),
  ];
}
