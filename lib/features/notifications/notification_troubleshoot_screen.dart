import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../l10n/app_localizations.dart';
import '../../room_events.dart';
import '../platform/background_connection.dart';

enum _Status { ok, warn, fail, info, pending }

class _Check {
  _Check(this.titleKey);
  final String titleKey;
  _Status status = _Status.pending;
  String? detailKey;
  Map<String, Object?>? detailParams;
  String? fixLabelKey;
  Future<void> Function()? onFix;
}

/// Settings → Notifications → Troubleshoot notifications.
class NotificationTroubleshootScreen extends StatefulWidget {
  const NotificationTroubleshootScreen({
    super.key,
    required this.backend,
    required this.palette,
  });

  final ChatBackend backend;
  final AppPalette palette;

  @override
  State<NotificationTroubleshootScreen> createState() =>
      _NotificationTroubleshootScreenState();
}

class _NotificationTroubleshootScreenState
    extends State<NotificationTroubleshootScreen> {
  final _connection = const MethodChannelBackgroundConnection();
  late final List<_Check> _checks = [
    _Check('notifs_check_permission_title'),
    _Check('notifs_check_connection_title'),
    _Check('notifs_check_battery_title'),
    _Check('notifs_check_pushers_title'),
  ];
  bool _testing = false;

  @override
  void initState() {
    super.initState();
    unawaited(_runAll());
  }

  Future<void> _runAll() async {
    await _checkPermission();
    await _checkConnection();
    await _checkBattery();
    await _checkPushers();
  }

  void _update(
    int i,
    _Status status,
    String detailKey, {
    Map<String, Object?>? detailParams,
    String? fixLabelKey,
    Future<void> Function()? onFix,
  }) {
    if (!mounted) return;
    setState(() {
      _checks[i]
        ..status = status
        ..detailKey = detailKey
        ..detailParams = detailParams
        ..fixLabelKey = fixLabelKey
        ..onFix = onFix;
    });
  }

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      FlutterLocalNotificationsPlugin()
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();

  Future<void> _checkPermission() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      _update(0, _Status.info, 'notifs_check_permission_platform');
      return;
    }
    try {
      final enabled = await _android?.areNotificationsEnabled() ?? false;
      if (enabled) {
        _update(0, _Status.ok, 'notifs_check_permission_allowed');
      } else {
        _update(
          0,
          _Status.fail,
          'notifs_check_permission_blocked',
          fixLabelKey: 'notifs_check_permission_fix',
          onFix: () async {
            await _android?.requestNotificationsPermission();
            await _checkPermission();
          },
        );
      }
    } catch (_) {
      _update(0, _Status.info, 'notifs_check_permission_error');
    }
  }

  Future<void> _checkConnection() async {
    try {
      final running = await _connection.isRunning();
      if (running) {
        _update(1, _Status.ok, 'notifs_check_connection_running');
      } else {
        _update(
          1,
          _Status.warn,
          'notifs_check_connection_stopped',
          fixLabelKey: 'notifs_check_connection_fix',
          onFix: () async {
            await _connection.start();
            await _checkConnection();
          },
        );
      }
    } catch (_) {
      _update(1, _Status.info, 'notifs_check_connection_na');
    }
  }

  Future<void> _checkBattery() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      _update(2, _Status.info, 'notifs_check_battery_na');
      return;
    }
    try {
      final exempt = await _connection.isIgnoringBatteryOptimizations();
      if (exempt) {
        _update(2, _Status.ok, 'notifs_check_battery_exempt');
      } else {
        _update(
          2,
          _Status.warn,
          'notifs_check_battery_restricted',
          fixLabelKey: 'notifs_check_battery_fix',
          onFix: () async {
            await _connection.requestIgnoreBatteryOptimizations();
            await _checkBattery();
          },
        );
      }
    } catch (_) {
      _update(2, _Status.info, 'notifs_check_battery_error');
    }
  }

  Future<void> _checkPushers() async {
    final sdk = widget.backend is MatrixSdkAccess
        ? (widget.backend as MatrixSdkAccess).sdkClient
        : null;
    if (sdk == null) {
      _update(3, _Status.info, 'notifs_check_pushers_signed_out');
      return;
    }
    try {
      final pushers = await sdk.getPushers();
      final count = pushers?.length ?? 0;
      if (count > 0) {
        _update(
          3,
          _Status.ok,
          'notifs_check_pushers_count',
          detailParams: {'count': count},
        );
      } else {
        _update(3, _Status.info, 'notifs_check_pushers_none');
      }
    } catch (_) {
      _update(3, _Status.warn, 'notifs_check_pushers_error');
    }
  }

  Future<void> _testNotification() async {
    final l10n = ParallaxLocalizations.of(context);
    setState(() => _testing = true);
    try {
      final plugin = FlutterLocalNotificationsPlugin();
      await plugin.show(
        id: 0x7E57,
        title: l10n.t('notifs_test_title'),
        body: l10n.t('notifs_test_body'),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            'parallax_troubleshoot_test',
            l10n.t('notifs_test_channel_name'),
            channelDescription: l10n.t('notifs_test_channel_desc'),
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
      );
    } catch (_) {
      // Best effort.
    } finally {
      if (mounted) setState(() => _testing = false);
    }
  }

  IconData _icon(_Status s) => switch (s) {
    _Status.ok => Icons.check_circle_rounded,
    _Status.warn => Icons.warning_amber_rounded,
    _Status.fail => Icons.error_rounded,
    _Status.info => Icons.info_outline_rounded,
    _Status.pending => Icons.hourglass_top_rounded,
  };

  Color _color(_Status s) {
    final p = widget.palette;
    return switch (s) {
      _Status.ok => Colors.green,
      _Status.warn => Colors.orange,
      _Status.fail => p.accent,
      _Status.info => p.muted,
      _Status.pending => p.muted,
    };
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final l10n = ParallaxLocalizations.of(context);
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(
        title: Text(l10n.t('notifs_troubleshoot_title')),
        backgroundColor: p.background,
        actions: [
          IconButton(
            key: const ValueKey('notif-troubleshoot-refresh'),
            tooltip: l10n.t('notifs_troubleshoot_rerun'),
            onPressed: () {
              for (final c in _checks) {
                c.status = _Status.pending;
              }
              setState(() {});
              unawaited(_runAll());
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(
            l10n.t('notifs_troubleshoot_intro'),
            style: TextStyle(color: p.muted),
          ),
          const SizedBox(height: 16),
          for (final check in _checks)
            Card(
              color: p.surface,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: p.stroke),
              ),
              child: ListTile(
                leading: Icon(_icon(check.status), color: _color(check.status)),
                title: Text(
                  l10n.t(check.titleKey),
                  style: TextStyle(color: p.foreground),
                ),
                subtitle: check.detailKey == null
                    ? null
                    : Text(
                        l10n.t(check.detailKey!, check.detailParams),
                        style: TextStyle(color: p.muted, fontSize: 12.5),
                      ),
                trailing: check.fixLabelKey == null
                    ? null
                    : TextButton(
                        onPressed: () => unawaited(check.onFix?.call()),
                        child: Text(l10n.t(check.fixLabelKey!)),
                      ),
              ),
            ),
          const SizedBox(height: 12),
          FilledButton.icon(
            key: const ValueKey('notif-troubleshoot-test'),
            onPressed: _testing ? null : _testNotification,
            icon: const Icon(Icons.notifications_active_outlined),
            label: Text(
              _testing
                  ? l10n.t('notifs_troubleshoot_sending')
                  : l10n.t('notifs_troubleshoot_send_test'),
            ),
          ),
        ],
      ),
    );
  }
}
