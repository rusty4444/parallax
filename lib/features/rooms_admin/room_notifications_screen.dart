import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import 'admin_ui.dart';
import 'rooms_admin_features.dart';
import 'rooms_admin_models.dart';

/// Element X per-room notification settings, stored as the account's push
/// rules (a `room` rule, or an `override` rule to mute).
class RoomNotificationsScreen extends StatefulWidget {
  const RoomNotificationsScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.roomId,
  });
  final ChatBackend backend;
  final AppPalette palette;
  final String roomId;

  @override
  State<RoomNotificationsScreen> createState() =>
      _RoomNotificationsScreenState();
}

class _RoomNotificationsScreenState extends State<RoomNotificationsScreen> {
  late final _owner = BackendSessionOwner(widget.backend);
  RoomNotificationSettings? _settings;
  bool _loading = false;
  bool _busy = false;
  String? _error;
  int _generation = 0;

  RoomsAdminFeatures? get _admin => roomsAdminFeaturesOf(widget.backend);

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _generation++;
    _owner.release();
    super.dispose();
  }

  Future<void> _load() async {
    final admin = _admin;
    final generation = ++_generation;
    if (admin == null) {
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final settings = await admin.notificationSettings(widget.roomId);
      if (mounted && _owner.isCurrent && generation == _generation) {
        setState(() => _settings = settings);
      }
    } catch (_) {
      if (mounted && _owner.isCurrent && generation == _generation) {
        setState(() {
          _settings = null;
          _error = ParallaxLocalizations.of(
            context,
          ).t('rooms_admin_notif_load_error');
        });
      }
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _set(RoomNotificationMode? mode) async {
    final admin = _admin;
    if (admin == null || _busy) return;
    setState(() => _busy = true);
    try {
      await admin.setNotificationMode(widget.roomId, mode);
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        final l10n = ParallaxLocalizations.of(context);
        showAdminMessage(
          context,
          mode == null
              ? l10n.t('rooms_admin_notif_restore_default_error')
              : l10n.t('rooms_admin_notif_set_mode_error'),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    if (mounted && _owner.isCurrent) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    final settings = _settings;
    final idle = !_busy && !_loading;
    return AdminPage(
      palette: p,
      title: l10n.t('notifications'),
      busy: _loading || _busy,
      body: settings == null
          ? (_loading
                ? const SizedBox.shrink()
                : AdminPlaceholder(
                    palette: p,
                    icon: Icons.notifications_off_outlined,
                    title: l10n.t('rooms_admin_notif_unavailable_title'),
                    message: _admin == null
                        ? l10n.t('rooms_admin_notif_unavailable_desc')
                        : _error,
                    onRetry: _admin == null ? null : _load,
                  ))
          : ListView(
              padding: const EdgeInsets.only(bottom: 28),
              children: [
                AdminSection(
                  palette: p,
                  footer: l10n.t('rooms_admin_notif_custom_footer'),
                  children: [
                    SwitchListTile(
                      title: Text(
                        l10n.t('rooms_admin_notif_allow_custom'),
                        style: TextStyle(
                          color: p.foreground,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      value: !settings.isDefault,
                      onChanged: idle
                          ? (custom) =>
                                _set(custom ? settings.defaultMode : null)
                          : null,
                    ),
                  ],
                ),
                if (settings.isDefault)
                  AdminSection(
                    palette: p,
                    title: l10n.t('rooms_admin_notif_default_setting'),
                    footer: l10n.t('rooms_admin_notif_default_footer'),
                    children: [
                      AdminTile(
                        palette: p,
                        icon: Icons.notifications_none_rounded,
                        title: settings.defaultMode.labelFor(l10n),
                      ),
                    ],
                  )
                else
                  AdminSection(
                    palette: p,
                    title: l10n.t('rooms_admin_notif_notify_me_for'),
                    children: [
                      RadioGroup<RoomNotificationMode>(
                        groupValue: settings.customMode,
                        onChanged: (mode) {
                          if (idle && mode != null) _set(mode);
                        },
                        child: Column(
                          children: [
                            for (final mode in RoomNotificationMode.values)
                              RadioListTile<RoomNotificationMode>(
                                value: mode,
                                enabled: idle,
                                title: Text(
                                  mode.labelFor(l10n),
                                  style: TextStyle(color: p.foreground),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                if (!settings.isDefault)
                  AdminSection(
                    palette: p,
                    children: [
                      AdminTile(
                        palette: p,
                        icon: Icons.restart_alt_rounded,
                        title: l10n.t('rooms_admin_notif_remove_custom'),
                        destructive: true,
                        onTap: idle ? () => _set(null) : null,
                      ),
                    ],
                  ),
              ],
            ),
    );
  }
}
