import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'chat_backend.dart';
import 'crypto_setup_policy.dart';
import 'crypto_setup_screen.dart';
import 'feature_settings_scope.dart';
import 'features/home/settings_widgets.dart';
import 'hooks/registry.dart';
import 'l10n/app_localizations.dart';
import 'secure_window.dart';
import 'widgets.dart';

/// Settings → Security: this device's encryption identity (set up, repair,
/// restore, backed-up history), verification with another device, then the
/// security module's key storage, recovery, room keys and reset.
class SecuritySettingsPage extends StatefulWidget {
  const SecuritySettingsPage({
    super.key,
    required this.backend,
    required this.palette,
    this.setSecureWindow,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final Future<void> Function(bool enabled)? setSecureWindow;

  @override
  State<SecuritySettingsPage> createState() => _SecuritySettingsPageState();
}

class _SecuritySettingsPageState extends State<SecuritySettingsPage> {
  late final _owner = BackendSessionOwner(widget.backend);
  late Future<CryptoStatus> _cryptoFuture;

  /// Other devices, loaded the first time the (collapsed) list is opened:
  /// the lookup queries the server's device keys.
  Future<List<VerificationDevice>>? _devicesFuture;
  bool _devicesExpanded = false;
  bool _restoring = false;
  bool _credentialDialogOpen = false;

  @override
  void initState() {
    super.initState();
    _cryptoFuture = widget.backend.cryptoStatus();
  }

  @override
  void dispose() {
    _owner.release();
    super.dispose();
  }

  void _refreshCrypto() => setState(() {
    _cryptoFuture = widget.backend.cryptoStatus();
    if (_devicesFuture != null) _devicesFuture = widget.backend.ownDevices();
  });

  void _refreshDevices() =>
      setState(() => _devicesFuture = widget.backend.ownDevices());

  void _toggleDevices() => setState(() {
    _devicesExpanded = !_devicesExpanded;
    if (_devicesExpanded) _devicesFuture ??= widget.backend.ownDevices();
  });

  Future<String?> _askRecoveryCredential({
    String? title,
    String? description,
  }) async {
    if (!mounted || !_owner.isCurrent || _credentialDialogOpen) return null;
    final l10n = ParallaxLocalizations.of(context);
    final resolvedTitle = title ?? l10n.t('security_restore_identity_title');
    final resolvedDescription =
        description ?? l10n.t('security_restore_identity_desc');
    _credentialDialogOpen = true;
    final setSecure = widget.setSecureWindow ?? SecureWindow.setEnabled;
    var protected = false;
    try {
      await setSecure(true);
      protected = true;
      if (!mounted || !_owner.isCurrent) return null;
      final route = DialogRoute<String>(
        context: context,
        builder: (_) => _RecoveryDialog(
          title: resolvedTitle,
          description: resolvedDescription,
        ),
      );
      final credential = await Navigator.of(context).push(route);
      // Navigator.push completes at pop, while the dialog can still be visible
      // during its reverse animation. Keep FLAG_SECURE through route disposal.
      await route.completed;
      return credential;
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(
                context,
              ).t('security_screen_protection_unavailable'),
            ),
          ),
        );
      }
      return null;
    } finally {
      if (protected) {
        try {
          await setSecure(false);
        } catch (_) {
          // Leaving FLAG_SECURE enabled is safer than exposing a credential.
        }
      }
      _credentialDialogOpen = false;
    }
  }

  Future<void> _beginCryptoSetup() async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => CryptoSetupScreen(
          backend: widget.backend,
          palette: widget.palette,
          setSecureWindow: widget.setSecureWindow,
        ),
      ),
    );
    if (mounted && _owner.isCurrent) _refreshCrypto();
  }

  Future<void> _repairCrypto() async {
    if (!mounted || !_owner.isCurrent || _restoring) return;
    final l10n = ParallaxLocalizations.of(context);
    final credential = await _askRecoveryCredential(
      title: l10n.t('security_repair_title'),
      description: l10n.t('security_repair_desc'),
    );
    if (credential == null ||
        credential.trim().isEmpty ||
        !mounted ||
        !_owner.isCurrent) {
      return;
    }
    setState(() => _restoring = true);
    try {
      await widget.backend.repairCryptoIdentity(credential);
      if (mounted && _owner.isCurrent) {
        _refreshCrypto();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('security_identity_repaired'),
            ),
          ),
        );
      }
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        _refreshCrypto();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('security_repair_failed'),
            ),
          ),
        );
      }
    } finally {
      if (mounted && _owner.isCurrent) setState(() => _restoring = false);
    }
  }

  /// "Verify with another device": collapsed until tapped, so a long list
  /// of sessions doesn't fill the screen and isn't fetched on every visit.
  Widget _devicesSection(AppPalette p) {
    final l10n = ParallaxLocalizations.of(context);
    return Material(
      color: p.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: p.stroke),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            key: const ValueKey('devices-toggle'),
            leading: const Icon(Icons.devices_other_rounded),
            title: Text(l10n.t('security_verify_other_device')),
            subtitle: Text(l10n.t('security_verify_other_device_sub')),
            trailing: AnimatedRotation(
              turns: _devicesExpanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 200),
              child: const Icon(Icons.expand_more_rounded),
            ),
            onTap: _toggleDevices,
          ),
          if (_devicesExpanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: FutureBuilder<List<VerificationDevice>>(
                future: _devicesFuture,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return TextButton(
                      onPressed: _refreshDevices,
                      child: Text(l10n.t('security_retry_loading_devices')),
                    );
                  }
                  if (!snapshot.hasData) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(l10n.t('security_loading_other_devices')),
                    );
                  }
                  final devices = snapshot.data!;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (devices.isEmpty)
                        Text(l10n.t('security_no_other_devices'))
                      else
                        for (final device in devices)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(device.name),
                            subtitle: Text(
                              device.verified
                                  ? l10n.t('security_device_verified', {
                                      'id': device.id,
                                    })
                                  : l10n.t('security_device_not_verified', {
                                      'id': device.id,
                                    }),
                            ),
                            trailing: const Icon(Icons.verified_user_outlined),
                            onTap: () => _verifyDevice(device),
                          ),
                      TextButton(
                        onPressed: _refreshDevices,
                        child: Text(l10n.t('security_refresh_devices')),
                      ),
                    ],
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _verifyDevice(VerificationDevice device) async {
    final userId = widget.backend.userId;
    if (userId == null) return;
    try {
      await widget.backend.startVerification(userId, deviceId: device.id);
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(
                context,
              ).t('security_start_verification_failed'),
            ),
          ),
        );
      }
    }
  }

  Future<void> _restoreCrypto() async {
    if (!mounted || !_owner.isCurrent || _restoring) return;
    final credential = await _askRecoveryCredential();
    if (credential == null ||
        credential.isEmpty ||
        !mounted ||
        !_owner.isCurrent) {
      return;
    }
    setState(() => _restoring = true);
    try {
      await widget.backend.restoreCryptoIdentity(credential);
      if (mounted && _owner.isCurrent) {
        _refreshCrypto();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('security_identity_restored'),
            ),
          ),
        );
      }
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('security_recovery_failed'),
            ),
          ),
        );
      }
    } finally {
      if (mounted && _owner.isCurrent) setState(() => _restoring = false);
    }
  }

  Future<void> _restoreHistory() async {
    if (!mounted || !_owner.isCurrent || _restoring) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(l10n.t('security_restore_history_title')),
          content: Text(l10n.t('security_restore_history_body')),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l10n.t('common_cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l10n.t('security_restore_action')),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted || !_owner.isCurrent) return;
    setState(() => _restoring = true);
    try {
      await widget.backend.restoreBackedUpKeys();
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('security_keys_restored'),
            ),
          ),
        );
      }
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(
                context,
              ).t('security_keys_restore_failed'),
            ),
          ),
        );
      }
    } finally {
      if (mounted && _owner.isCurrent) setState(() => _restoring = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final l10n = ParallaxLocalizations.of(context);
    return SettingsPage(
      palette: p,
      eyebrow: l10n.t('security_eyebrow'),
      title: l10n.security,
      children: [
        Eyebrow(l10n.t('security_encryption_group'), palette: p),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: p.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: p.stroke),
          ),
          child: FutureBuilder<CryptoStatus>(
            future: _cryptoFuture,
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      snapshot.hasError
                          ? l10n.t('security_status_unavailable')
                          : l10n.t('security_checking_identity'),
                      style: TextStyle(
                        color: p.foreground,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (snapshot.hasError)
                      TextButton(
                        onPressed: _refreshCrypto,
                        child: Text(l10n.t('common_retry')),
                      ),
                  ],
                );
              }
              final status = snapshot.data!;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    switch (status.setupAvailability) {
                      CryptoSetupAvailability.connected => l10n.t(
                        'security_status_connected',
                      ),
                      CryptoSetupAvailability.restore => l10n.t(
                        'settings_security_restore_required',
                      ),
                      CryptoSetupAvailability.create => l10n.t(
                        'security_status_create',
                      ),
                      CryptoSetupAvailability.repair => l10n.t(
                        'security_status_repair',
                      ),
                      CryptoSetupAvailability.needsSingleDevice => l10n.t(
                        'security_status_other_devices',
                      ),
                      CryptoSetupAvailability.blocked => l10n.t(
                        'security_status_blocked',
                      ),
                    },
                    style: TextStyle(
                      color: p.foreground,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    status.initialized
                        ? l10n.t('security_key_backup_cross_signing', {
                            'backup': status.keyBackupEnabled
                                ? l10n.t('security_state_on')
                                : l10n.t('security_state_off'),
                            'crossSigning': status.crossSigningEnabled
                                ? l10n.t('security_state_on')
                                : l10n.t('security_state_off'),
                          })
                        : switch (status.setupAvailability) {
                            CryptoSetupAvailability.create => l10n.t(
                              'security_detail_create',
                            ),
                            CryptoSetupAvailability.repair => l10n.t(
                              'security_detail_repair',
                            ),
                            CryptoSetupAvailability.needsSingleDevice => l10n.t(
                              'security_detail_other_devices',
                            ),
                            CryptoSetupAvailability.blocked => l10n.t(
                              'security_detail_blocked',
                            ),
                            _ => l10n.t('security_detail_incomplete'),
                          },
                    style: TextStyle(color: p.muted, fontSize: 12),
                  ),
                  if (status.setupAvailability ==
                      CryptoSetupAvailability.create) ...[
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: _restoring ? null : _beginCryptoSetup,
                      icon: const Icon(Icons.add_moderator_outlined),
                      label: Text(l10n.t('security_setup_button')),
                    ),
                  ],
                  if (status.setupAvailability ==
                      CryptoSetupAvailability.repair) ...[
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: _restoring ? null : _repairCrypto,
                      icon: const Icon(Icons.healing_outlined),
                      label: Text(
                        _restoring
                            ? l10n.t('security_repairing')
                            : l10n.t('security_repair_button'),
                      ),
                    ),
                  ],
                  if (status.setupAvailability ==
                      CryptoSetupAvailability.restore) ...[
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: _restoring ? null : _restoreCrypto,
                      icon: const Icon(Icons.key_rounded),
                      label: Text(
                        _restoring
                            ? l10n.t('security_restoring')
                            : l10n.t('security_enter_recovery_key'),
                      ),
                    ),
                  ],
                  if (status.connected && status.keyBackupEnabled) ...[
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _restoring ? null : _restoreHistory,
                      icon: const Icon(Icons.cloud_download_outlined),
                      label: Text(l10n.t('security_restore_history_button')),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        _devicesSection(p),
        ...securitySettingsSectionsFor(
          context,
          SettingsHookContext(backend: widget.backend, palette: p),
        ),
      ],
    );
  }
}

class _RecoveryDialog extends StatefulWidget {
  const _RecoveryDialog({required this.title, required this.description});
  final String title;
  final String description;

  @override
  State<_RecoveryDialog> createState() => _RecoveryDialogState();
}

class _RecoveryDialogState extends State<_RecoveryDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.clear();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.description),
          const SizedBox(height: 14),
          TextField(
            controller: _controller,
            obscureText: true,
            autocorrect: false,
            enableSuggestions: false,
            keyboardType: TextInputType.visiblePassword,
            decoration: InputDecoration(
              labelText: l10n.t('security_recovery_key_or_passphrase'),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.t('common_cancel')),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: Text(l10n.t('security_restore_action')),
        ),
      ],
    );
  }
}
