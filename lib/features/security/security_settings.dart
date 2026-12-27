import 'dart:async';

import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../crypto_setup_policy.dart';
import '../../crypto_setup_screen.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import 'change_recovery_key_screen.dart';
import 'key_export_features.dart';
import 'key_export_screens.dart';
import 'key_storage_screen.dart';
import 'reset_identity_screen.dart';
import 'security_features.dart';
import 'security_gate.dart';
import 'security_ui.dart';

/// Settings → Security → Key storage and recovery: this device, key storage,
/// recovery, room keys and reset (Element X securebackup root).
class SecuritySettingsSection extends StatefulWidget {
  const SecuritySettingsSection({
    super.key,
    required this.backend,
    required this.security,
    required this.palette,
    this.setSecureWindow,
    this.openUrl,
    this.keyTransfer,
  });

  final ChatBackend backend;
  final SecurityFeatures security;
  final AppPalette palette;
  final SetSecureWindow? setSecureWindow;
  final ExternalUrlOpener? openUrl;

  /// Room key export/import; resolved from [backend] when null.
  final RoomKeyTransfer? keyTransfer;

  @override
  State<SecuritySettingsSection> createState() =>
      _SecuritySettingsSectionState();
}

class _SecuritySettingsSectionState extends State<SecuritySettingsSection> {
  late final _owner = BackendSessionOwner(widget.backend);
  late Future<SecurityOverview> _overview;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _overview = widget.security.loadOverview();
  }

  @override
  void dispose() {
    _owner.release();
    super.dispose();
  }

  bool get _current => mounted && _owner.isCurrent;

  RoomKeyTransfer? get _keyTransfer =>
      widget.keyTransfer ?? RoomKeyTransfer.of(widget.backend);

  void _reload() {
    if (!_current) return;
    final overview = widget.security.loadOverview();
    // Block body: an arrow would return the Future to setState.
    setState(() {
      _overview = overview;
    });
  }

  void _snack(String text) {
    if (!_current) return;
    ScaffoldMessenger.maybeOf(
      context,
    )?.showSnackBar(SnackBar(content: Text(text)));
  }

  Future<T?> _push<T>(Widget screen) async {
    if (!_current || _busy) return null;
    final result = await Navigator.of(
      context,
    ).push<T>(MaterialPageRoute(builder: (_) => screen));
    _reload();
    return result;
  }

  Future<void> _verifyDevice() => _push<bool>(
    ConfirmIdentityScreen(
      backend: widget.backend,
      security: widget.security,
      palette: widget.palette,
      setSecureWindow: widget.setSecureWindow,
      openUrl: widget.openUrl,
    ),
  );

  Future<void> _setUpRecovery() => _push<bool>(
    CryptoSetupScreen(
      backend: widget.backend,
      palette: widget.palette,
      setSecureWindow: widget.setSecureWindow,
    ),
  );

  Future<void> _changeRecoveryKey() => _push<bool>(
    ChangeRecoveryKeyScreen(
      security: widget.security,
      palette: widget.palette,
      setSecureWindow: widget.setSecureWindow,
    ),
  );

  Future<void> _reset() => _push<bool>(
    ResetIdentityScreen(
      security: widget.security,
      palette: widget.palette,
      setSecureWindow: widget.setSecureWindow,
      openUrl: widget.openUrl,
    ),
  );

  Future<void> _exportRoomKeys(RoomKeyTransfer transfer) => _push<bool>(
    KeyExportScreen(
      transfer: transfer,
      palette: widget.palette,
      setSecureWindow: widget.setSecureWindow,
    ),
  );

  Future<void> _importRoomKeys(RoomKeyTransfer transfer) => _push<bool>(
    KeyImportScreen(
      transfer: transfer,
      palette: widget.palette,
      setSecureWindow: widget.setSecureWindow,
    ),
  );

  Future<void> _turnOffKeyStorage() async {
    final done = await _push<bool>(
      DisableKeyStorageScreen(
        security: widget.security,
        palette: widget.palette,
      ),
    );
    if (done == true && mounted && _current) {
      _snack(ParallaxLocalizations.of(context).t('sec_key_storage_deleted'));
    }
  }

  Future<void> _turnOnKeyStorage(SecurityOverview overview) async {
    if (_busy || !_current) return;
    if (overview.setupAvailability == CryptoSetupAvailability.create) {
      await _setUpRecovery();
      return;
    }
    final l10n = ParallaxLocalizations.of(context);
    final credential = await askRecoveryCredential(
      context,
      setSecureWindow: widget.setSecureWindow,
      title: l10n.t('sec_turn_on_key_storage_title'),
      description: l10n.t('sec_turn_on_key_storage_desc'),
      action: l10n.t('sec_turn_on'),
    );
    if (credential == null || !_current) return;
    setState(() => _busy = true);
    try {
      await widget.security.enableKeyStorage(credential);
      if (mounted && _current) {
        _snack(ParallaxLocalizations.of(context).t('sec_key_storage_on'));
      }
    } catch (_) {
      if (mounted && _current) {
        _snack(
          ParallaxLocalizations.of(context).t('sec_turn_on_key_storage_failed'),
        );
      }
    } finally {
      if (_current) setState(() => _busy = false);
      _reload();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Eyebrow(l10n.t('sec_key_storage_and_recovery'), palette: p),
        const SizedBox(height: 10),
        SecurityCard(
          palette: p,
          child: FutureBuilder<SecurityOverview>(
            future: _overview,
            builder: (context, snapshot) {
              final overview = snapshot.data;
              if (overview == null) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      snapshot.hasError
                          ? l10n.t('sec_status_unavailable')
                          : l10n.t('sec_checking_security'),
                      style: TextStyle(
                        color: p.foreground,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (snapshot.hasError)
                      TextButton(
                        onPressed: _reload,
                        child: Text(l10n.t('common_retry')),
                      ),
                  ],
                );
              }
              return _content(context, p, overview, l10n);
            },
          ),
        ),
        // Same spacing as SettingsGroup on the settings pages.
        const SizedBox(height: 18),
      ],
    );
  }

  Widget _content(
    BuildContext context,
    AppPalette p,
    SecurityOverview o,
    ParallaxLocalizations l10n,
  ) {
    final error = Theme.of(context).colorScheme.error;
    TextStyle title() => TextStyle(
      color: p.foreground,
      fontSize: 16,
      fontWeight: FontWeight.w700,
    );
    final muted = TextStyle(color: p.muted, fontSize: 12, height: 1.35);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // This device.
        Row(
          children: [
            Icon(
              o.deviceVerified
                  ? Icons.verified_user_rounded
                  : Icons.gpp_maybe_outlined,
              color: o.deviceVerified ? p.secondary : error,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    o.deviceVerified
                        ? l10n.t('sec_device_is_verified')
                        : l10n.t('sec_device_not_verified'),
                    style: title(),
                  ),
                  Text(
                    o.deviceVerified
                        ? l10n.t('sec_device_verified_subtitle')
                        : l10n.t('sec_device_unverified_subtitle'),
                    style: muted,
                  ),
                ],
              ),
            ),
          ],
        ),
        if (!o.deviceVerified) ...[
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: _busy ? null : _verifyDevice,
            icon: const Icon(Icons.verified_user_outlined),
            label: Text(l10n.t('sec_verify_this_device')),
          ),
        ],
        Divider(height: 30, color: p.stroke),
        // Key storage.
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.t('sec_allow_key_storage'), style: title()),
                  Text(switch (o.keyStorage) {
                    KeyStorageState.on => l10n.t('sec_key_storage_on_desc'),
                    KeyStorageState.off => l10n.t('sec_key_storage_off_desc'),
                    KeyStorageState.incomplete => l10n.t(
                      'sec_key_storage_incomplete_desc',
                    ),
                  }, style: muted),
                ],
              ),
            ),
            Switch(
              value: o.keyStorage == KeyStorageState.on,
              onChanged:
                  _busy ||
                      o.keyStorage == KeyStorageState.incomplete ||
                      (o.keyStorage == KeyStorageState.off &&
                          o.setupAvailability !=
                              CryptoSetupAvailability.repair &&
                          o.setupAvailability != CryptoSetupAvailability.create)
                  ? null
                  : (value) => value
                        ? unawaited(_turnOnKeyStorage(o))
                        : unawaited(_turnOffKeyStorage()),
            ),
          ],
        ),
        if (o.keyStorage == KeyStorageState.incomplete) ...[
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: _busy ? null : _turnOffKeyStorage,
            child: Text(l10n.t('sec_finish_turning_off_key_storage')),
          ),
        ],
        Divider(height: 30, color: p.stroke),
        // Recovery.
        Text(l10n.t('sec_recovery'), style: title()),
        const SizedBox(height: 2),
        Text(
          o.recoverySetUp
              ? l10n.t('sec_recovery_setup_desc')
              : l10n.t('sec_recovery_not_setup_desc'),
          style: muted,
        ),
        const SizedBox(height: 10),
        if (o.setupAvailability == CryptoSetupAvailability.create)
          FilledButton.icon(
            onPressed: _busy ? null : _setUpRecovery,
            icon: const Icon(Icons.key_rounded),
            label: Text(l10n.t('sec_setup_recovery')),
          )
        else if (o.canChangeRecoveryKey)
          OutlinedButton.icon(
            onPressed: _busy ? null : _changeRecoveryKey,
            icon: const Icon(Icons.key_rounded),
            label: Text(l10n.t('sec_change_recovery_key')),
          )
        else
          Text(l10n.t('sec_recovery_cannot_be_changed'), style: muted),
        if (_keyTransfer case final transfer?) ...[
          Divider(height: 30, color: p.stroke),
          // Manual room key export/import (Element Web's Cryptography panel).
          Text(l10n.t('sec_room_keys'), style: title()),
          const SizedBox(height: 2),
          Text(l10n.t('sec_room_keys_desc'), style: muted),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.file_upload_outlined, color: p.secondary),
            title: Text(
              l10n.t('sec_export_room_keys'),
              style: TextStyle(
                color: p.foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: Text(
              l10n.t('sec_export_room_keys_subtitle'),
              style: muted,
            ),
            onTap: _busy ? null : () => _exportRoomKeys(transfer),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.file_download_outlined, color: p.secondary),
            title: Text(
              l10n.t('sec_import_room_keys'),
              style: TextStyle(
                color: p.foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: Text(
              l10n.t('sec_import_room_keys_subtitle'),
              style: muted,
            ),
            onTap: _busy ? null : () => _importRoomKeys(transfer),
          ),
        ],
        Divider(height: 30, color: p.stroke),
        // Reset.
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.restart_alt_rounded, color: error),
          title: Text(
            l10n.t('sec_reset_digital_identity'),
            style: TextStyle(color: error, fontWeight: FontWeight.w700),
          ),
          subtitle: Text(
            l10n.t('sec_reset_digital_identity_subtitle'),
            style: muted,
          ),
          onTap: _busy ? null : _reset,
        ),
      ],
    );
  }
}
