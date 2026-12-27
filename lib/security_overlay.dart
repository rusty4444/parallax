import 'package:flutter/material.dart';

import 'chat_backend.dart';
import 'l10n/app_localizations.dart';

/// Keeps incoming verification and send-time trust decisions visible on any route.
class SecurityOverlay extends StatelessWidget {
  const SecurityOverlay({
    super.key,
    required this.backend,
    required this.child,
  });

  final ChatBackend backend;
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: backend,
    builder: (context, _) {
      final verification = backend.verification;
      final trust = backend.trustWarning;
      if (verification == null && trust == null) return child;
      return PopScope(
        canPop: false,
        child: Stack(
          children: [
            child,
            Positioned.fill(
              child: ColoredBox(
                color: Colors.black87,
                child: SafeArea(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: verification != null
                            ? _VerificationCard(
                                key: ValueKey(verification.id),
                                backend: backend,
                                details: verification,
                              )
                            : _TrustCard(backend: backend, warning: trust!),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _VerificationCard extends StatefulWidget {
  const _VerificationCard({
    super.key,
    required this.backend,
    required this.details,
  });

  final ChatBackend backend;
  final VerificationDetails details;

  @override
  State<_VerificationCard> createState() => _VerificationCardState();
}

class _VerificationCardState extends State<_VerificationCard> {
  final _secret = TextEditingController();
  bool _showNumbers = false;
  String? _localError;

  @override
  void dispose() {
    _secret.clear();
    _secret.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _localError = null);
    try {
      await action();
    } catch (_) {
      if (mounted) {
        setState(
          () => _localError = ParallaxLocalizations.of(
            context,
          ).t('security_overlay_step_failed'),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final details = widget.details;
    final busy = details.busy;
    final stage = details.stage;
    final useNumbers = _showNumbers || details.emojis.isEmpty;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.t('security_overlay_verify_identity'),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            SelectableText(
              details.userId,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            if (details.deviceId != null && details.deviceId != '*')
              SelectableText(
                l10n.t('security_overlay_device_id', {'id': details.deviceId}),
              ),
            const SizedBox(height: 18),
            switch (stage) {
              VerificationStage.accept => Text(
                l10n.t('security_overlay_stage_accept'),
              ),
              VerificationStage.waiting => Text(
                l10n.t('security_overlay_stage_waiting'),
              ),
              VerificationStage.choose => Text(
                l10n.t('security_overlay_stage_choose'),
              ),
              VerificationStage.compare => _comparison(
                l10n,
                details,
                useNumbers,
              ),
              VerificationStage.secret => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.t('security_overlay_stage_secret')),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _secret,
                    onChanged: (_) => setState(() {}),
                    obscureText: true,
                    autocorrect: false,
                    enableSuggestions: false,
                    decoration: InputDecoration(
                      labelText: l10n.t('security_recovery_key_or_passphrase'),
                    ),
                  ),
                ],
              ),
              VerificationStage.done => Text(
                details.secretSkipped
                    ? l10n.t('security_overlay_stage_done_skipped')
                    : l10n.t('security_overlay_stage_done'),
              ),
              VerificationStage.error => Text(
                details.error == null
                    ? l10n.t('security_overlay_stage_error')
                    : l10n.t('security_overlay_stage_error_detail', {
                        'error': details.error,
                      }),
              ),
            },
            if (_localError != null ||
                (stage != VerificationStage.error &&
                    details.error != null)) ...[
              const SizedBox(height: 10),
              Text(
                _localError ?? details.error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            if (busy) ...[
              const SizedBox(height: 16),
              const Center(child: CircularProgressIndicator()),
            ],
            const SizedBox(height: 18),
            if (stage == VerificationStage.accept)
              FilledButton(
                onPressed: busy
                    ? null
                    : () => _run(widget.backend.acceptVerification),
                child: Text(l10n.t('security_overlay_accept_request')),
              ),
            if (stage == VerificationStage.choose)
              FilledButton(
                onPressed: busy
                    ? null
                    : () => _run(widget.backend.chooseEmojiVerification),
                child: Text(l10n.t('security_overlay_compare_button')),
              ),
            if (stage == VerificationStage.compare &&
                (details.emojis.length == 7 ||
                    details.numbers.length == 3)) ...[
              FilledButton(
                onPressed: busy
                    ? null
                    : () => _run(
                        () => widget.backend.confirmVerification(matches: true),
                      ),
                child: Text(l10n.t('security_overlay_match')),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: busy
                    ? null
                    : () => _run(
                        () =>
                            widget.backend.confirmVerification(matches: false),
                      ),
                child: Text(l10n.t('security_overlay_no_match')),
              ),
            ],
            if (stage == VerificationStage.secret) ...[
              FilledButton(
                onPressed: busy || _secret.text.isEmpty
                    ? null
                    : () => _run(() async {
                        await widget.backend.unlockVerification(_secret.text);
                        _secret.clear();
                      }),
                child: Text(l10n.t('security_overlay_unlock_sign')),
              ),
              TextButton(
                onPressed: busy
                    ? null
                    : () => _run(widget.backend.skipVerificationSigning),
                child: Text(l10n.t('security_overlay_skip_signing')),
              ),
            ],
            if (stage == VerificationStage.done ||
                stage == VerificationStage.error)
              FilledButton(
                onPressed: busy
                    ? null
                    : () => _run(widget.backend.cancelVerification),
                child: Text(l10n.t('common_close')),
              )
            else
              TextButton(
                onPressed: busy
                    ? null
                    : () => _run(widget.backend.cancelVerification),
                child: Text(l10n.t('security_overlay_cancel_verification')),
              ),
          ],
        ),
      ),
    );
  }

  Widget _comparison(
    ParallaxLocalizations l10n,
    VerificationDetails details,
    bool useNumbers,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(l10n.t('security_overlay_compare_instructions')),
      const SizedBox(height: 16),
      if (useNumbers && details.numbers.length == 3)
        SelectableText(
          details.numbers.join('  '),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
        )
      else if (!useNumbers && details.emojis.length == 7)
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final emoji in details.emojis)
              SizedBox(
                width: 78,
                child: Column(
                  children: [
                    Text(emoji.symbol, style: const TextStyle(fontSize: 30)),
                    Text(
                      emoji.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ],
                ),
              ),
          ],
        )
      else
        Text(l10n.t('security_overlay_no_code')),
      if (details.emojis.length == 7 && details.numbers.length == 3)
        TextButton(
          onPressed: () => setState(() => _showNumbers = !_showNumbers),
          child: Text(
            useNumbers
                ? l10n.t('security_overlay_show_emoji')
                : l10n.t('security_overlay_show_numbers'),
          ),
        ),
    ],
  );
}

class _TrustCard extends StatelessWidget {
  const _TrustCard({required this.backend, required this.warning});

  final ChatBackend backend;
  final TrustWarning warning;

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.t('security_overlay_unverified_recipients'),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 6),
            SelectableText(
              l10n.t('security_overlay_room_id', {'roomId': warning.roomId}),
            ),
            const SizedBox(height: 10),
            Text(l10n.t('security_overlay_unverified_body')),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 230),
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final recipient in warning.recipients)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(recipient.userId),
                      subtitle: SelectableText(
                        recipient.masterKey ??
                            l10n.t('security_overlay_no_master_key'),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: () => backend.respondToTrustWarning(false),
              child: Text(l10n.t('security_overlay_do_not_send')),
            ),
            TextButton(
              onPressed: () => backend.respondToTrustWarning(true),
              child: Text(l10n.t('security_overlay_send_without_verification')),
            ),
          ],
        ),
      ),
    );
  }
}
