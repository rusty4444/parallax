import 'dart:async';

import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import '../../push_notifications.dart';
import '../../push_settings_screen.dart';
import 'home_features.dart';
import 'settings_widgets.dart';

/// Settings → Notifications. "This device" links to delivery (the push
/// settings screen) and holds [deviceRows] (notification content). Below it
/// are the account's global rules (Element X NotificationSettingsView):
/// default mode for direct and group chats, @room mentions, invitations and
/// calls. Without [features] only the device settings are shown.
class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({
    super.key,
    required this.backend,
    required this.palette,
    this.features,
    this.deviceRows = const [],
  });

  final ChatBackend backend;
  final AppPalette palette;
  final AccountFeatures? features;

  /// Extra rows in the "This device" group, such as notification content.
  final List<Widget> deviceRows;

  /// Delivery summary for this device, also shown on the Settings menu.
  static String deliverySummary(PushNotifications push) {
    final l10n = ParallaxLocalizations.current;
    return push.configuration.isInApp
        ? (push.enabled
              ? l10n.t('home_notif_delivery_in_app_on')
              : l10n.t('common_off'))
        : l10n.t(
            push.enabled
                ? 'home_notif_delivery_provider_on'
                : 'home_notif_delivery_provider_off',
            {'provider': push.provider.label},
          );
  }

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  late final _owner = BackendSessionOwner(widget.backend);
  NotificationDefaults? _state;
  bool _loading = true;
  bool _saving = false;
  String? _error;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    if (widget.features == null) {
      _loading = false;
    } else {
      unawaited(_load());
    }
  }

  @override
  void dispose() {
    _generation++;
    _owner.release();
    super.dispose();
  }

  bool _current(int generation) =>
      mounted && _owner.isCurrent && generation == _generation;

  Future<void> _load() async {
    final features = widget.features;
    if (features == null) return;
    final generation = ++_generation;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final state = await features.notificationDefaults();
      if (_current(generation)) _state = state;
    } catch (_) {
      if (mounted && _current(generation)) {
        _error = ParallaxLocalizations.of(context).t('home_notif_load_error');
      }
    } finally {
      if (_current(generation)) setState(() => _loading = false);
    }
  }

  Future<void> _write(Future<void> Function() change) async {
    if (_saving || !_owner.isCurrent) return;
    setState(() => _saving = true);
    try {
      await change();
      if (!mounted || !_owner.isCurrent) return;
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('home_notif_update_error'),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
    // Re-read: the server is authoritative.
    if (mounted && _owner.isCurrent) await _load();
  }

  Future<void> _chooseMode({required bool direct}) async {
    final state = _state;
    if (state == null) return;
    final current = direct ? state.directChats : state.groupChats;
    final choice = await showModalBottomSheet<NotificationDefaultMode>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        final sheetL10n = ParallaxLocalizations.of(sheetContext);
        return SafeArea(
          child: RadioGroup<NotificationDefaultMode>(
            groupValue: current,
            onChanged: (value) => Navigator.pop(sheetContext, value),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: Text(
                    direct
                        ? sheetL10n.t('home_notif_direct_sheet_title')
                        : sheetL10n.t('home_notif_group_sheet_title'),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                RadioListTile(
                  value: NotificationDefaultMode.allMessages,
                  title: Text(sheetL10n.t('home_notif_all_messages')),
                ),
                RadioListTile(
                  value: NotificationDefaultMode.mentionsAndKeywords,
                  title: Text(sheetL10n.t('home_notif_mentions_only')),
                  subtitle: Text(
                    sheetL10n.t('home_notif_mentions_encrypted_hint'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    final features = widget.features;
    if (choice == null || choice == current || !mounted || features == null) {
      return;
    }
    await _write(
      () => features.setDefaultNotificationMode(
        directChats: direct,
        allMessages: choice == NotificationDefaultMode.allMessages,
      ),
    );
  }

  String _label(ParallaxLocalizations l10n, NotificationDefaultMode mode) =>
      switch (mode) {
        NotificationDefaultMode.allMessages => l10n.t(
          'home_notif_all_messages',
        ),
        NotificationDefaultMode.mentionsAndKeywords => l10n.t(
          'home_notif_mentions_and_keywords',
        ),
      };

  Widget _deliveryRow(ParallaxLocalizations l10n, PushNotifications? push) {
    Widget tile(String subtitle) => ListTile(
      key: const ValueKey('notifications.device'),
      leading: const Icon(Icons.notifications_active_outlined),
      title: Text(l10n.t('home_notif_enable_device')),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: push == null
          ? null
          : () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => PushSettingsScreen(notifications: push),
              ),
            ),
    );
    if (push == null) return tile(l10n.t('home_notif_push_unavailable'));
    return ListenableBuilder(
      listenable: push,
      builder: (context, _) =>
          tile(NotificationSettingsScreen.deliverySummary(push)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    final push = FeatureSettingsScope.maybeOf(context)?.notifications;
    final features = widget.features;
    final state = _state;
    return SettingsPage(
      palette: p,
      eyebrow: l10n.t('home_notif_eyebrow'),
      title: l10n.t('notifications'),
      children: [
        SettingsGroup(
          palette: p,
          title: l10n.t('home_this_device'),
          children: [_deliveryRow(l10n, push), ...widget.deviceRows],
        ),
        if (features == null)
          const SizedBox.shrink()
        else if (_loading && state == null)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (state == null)
          SettingsGroup(
            palette: p,
            children: [
              ListTile(
                title: Text(_error ?? l10n.t('home_unavailable')),
                trailing: TextButton(
                  onPressed: _load,
                  child: Text(l10n.t('common_retry')),
                ),
              ),
            ],
          )
        else ...[
          if (state.mismatch)
            SettingsGroup(
              palette: p,
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: Text(l10n.t('home_notif_mismatch_title')),
                  subtitle: Text(l10n.t('home_notif_mismatch_body')),
                ),
              ],
            ),
          SettingsGroup(
            palette: p,
            title: l10n.t('home_notif_notify_me_for'),
            footer: l10n.t('home_notif_account_rules_footer'),
            children: [
              ListTile(
                leading: const Icon(Icons.person_outline_rounded),
                title: Text(l10n.t('home_notif_direct_chats')),
                subtitle: Text(_label(l10n, state.directChats)),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: _saving ? null : () => _chooseMode(direct: true),
              ),
              ListTile(
                leading: const Icon(Icons.groups_outlined),
                title: Text(l10n.t('home_notif_group_chats')),
                subtitle: Text(_label(l10n, state.groupChats)),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: _saving ? null : () => _chooseMode(direct: false),
              ),
            ],
          ),
          SettingsGroup(
            palette: p,
            title: l10n.t('home_notif_mentions_section'),
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.campaign_outlined),
                title: Text(l10n.t('home_notif_room_mentions')),
                value: state.roomMentions,
                onChanged: _saving
                    ? null
                    : (value) => _write(
                        () => features.setNotificationToggle(
                          NotificationToggle.roomMentions,
                          value,
                        ),
                      ),
              ),
            ],
          ),
          SettingsGroup(
            palette: p,
            title: l10n.t('home_notif_additional_settings'),
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.mail_outline_rounded),
                title: Text(l10n.t('home_notif_invitations')),
                value: state.invitations,
                onChanged: _saving
                    ? null
                    : (value) => _write(
                        () => features.setNotificationToggle(
                          NotificationToggle.invitations,
                          value,
                        ),
                      ),
              ),
              SwitchListTile(
                secondary: const Icon(Icons.call_outlined),
                title: Text(l10n.t('home_notif_calls')),
                value: state.calls,
                onChanged: _saving
                    ? null
                    : (value) => _write(
                        () => features.setNotificationToggle(
                          NotificationToggle.calls,
                          value,
                        ),
                      ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
