import 'dart:async';

import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import 'security_features.dart';
import 'security_policy.dart';
import 'security_ui.dart';

/// Element X ResetIdentity: explain, confirm, then wipe and recreate the
/// digital identity behind a typed confirmation and account re-authentication.
/// Pops with `true` once a new identity exists.
class ResetIdentityScreen extends StatefulWidget {
  const ResetIdentityScreen({
    super.key,
    required this.security,
    required this.palette,
    this.setSecureWindow,
    this.openUrl,
  });

  final SecurityFeatures security;
  final AppPalette palette;
  final SetSecureWindow? setSecureWindow;
  final ExternalUrlOpener? openUrl;

  @override
  State<ResetIdentityScreen> createState() => _ResetIdentityScreenState();
}

enum _ResetStage { explain, form, done }

class _ResetIdentityScreenState extends State<ResetIdentityScreen>
    with SecureScreenState<ResetIdentityScreen> {
  final _typed = TextEditingController();
  final _password = TextEditingController();
  late final String _phrase = generateRecoveryPhrase();
  _ResetStage _stage = _ResetStage.explain;
  bool _phraseReady = false;
  bool _busy = false;
  bool _attempted = false;
  String? _error;
  String? _recoveryKey;

  @override
  SetSecureWindow? get secureWindowOverride => widget.setSecureWindow;

  @override
  void dispose() {
    _typed.dispose();
    _password.clear();
    _password.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final dialogL10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(dialogL10n.t('sec_reset_confirm_dialog_title')),
          content: Text(dialogL10n.t('sec_reset_confirm_dialog_body')),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(dialogL10n.t('common_cancel')),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(dialogContext).colorScheme.error,
                foregroundColor: Theme.of(dialogContext).colorScheme.onError,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(dialogL10n.t('sec_yes_reset_now')),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;
    setState(() => _stage = _ResetStage.form);
    protectScreen();
  }

  bool get _canReset =>
      secureReady && !_busy && _phraseReady && resetConfirmed(_typed.text);

  Future<bool> _approveInBrowser(Uri url) async {
    if (!mounted) return false;
    final open = widget.openUrl ?? openExternalHttpsUrl;
    final approved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        final dialogL10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(dialogL10n.t('sec_approve_reset_title')),
          content: Text(
            dialogL10n.t('sec_approve_reset_body', {'host': url.host}),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(dialogL10n.t('sec_cancel_reset')),
            ),
            TextButton(
              onPressed: () => unawaited(open(url)),
              child: Text(dialogL10n.t('sec_open_browser')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(dialogL10n.t('sec_ive_approved_it')),
            ),
          ],
        );
      },
    );
    return approved == true;
  }

  Future<void> _reset() async {
    if (!_canReset) return;
    setState(() {
      _busy = true;
      _attempted = true;
      _error = null;
    });
    try {
      final key = await widget.security.resetIdentity(
        newPassphrase: _phrase,
        password: _password.text.isEmpty ? null : _password.text,
        approveInBrowser: _approveInBrowser,
      );
      if (!mounted) return;
      _password.clear();
      setState(() {
        _recoveryKey = key;
        _stage = _ResetStage.done;
      });
    } catch (_) {
      if (!mounted) return;
      setState(
        () => _error = ParallaxLocalizations.of(context).t('sec_reset_failed'),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    final error = Theme.of(context).colorScheme.error;
    return PopScope(
      canPop: !_busy && _stage != _ResetStage.done,
      child: Scaffold(
        body: GlowBackdrop(
          palette: p,
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 40),
              children: [
                if (_stage != _ResetStage.done)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      tooltip: l10n.t('common_back'),
                      onPressed: _busy
                          ? null
                          : () => Navigator.maybePop(context),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                  ),
                const SizedBox(height: 16),
                Icon(Icons.restart_alt_rounded, color: error, size: 40),
                const SizedBox(height: 12),
                Eyebrow(l10n.t('sec_digital_identity'), palette: p),
                const SizedBox(height: 6),
                Text(
                  switch (_stage) {
                    _ResetStage.explain => l10n.t('sec_reset_explain_title'),
                    _ResetStage.form => l10n.t('sec_reset_form_title'),
                    _ResetStage.done => l10n.t('sec_reset_done_title'),
                  },
                  style: TextStyle(
                    color: p.foreground,
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 18),
                ...switch (_stage) {
                  _ResetStage.explain => _explain(p, l10n),
                  _ResetStage.form => _form(p, error, l10n),
                  _ResetStage.done => [
                    RecoveryKeyResult(
                      palette: p,
                      recoveryKey: _recoveryKey!,
                      message: l10n.t('sec_reset_done_body'),
                      onDone: () => Navigator.pop(context, true),
                    ),
                  ],
                },
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _explain(AppPalette p, ParallaxLocalizations l10n) => [
    SecurityCard(
      palette: p,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SecurityBullet(
            palette: p,
            icon: Icons.check_circle_outline,
            text: l10n.t('sec_reset_bullet_kept'),
          ),
          SecurityBullet(
            palette: p,
            icon: Icons.history_toggle_off,
            critical: true,
            text: l10n.t('sec_reset_bullet_history'),
          ),
          SecurityBullet(
            palette: p,
            icon: Icons.visibility_outlined,
            critical: true,
            text: l10n.t('sec_reset_bullet_others'),
          ),
          SecurityBullet(
            palette: p,
            icon: Icons.devices_other_outlined,
            critical: true,
            text: l10n.t('sec_reset_bullet_devices'),
          ),
        ],
      ),
    ),
    const SizedBox(height: 16),
    Text(
      l10n.t('sec_reset_explain_note'),
      style: TextStyle(color: p.muted, height: 1.4),
    ),
    const SizedBox(height: 22),
    FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.error,
        foregroundColor: Theme.of(context).colorScheme.onError,
        minimumSize: const Size.fromHeight(52),
      ),
      onPressed: _continue,
      child: Text(l10n.t('common_continue')),
    ),
  ];

  List<Widget> _form(AppPalette p, Color error, ParallaxLocalizations l10n) => [
    if (secureError != null)
      Text(secureError!, style: TextStyle(color: error))
    else if (!secureReady)
      const Center(child: CircularProgressIndicator())
    else ...[
      Text(l10n.t('sec_reset_step_1'), style: TextStyle(color: p.foreground)),
      const SizedBox(height: 12),
      RecoveryPhraseConfirmation(
        phrase: _phrase,
        palette: p,
        enabled: !_busy && !_attempted,
        onReady: (ready) => setState(() => _phraseReady = ready),
      ),
      const SizedBox(height: 20),
      Text(
        l10n.t('sec_reset_step_2', {'word': resetConfirmationWord}),
        style: TextStyle(color: p.foreground),
      ),
      TextField(
        key: const ValueKey('security.resetTyped'),
        controller: _typed,
        enabled: !_busy,
        autocorrect: false,
        enableSuggestions: false,
        textCapitalization: TextCapitalization.characters,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          labelText: l10n.t('sec_type_word_label', {
            'word': resetConfirmationWord,
          }),
        ),
      ),
      const SizedBox(height: 20),
      Text(l10n.t('sec_reset_step_3'), style: TextStyle(color: p.foreground)),
      TextField(
        key: const ValueKey('security.resetPassword'),
        controller: _password,
        enabled: !_busy,
        obscureText: true,
        autocorrect: false,
        enableSuggestions: false,
        decoration: InputDecoration(
          labelText: l10n.t('sec_account_password'),
          helperText: l10n.t('sec_account_password_helper'),
          helperMaxLines: 3,
        ),
      ),
      if (_error != null) ...[
        const SizedBox(height: 14),
        Text(_error!, style: TextStyle(color: error)),
      ],
      const SizedBox(height: 22),
      FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: error,
          foregroundColor: Theme.of(context).colorScheme.onError,
          minimumSize: const Size.fromHeight(52),
        ),
        onPressed: _canReset ? _reset : null,
        icon: const Icon(Icons.restart_alt_rounded),
        label: Text(
          _busy
              ? l10n.t('sec_resetting')
              : l10n.t('sec_reset_digital_identity'),
        ),
      ),
      if (_busy)
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Text(
            l10n.t('sec_reset_in_progress_note'),
            style: TextStyle(color: p.muted),
          ),
        ),
    ],
  ];
}
