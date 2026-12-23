// Hook integration for the Server management section on SettingsScreen.
import 'package:flutter/material.dart';

import '../../chat_backend.dart';
import '../../hooks/hook_types.dart';
import 'server_admin_api.dart';
import 'server_admin_home_screen.dart';

/// Checks whether the current account is a Synapse server administrator.
/// Returns false for non-admins, non-Synapse servers, and backends without
/// Matrix SDK access.
Future<bool> serverAdminIsAdmin(
  ChatBackend backend, {
  bool forceRefresh = true,
}) async {
  final api = serverAdminFeaturesOf(backend);
  if (api == null) return false;
  return api.isServerAdmin(forceRefresh: forceRefresh);
}

/// Builds the "Server management" settings category tile, shown only when
/// [serverAdminIsAdmin] resolves to true.
Widget serverAdminSettingsCategoryTile(
  BuildContext context,
  SettingsHookContext ctx, {
  Future<void> Function(bool enabled)? setSecureWindow,
  VoidCallback? onReturned,
}) => ListTile(
  key: const ValueKey('settings.serverAdmin'),
  leading: const Icon(Icons.dns_outlined),
  title: const Text('Server management'),
  subtitle: const Text('Users, rooms, media and federation'),
  trailing: const Icon(Icons.chevron_right_rounded),
  onTap: () async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => ServerAdminHomeScreen(
          backend: ctx.backend,
          palette: ctx.palette,
          setSecureWindow: setSecureWindow,
        ),
      ),
    );
    onReturned?.call();
  },
);
