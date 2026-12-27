// Settings category pages. The top-level Settings screen
// (lib/settings_screen.dart) is a menu; every setting lives on one of these
// pages, on Appearance (lib/appearance_settings_screen.dart), Notifications
// (lib/features/home/notification_settings_screen.dart) or Security
// (lib/security_settings_page.dart). Feature modules add their rows through
// the per-page hooks in lib/hooks/registry.dart.
import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'appearance_preferences.dart';
import 'appearance_settings_screen.dart';
import 'chat_backend.dart';
import 'feature_settings_scope.dart';
import 'features/home/app_lock/app_lock_gate.dart';
import 'features/home/app_lock/app_lock_settings_screen.dart';
import 'features/home/blocked_users_screen.dart';
import 'features/home/home_features.dart';
import 'features/home/profile_screen.dart';
import 'features/home/sessions_screen.dart';
import 'features/home/settings_widgets.dart';
import 'features/home/sign_out.dart';
import 'hooks/registry.dart';
import 'l10n/app_localizations.dart';

/// Settings → Account: profile and password (or the provider's account page),
/// signed-in devices, linking a new device, and deleting the account.
class AccountSettingsPage extends StatefulWidget {
  const AccountSettingsPage({
    super.key,
    required this.backend,
    required this.palette,
    this.account,
  });

  final ChatBackend backend;
  final AppPalette palette;

  /// Profile, devices and deletion are hidden when null.
  final AccountFeatures? account;

  @override
  State<AccountSettingsPage> createState() => _AccountSettingsPageState();
}

class _AccountSettingsPageState extends State<AccountSettingsPage> {
  late final _owner = BackendSessionOwner(widget.backend);
  Future<AccountManagement>? _managementFuture;

  @override
  void initState() {
    super.initState();
    _managementFuture = widget.account?.accountManagement();
  }

  @override
  void dispose() {
    _owner.release();
    super.dispose();
  }

  Future<void> _push(Widget page) async {
    await Navigator.of(
      context,
    ).push<void>(MaterialPageRoute<void>(builder: (_) => page));
    if (mounted && _owner.isCurrent) {
      final management = widget.account?.accountManagement();
      // Block body: an arrow would return the Future to setState.
      setState(() {
        _managementFuture = management;
      });
    }
  }

  Widget _profileTile(AccountFeatures account) =>
      FutureBuilder<AccountManagement>(
        future: _managementFuture,
        builder: (context, snapshot) {
          final l10n = ParallaxLocalizations.of(context);
          if (snapshot.data?.url case final url?) {
            // Delegated (OIDC) accounts change their password with the
            // provider; the profile itself is on the Settings profile card.
            return ListTile(
              leading: const Icon(Icons.manage_accounts_outlined),
              title: Text(l10n.t('settings_account_manage')),
              subtitle: Text(url.host),
              trailing: const Icon(Icons.open_in_new_rounded),
              onTap: () => openExternalLink(context, url),
            );
          }
          return ListTile(
            leading: const Icon(Icons.person_outline_rounded),
            title: Text(l10n.t('settings_account_profile_password')),
            subtitle: Text(l10n.t('settings_account_profile_password_sub')),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => _push(
              ProfileScreen(
                backend: widget.backend,
                palette: widget.palette,
                features: account,
              ),
            ),
          );
        },
      );

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final l10n = ParallaxLocalizations.of(context);
    final account = widget.account;
    final error = Theme.of(context).colorScheme.error;
    return SettingsPage(
      palette: p,
      eyebrow: l10n.t('settings_account_eyebrow'),
      title: l10n.account,
      children: [
        if (account != null)
          SettingsGroup(
            palette: p,
            title: l10n.t('settings_account_profile_group'),
            children: [_profileTile(account)],
          ),
        SettingsGroup(
          palette: p,
          title: l10n.t('settings_account_devices_group'),
          children: [
            if (account != null)
              ListTile(
                leading: const Icon(Icons.devices_rounded),
                title: Text(l10n.t('settings_account_devices_group')),
                subtitle: Text(l10n.t('settings_account_devices_sub')),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _push(
                  SessionsScreen(
                    backend: widget.backend,
                    palette: p,
                    features: account,
                  ),
                ),
              ),
            ...accountDeviceSettingsRowsFor(
              context,
              SettingsHookContext(backend: widget.backend, palette: p),
            ),
          ],
        ),
        if (account != null)
          SettingsGroup(
            palette: p,
            title: l10n.t('settings_account_danger_zone'),
            footer: l10n.t('settings_account_danger_footer'),
            children: [
              ListTile(
                leading: Icon(Icons.delete_forever_outlined, color: error),
                title: Text(
                  l10n.t('settings_account_delete'),
                  style: TextStyle(color: error),
                ),
                subtitle: Text(l10n.t('settings_account_delete_sub')),
                onTap: () => _push(
                  DeactivateAccountScreen(
                    backend: widget.backend,
                    palette: p,
                    features: account,
                    appLock: AppLockScope.maybeOf(context),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

/// Settings → Chats: double-tap reaction and haptics, then the feature
/// modules' sending (undo send), chat effects, emoji and saved messages.
class ChatsSettingsPage extends StatelessWidget {
  const ChatsSettingsPage({
    super.key,
    required this.backend,
    required this.palette,
    this.preferences,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final AppearancePreferences? preferences;

  @override
  Widget build(BuildContext context) {
    final p = palette;
    final l10n = ParallaxLocalizations.of(context);
    final preferences = this.preferences;
    return SettingsPage(
      palette: p,
      eyebrow: l10n.t('settings_chats_eyebrow'),
      title: l10n.chats,
      children: [
        if (preferences != null)
          ListenableBuilder(
            listenable: preferences,
            builder: (context, _) => SettingsGroup(
              palette: p,
              title: l10n.t('settings_chats_touch_group'),
              children: PreferenceRows(
                context,
                preferences,
                palette: p,
              ).touch(),
            ),
          ),
        ...chatSettingsSectionsFor(
          context,
          SettingsHookContext(backend: backend, palette: p),
        ),
      ],
    );
  }
}

/// Settings → Media: when chats load media, and upload quality.
class MediaSettingsPage extends StatelessWidget {
  const MediaSettingsPage({
    super.key,
    required this.backend,
    required this.palette,
    this.preferences,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final AppearancePreferences? preferences;

  @override
  Widget build(BuildContext context) {
    final p = palette;
    final l10n = ParallaxLocalizations.of(context);
    final preferences = this.preferences;
    return SettingsPage(
      palette: p,
      eyebrow: l10n.t('settings_media_eyebrow'),
      title: l10n.media,
      children: [
        if (preferences != null)
          ListenableBuilder(
            listenable: preferences,
            builder: (context, _) => SettingsGroup(
              palette: p,
              title: l10n.t('settings_media_in_chats_group'),
              children: [
                PreferenceRows(
                  context,
                  preferences,
                  palette: p,
                ).mediaPreviews(),
              ],
            ),
          ),
        ...mediaSettingsSectionsFor(
          context,
          SettingsHookContext(backend: backend, palette: p),
        ),
      ],
    );
  }
}

/// Settings → Privacy: screen lock, what others see (read receipts and
/// typing), invites and blocked users, and the on-device search index.
class PrivacySettingsPage extends StatelessWidget {
  const PrivacySettingsPage({
    super.key,
    required this.backend,
    required this.palette,
    this.preferences,
    this.account,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final AppearancePreferences? preferences;

  /// Blocked users are hidden when null.
  final AccountFeatures? account;

  /// Whether the page has anything to show for this session.
  static bool hasContent(
    BuildContext context, {
    required ChatBackend backend,
    required AppPalette palette,
    AppearancePreferences? preferences,
    AccountFeatures? account,
  }) =>
      preferences != null ||
      account != null ||
      AppLockScope.maybeOf(context) != null ||
      privacySettingsSectionsFor(
        context,
        SettingsHookContext(backend: backend, palette: palette),
      ).isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final p = palette;
    final l10n = ParallaxLocalizations.of(context);
    final preferences = this.preferences;
    final account = this.account;
    final appLock = AppLockScope.maybeOf(context);
    Widget page(PreferenceRows? rows) => SettingsPage(
      palette: p,
      eyebrow: l10n.t('settings_privacy_eyebrow'),
      title: l10n.privacy,
      children: [
        if (appLock != null)
          SettingsGroup(
            palette: p,
            title: l10n.t('settings_privacy_this_device_group'),
            children: [
              ListTile(
                leading: const Icon(Icons.lock_outline_rounded),
                title: Text(l10n.t('settings_privacy_screen_lock')),
                subtitle: Text(
                  appLock.pinSet
                      ? appLock.biometricEnabled
                            ? l10n.t('settings_privacy_pin_biometric')
                            : l10n.t('settings_privacy_pin')
                      : l10n.t('common_off'),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        AppLockSettingsScreen(controller: appLock, palette: p),
                  ),
                ),
              ),
            ],
          ),
        if (rows != null)
          SettingsGroup(
            palette: p,
            title: l10n.t('settings_privacy_activity_group'),
            children: rows.activity(),
          ),
        SettingsGroup(
          palette: p,
          title: l10n.t('settings_privacy_invites_blocking_group'),
          children: [
            ?rows?.inviteAvatars(),
            if (account != null)
              ListTile(
                leading: const Icon(Icons.block_rounded),
                title: Text(l10n.t('settings_privacy_blocked_users')),
                subtitle: Text(l10n.t('settings_privacy_blocked_users_sub')),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(
                    builder: (_) => BlockedUsersScreen(
                      backend: backend,
                      palette: p,
                      features: account,
                    ),
                  ),
                ),
              ),
          ],
        ),
        ...privacySettingsSectionsFor(
          context,
          SettingsHookContext(backend: backend, palette: p),
        ),
      ],
    );
    if (preferences == null) return page(null);
    return ListenableBuilder(
      listenable: preferences,
      builder: (context, _) =>
          page(PreferenceRows(context, preferences, palette: p)),
    );
  }
}

/// Public setup guide for optional homeserver and bridge additions.
final parallaxServerSetupUrl = Uri.parse(
  'https://github.com/rusty4444/parallax-server-setup',
);

/// Settings → Advanced: the Element Call service, opening Matrix links, and
/// server-side additions needed by some advanced media features.
class AdvancedSettingsPage extends StatelessWidget {
  const AdvancedSettingsPage({
    super.key,
    required this.backend,
    required this.palette,
  });

  final ChatBackend backend;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    return SettingsPage(
      palette: palette,
      eyebrow: l10n.t('settings_advanced_eyebrow'),
      title: l10n.advanced,
      children: [
        SettingsGroup(
          palette: palette,
          title: l10n.t('settings_advanced_required_group'),
          footer: l10n.t('settings_advanced_required_footer'),
          children: [
            ListTile(
              key: const ValueKey('settings.advanced.serverSetup'),
              leading: const Icon(Icons.hub_outlined),
              title: Text(l10n.t('settings_advanced_server_setup')),
              subtitle: Text(l10n.t('settings_advanced_server_setup_sub')),
              trailing: const Icon(Icons.open_in_new_rounded),
              onTap: () => openExternalLink(context, parallaxServerSetupUrl),
            ),
          ],
        ),
        ...advancedSettingsSectionsFor(
          context,
          SettingsHookContext(backend: backend, palette: palette),
        ),
      ],
    );
  }
}
