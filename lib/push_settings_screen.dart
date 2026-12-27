import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'features/platform/background_connection.dart';
import 'features/platform/unified_push.dart';
import 'features/platform/windows_bootstrap.dart';
import 'l10n/app_localizations.dart';
import 'push_notifications.dart';

/// Edits client configuration only, never gateway/server credentials. The app
/// owns [notifications]; leaving this route must not dispose the shared owner.
class PushSettingsScreen extends StatefulWidget {
  const PushSettingsScreen({
    super.key,
    required this.notifications,
    this.connection = const MethodChannelBackgroundConnection(),
  });
  final PushNotifications notifications;

  /// Battery optimisation state for the built-in delivery (fake in tests).
  final BackgroundConnectionPlatform connection;

  @override
  State<PushSettingsScreen> createState() => _PushSettingsScreenState();
}

class _PushSettingsScreenState extends State<PushSettingsScreen>
    with WidgetsBindingObserver {
  late final TextEditingController _gateway;
  late final TextEditingController _matrixAppId;
  late final TextEditingController _apiKey;
  late final TextEditingController _firebaseAppId;
  late final TextEditingController _sender;
  late final TextEditingController _project;
  late final TextEditingController _unifiedPushGateway;
  late PushProvider _provider;
  String? _distributor;
  Future<List<String>>? _distributors;
  Future<bool>? _batteryExempt;
  bool _actionBusy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _batteryExempt = widget.connection.isIgnoringBatteryOptimizations();
    final config = widget.notifications.configuration;
    final firebase = config.isUnifiedPush ? null : config;
    // UnifiedPush and the Firebase driver are Android-only; Apple platforms
    // always use the built-in in-app connection.
    _provider = !kIsWeb && defaultTargetPlatform == TargetPlatform.android
        ? config.provider
        : PushProvider.inApp;
    _gateway = TextEditingController(
      text: firebase?.gatewayUrl?.toString() ?? '',
    );
    _matrixAppId = TextEditingController(text: firebase?.appId ?? '');
    _apiKey = TextEditingController(
      text: firebase?.firebaseOptions?.apiKey ?? '',
    );
    _firebaseAppId = TextEditingController(
      text: firebase?.firebaseOptions?.appId ?? '',
    );
    _sender = TextEditingController(
      text: firebase?.firebaseOptions?.messagingSenderId ?? '',
    );
    _project = TextEditingController(
      text: firebase?.firebaseOptions?.projectId ?? '',
    );
    _unifiedPushGateway = TextEditingController(
      text: config.isUnifiedPush ? config.gatewayUrl?.toString() ?? '' : '',
    );
    _distributor = config.isUnifiedPush ? config.distributor : null;
    // Also used by the built-in section to suggest ntfy.
    _loadDistributors();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back from Android's battery prompt, settings or the Play Store.
    if (state == AppLifecycleState.resumed && mounted) {
      setState(() {
        _batteryExempt = widget.connection.isIgnoringBatteryOptimizations();
        _loadDistributors();
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    for (final controller in [
      _gateway,
      _matrixAppId,
      _apiKey,
      _firebaseAppId,
      _sender,
      _project,
      _unifiedPushGateway,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _loadDistributors() {
    _distributors = widget.notifications.unifiedPushDistributors();
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_actionBusy) return;
    setState(() => _actionBusy = true);
    try {
      await action();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('push_cleanup_failed'),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _actionBusy = false);
    }
  }

  PushConfiguration _firebaseConfiguration() => PushConfiguration(
    gatewayUrl: Uri.tryParse(_gateway.text.trim()),
    appId: _matrixAppId.text.trim(),
    firebaseOptions: FirebaseOptions(
      apiKey: _apiKey.text.trim(),
      appId: _firebaseAppId.text.trim(),
      messagingSenderId: _sender.text.trim(),
      projectId: _project.text.trim(),
    ),
  );

  PushConfiguration _unifiedPushConfiguration() {
    final gateway = _unifiedPushGateway.text.trim();
    return PushConfiguration.unifiedPush(
      // An unparsable URL becomes an invalid one so the issue is shown.
      gatewayUrl: gateway.isEmpty
          ? null
          : Uri.tryParse(gateway) ?? Uri(scheme: 'invalid'),
      distributor: _distributor,
    );
  }

  bool _matchesUnifiedPush(PushConfiguration current) {
    final desired = _unifiedPushConfiguration();
    return current.isUnifiedPush &&
        current.distributor == desired.distributor &&
        current.gatewayUrl == desired.gatewayUrl;
  }

  Future<void> _selectProvider(PushProvider provider) async {
    if (provider == _provider) return;
    setState(() {
      _provider = provider;
      if (provider == PushProvider.unifiedPush) _loadDistributors();
    });
    await _run(() async {
      final notifications = widget.notifications;
      // Remembered: the app starts with this choice next time.
      if (provider != PushProvider.firebase) {
        await InAppNotificationPreferences.setDelivery(
          provider == PushProvider.inApp
              ? NotificationDelivery.builtIn
              : NotificationDelivery.unifiedPush,
        );
      }
      await notifications.configure(switch (provider) {
        PushProvider.inApp => const PushConfiguration.inApp(),
        PushProvider.unifiedPush => _unifiedPushConfiguration(),
        PushProvider.firebase => _firebaseConfiguration(),
      });
      await _startWithoutConsent();
    });
  }

  Future<void> _selectDistributor(String distributor) async {
    setState(() => _distributor = distributor);
    await _run(() async {
      await widget.notifications.configure(_unifiedPushConfiguration());
      await _startWithoutConsent();
    });
  }

  /// The built-in connection and UnifiedPush need no consent: they turn on
  /// unless notifications were turned off on this device. UnifiedPush waits
  /// for an installed distributor.
  Future<void> _startWithoutConsent() async {
    final notifications = widget.notifications;
    if (_provider == PushProvider.firebase ||
        !notifications.hasSession ||
        notifications.enabled ||
        await InAppNotificationPreferences.turnedOff()) {
      return;
    }
    if (_provider == PushProvider.unifiedPush &&
        (await notifications.unifiedPushDistributors()).isEmpty) {
      return;
    }
    await notifications.enable(consent: true);
  }

  Future<void> _toggle(bool enabled) => _run(() async {
    final notifications = widget.notifications;
    if (_provider != PushProvider.firebase) {
      await InAppNotificationPreferences.setTurnedOff(!enabled);
      if (!enabled) {
        await notifications.disable();
        return;
      }
      if (_provider == PushProvider.inApp &&
          !notifications.configuration.isInApp) {
        await notifications.configure(const PushConfiguration.inApp());
      }
      if (_provider == PushProvider.unifiedPush &&
          !_matchesUnifiedPush(notifications.configuration)) {
        await notifications.configure(_unifiedPushConfiguration());
      }
      if (!notifications.hasSession) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                ParallaxLocalizations.of(context).t('push_sign_in_first'),
              ),
            ),
          );
        }
        return;
      }
      await notifications.enable(consent: true);
      return;
    }
    if (!enabled) {
      await notifications.disable();
      return;
    }
    // Your own Firebase project and gateway: explicit consent first.
    // Missing configuration/account cannot cause even a permission prompt.
    if (notifications.configurationIssues.isNotEmpty ||
        !notifications.hasSession) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ParallaxLocalizations.of(context).t('push_save_config_first'),
          ),
        ),
      );
      return;
    }
    final consentRevision = notifications.consentRevision;
    final consent = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          scrollable: true,
          title: Text(l10n.t('push_consent_title')),
          content: Text(l10n.t('push_consent_body')),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l10n.t('push_keep_off')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l10n.t('push_agree_enable')),
            ),
          ],
        );
      },
    );
    if (!mounted ||
        consent != true ||
        consentRevision != notifications.consentRevision) {
      return;
    }
    await notifications.enable(consent: true);
  });

  Future<void> _save() =>
      _run(() => widget.notifications.configure(_firebaseConfiguration()));

  Future<void> _saveUnifiedPush() => _run(() async {
    await widget.notifications.configure(_unifiedPushConfiguration());
    await _startWithoutConsent();
  });

  Widget _field(
    String label,
    TextEditingController controller,
    bool enabled, {
    String? hint,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: TextField(
      controller: controller,
      enabled: enabled,
      autocorrect: false,
      enableSuggestions: false,
      keyboardType: TextInputType.visiblePassword,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: const OutlineInputBorder(),
      ),
    ),
  );

  List<Widget> _firebaseSection(
    PushNotifications notifications,
    bool editable,
  ) {
    final l10n = ParallaxLocalizations.of(context);
    return [
      Text(
        l10n.t('push_firebase_heading'),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      Text(l10n.t('push_firebase_desc')),
      const SizedBox(height: 16),
      for (final issue in notifications.configurationIssues)
        Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(issue)),
      _field(
        l10n.t('push_gateway_url_label'),
        _gateway,
        editable,
        hint: 'https://your-host/_matrix/push/v1/notify',
      ),
      _field(
        l10n.t('push_matrix_app_id_label'),
        _matrixAppId,
        editable,
        hint: 'org.yourdomain.parallax',
      ),
      _field(l10n.t('push_firebase_project_id_label'), _project, editable),
      _field(l10n.t('push_firebase_sender_id_label'), _sender, editable),
      _field(
        l10n.t('push_firebase_android_app_id_label'),
        _firebaseAppId,
        editable,
        hint: '1:sender:android:application',
      ),
      _field(l10n.t('push_firebase_api_key_label'), _apiKey, editable),
      FilledButton.tonal(
        onPressed: editable ? _save : null,
        child: Text(l10n.t('push_save_config_keep_off')),
      ),
    ];
  }

  Widget _distributorList(bool editable) => FutureBuilder<List<String>>(
    future: _distributors,
    builder: (context, snapshot) {
      final l10n = ParallaxLocalizations.of(context);
      if (snapshot.connectionState != ConnectionState.done) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(l10n.t('push_looking_for_distributors')),
        );
      }
      final installed = snapshot.data ?? const <String>[];
      final refresh = TextButton.icon(
        onPressed: editable ? () => setState(_loadDistributors) : null,
        icon: const Icon(Icons.refresh_rounded),
        label: Text(l10n.t('common_refresh')),
      );
      if (installed.isEmpty) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.t('push_no_distributor_found')),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                TextButton.icon(
                  onPressed: () => unawaited(
                    launchUrl(
                      unifiedPushDistributorsUrl,
                      mode: LaunchMode.externalApplication,
                    ),
                  ),
                  icon: const Icon(Icons.open_in_new_rounded),
                  label: Text(l10n.t('push_find_distributor')),
                ),
                refresh,
              ],
            ),
          ],
        );
      }
      final selected =
          _distributor ?? (installed.length == 1 ? installed.single : null);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final distributor in installed)
            ListTile(
              contentPadding: EdgeInsets.zero,
              enabled: editable,
              selected: distributor == selected,
              leading: Icon(
                distributor == selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_unchecked_rounded,
              ),
              title: Text(unifiedPushDistributorLabel(distributor)),
              subtitle: Text(distributor),
              onTap: () => unawaited(_selectDistributor(distributor)),
            ),
          Align(alignment: Alignment.centerLeft, child: refresh),
        ],
      );
    },
  );

  List<Widget> _inAppSection() {
    final l10n = ParallaxLocalizations.of(context);
    return [
      Text(
        l10n.t('push_built_in_heading'),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      Text(l10n.t('push_built_in_desc')),
      const SizedBox(height: 8),
      FutureBuilder<List<String>>(
        future: _distributors,
        builder: (context, snapshot) {
          final installed = snapshot.data;
          if (installed == null || installed.isNotEmpty) {
            return const SizedBox.shrink();
          }
          return ListTile(
            key: const ValueKey('push.get_ntfy'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.download_rounded),
            title: Text(l10n.t('push_get_ntfy_title')),
            subtitle: Text(l10n.t('push_get_ntfy_sub')),
            trailing: TextButton(
              onPressed: () => unawaited(
                launchUrl(
                  ntfyPlayStoreUrl,
                  mode: LaunchMode.externalApplication,
                ),
              ),
              child: Text(l10n.t('push_get_ntfy_button')),
            ),
          );
        },
      ),
      FutureBuilder<bool>(
        future: _batteryExempt,
        builder: (context, snapshot) {
          final exempt = snapshot.data ?? false;
          return ListTile(
            key: const ValueKey('push.battery'),
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              exempt ? Icons.battery_full_rounded : Icons.battery_alert_rounded,
            ),
            title: Text(l10n.t('push_battery_title')),
            subtitle: Text(
              exempt
                  ? l10n.t('push_battery_allowed')
                  : l10n.t('push_battery_restricted'),
            ),
            trailing: exempt
                ? null
                : TextButton(
                    onPressed: () => unawaited(
                      widget.connection.requestIgnoreBatteryOptimizations(),
                    ),
                    child: Text(l10n.t('push_battery_allow_button')),
                  ),
          );
        },
      ),
    ];
  }

  List<Widget> _unifiedPushSection(
    PushNotifications notifications,
    bool editable,
  ) {
    final l10n = ParallaxLocalizations.of(context);
    return [
      Text(
        l10n.t('push_up_heading'),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      Text(l10n.t('push_up_desc')),
      const SizedBox(height: 8),
      _distributorList(editable),
      const SizedBox(height: 12),
      for (final issue in notifications.configurationIssues)
        Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(issue)),
      _field(
        l10n.t('push_up_gateway_label'),
        _unifiedPushGateway,
        editable,
        hint: l10n.t('push_up_gateway_hint'),
      ),
      FilledButton.tonal(
        onPressed: editable ? _saveUnifiedPush : null,
        child: Text(l10n.t('push_up_save')),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('push_screen_title'))),
      body: ListenableBuilder(
        listenable: widget.notifications,
        builder: (context, _) {
          final notifications = widget.notifications;
          final editable =
              !notifications.enabled && !notifications.busy && !_actionBusy;
          final androidDelivery =
              !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
          final unifiedPush = _provider == PushProvider.unifiedPush;
          final inApp = _provider == PushProvider.inApp;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              SwitchListTile(
                key: const ValueKey('push.enable'),
                contentPadding: EdgeInsets.zero,
                title: Text(
                  inApp || unifiedPush
                      ? l10n.t('push_screen_title')
                      : l10n.t('push_enable_push_notifications'),
                ),
                subtitle: Text(
                  inApp || unifiedPush
                      ? l10n.t('push_on_by_default_sub')
                      : l10n.t('push_off_by_default_sub'),
                ),
                value: notifications.enabled,
                onChanged: _actionBusy ? null : _toggle,
              ),
              const SizedBox(height: 12),
              Semantics(
                liveRegion: true,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          inApp || unifiedPush
                              ? (notifications.active
                                    ? l10n.t('push_status_on')
                                    : l10n.t('push_status_off'))
                              : notifications.active
                              ? l10n.t('push_status_registered_unverified')
                              : l10n.t('push_status_not_active'),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(notifications.message),
                        if (notifications.busy || _actionBusy) ...[
                          const SizedBox(height: 12),
                          const LinearProgressIndicator(),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.t('push_how_arrive_heading'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              if (!androidDelivery)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      isWindowsDesktop
                          ? l10n.t('push_non_android_windows')
                          : l10n.t('push_non_android_apple'),
                    ),
                  ),
                )
              else ...[
                SegmentedButton<PushProvider>(
                  segments: [
                    ButtonSegment(
                      value: PushProvider.inApp,
                      icon: const Icon(Icons.sync_rounded),
                      label: Text(
                        l10n.t('push_provider_built_in'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const ButtonSegment(
                      value: PushProvider.firebase,
                      icon: Icon(Icons.cloud_outlined),
                      label: Text(
                        'Firebase',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const ButtonSegment(
                      value: PushProvider.unifiedPush,
                      icon: Icon(Icons.hub_outlined),
                      label: Text(
                        'UnifiedPush',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                  selected: {_provider},
                  // Switching turns the current delivery off first.
                  onSelectionChanged: !notifications.busy && !_actionBusy
                      ? (selection) =>
                            unawaited(_selectProvider(selection.first))
                      : null,
                ),
                const SizedBox(height: 16),
                if (inApp)
                  ..._inAppSection()
                else if (unifiedPush)
                  ..._unifiedPushSection(notifications, editable)
                else
                  ..._firebaseSection(notifications, editable),
              ],
              if (notifications.status == PushStatus.error) ...[
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: _actionBusy
                      ? null
                      : () => _run(notifications.disable),
                  child: Text(l10n.t('push_retry_cleanup')),
                ),
              ],
              const SizedBox(height: 20),
              Text(
                !androidDelivery
                    ? (isWindowsDesktop
                          ? l10n.t('push_footer_windows')
                          : l10n.t('push_footer_apple'))
                    : inApp
                    ? l10n.t('push_footer_in_app')
                    : unifiedPush
                    ? l10n.t('push_footer_unified_push')
                    : l10n.t('push_footer_firebase'),
              ),
            ],
          );
        },
      ),
    );
  }
}
