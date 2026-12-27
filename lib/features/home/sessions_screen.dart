import 'dart:async';

import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import 'home_features.dart';
import 'settings_widgets.dart';

/// This and other sessions (devices): rename, sign out others with password
/// UIA, or hand off to the account provider when authentication is delegated.
class SessionsScreen extends StatefulWidget {
  const SessionsScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.features,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final AccountFeatures features;

  @override
  State<SessionsScreen> createState() => _SessionsScreenState();
}

class _SessionsScreenState extends State<SessionsScreen> {
  late final _owner = BackendSessionOwner(widget.backend);
  List<HomeSession>? _sessions;
  AccountManagement? _management;
  String? _error;
  bool _loading = true;
  bool _busy = false;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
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
    final generation = ++_generation;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final sessions = await widget.features.sessions();
      if (!_current(generation)) return;
      _sessions = sessions;
      _management ??= await widget.features.accountManagement();
    } catch (_) {
      if (mounted && _current(generation)) {
        _error = ParallaxLocalizations.of(
          context,
        ).t('home_sessions_load_error');
      }
    } finally {
      if (_current(generation)) setState(() => _loading = false);
    }
  }

  void _snack(String message) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message)));

  String _lastSeen(ParallaxLocalizations l10n, HomeSession session) {
    final seen = session.lastSeen;
    if (session.current) return l10n.t('home_this_device');
    if (seen == null) return l10n.t('home_sessions_last_activity_unknown');
    final age = DateTime.now().difference(seen);
    if (age.inMinutes < 1) {
      return l10n.t('home_sessions_last_active_just_now');
    }
    if (age.inHours < 1) {
      return l10n.t('home_sessions_last_active_minutes', {
        'count': age.inMinutes,
      });
    }
    if (age.inDays < 1) {
      return l10n.t('home_sessions_last_active_hours', {'count': age.inHours});
    }
    if (age.inDays < 90) {
      return l10n.t('home_sessions_last_active_days', {'count': age.inDays});
    }
    return l10n.t('home_sessions_last_active_inactive');
  }

  Future<void> _rename(HomeSession session) async {
    final controller = TextEditingController(text: session.name ?? '');
    try {
      final name = await showDialog<String>(
        context: context,
        builder: (dialogContext) {
          final l10n = ParallaxLocalizations.of(dialogContext);
          return AlertDialog(
            title: Text(l10n.t('home_sessions_rename_title')),
            content: TextField(
              controller: controller,
              autofocus: true,
              maxLength: 100,
              decoration: InputDecoration(
                labelText: l10n.t('home_sessions_rename_label'),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(l10n.t('common_cancel')),
              ),
              FilledButton(
                onPressed: () =>
                    Navigator.pop(dialogContext, controller.text.trim()),
                child: Text(l10n.t('common_save')),
              ),
            ],
          );
        },
      );
      if (name == null || name.isEmpty || !mounted || !_owner.isCurrent) {
        return;
      }
      setState(() => _busy = true);
      try {
        await widget.features.renameSession(session.id, name);
        if (mounted && _owner.isCurrent) await _load();
      } catch (_) {
        if (mounted && _owner.isCurrent) {
          _snack(
            ParallaxLocalizations.of(context).t('home_sessions_rename_error'),
          );
        }
      } finally {
        if (mounted) setState(() => _busy = false);
      }
    } finally {
      controller.dispose();
    }
  }

  Future<void> _signOut(List<HomeSession> sessions) async {
    if (sessions.isEmpty || _busy || !_owner.isCurrent) return;
    final management = _management;
    if (management?.delegated ?? false) {
      final url = sessions.length == 1
          ? management!.sessionEndUrl(sessions.single.id)
          : management!.url;
      if (url != null) await openExternalLink(context, url);
      return;
    }
    final single = sessions.length == 1;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(
            single
                ? l10n.t('home_sessions_sign_out_one_title', {
                    'name': sessions.single.label,
                  })
                : l10n.t('home_sessions_sign_out_others_title'),
          ),
          content: Text(
            single
                ? l10n.t('home_sessions_sign_out_one_body')
                : l10n.t('home_sessions_sign_out_others_body', {
                    'count': sessions.length,
                  }),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l10n.t('common_cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l10n.t('signOut')),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted || !_owner.isCurrent) return;
    final l10n = ParallaxLocalizations.of(context);
    final ids = [for (final session in sessions) session.id];
    setState(() => _busy = true);
    try {
      try {
        await widget.features.signOutSessions(ids);
      } on PasswordRequired {
        if (!mounted || !_owner.isCurrent) return;
        final password = await askAccountPassword(
          context,
          title: l10n.t('home_sessions_confirm_password_title'),
          message: l10n.t('home_sessions_confirm_password_body'),
          action: l10n.t('signOut'),
        );
        if (password == null || !mounted || !_owner.isCurrent) return;
        await widget.features.signOutSessions(ids, password: password);
      }
      if (mounted && _owner.isCurrent) {
        _snack(
          single
              ? l10n.t('home_sessions_signed_out_one')
              : l10n.t('home_sessions_signed_out_others'),
        );
        await _load();
      }
    } on UnsupportedAuthentication {
      if (mounted && _owner.isCurrent) {
        _snack(l10n.t('home_sessions_unsupported_auth'));
      }
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        _snack(l10n.t('home_sessions_sign_out_error'));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Widget _tile(ParallaxLocalizations l10n, HomeSession session) => ListTile(
    key: ValueKey('session-${session.id}'),
    leading: Icon(
      session.current ? Icons.smartphone_rounded : Icons.devices_other_rounded,
    ),
    title: Text(session.label, maxLines: 1, overflow: TextOverflow.ellipsis),
    subtitle: Text(
      [
        _lastSeen(l10n, session),
        session.id,
        if (session.verified == true) l10n.t('home_sessions_verified'),
        if (session.verified == false) l10n.t('home_sessions_not_verified'),
      ].join(' · '),
    ),
    trailing: PopupMenuButton<String>(
      tooltip: l10n.t('home_sessions_options_tooltip'),
      enabled: !_busy,
      onSelected: (choice) =>
          choice == 'rename' ? _rename(session) : _signOut([session]),
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'rename',
          child: Text(l10n.t('home_sessions_rename')),
        ),
        if (!session.current)
          PopupMenuItem(value: 'signout', child: Text(l10n.t('signOut'))),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    final sessions = _sessions;
    final current = sessions?.where((s) => s.current).toList() ?? const [];
    final others = sessions?.where((s) => !s.current).toList() ?? const [];
    return SettingsPage(
      palette: p,
      eyebrow: l10n.t('account'),
      title: l10n.t('home_sessions_title'),
      trailing: IconButton(
        tooltip: l10n.t('home_sessions_refresh_tooltip'),
        onPressed: _loading ? null : _load,
        icon: const Icon(Icons.refresh_rounded),
      ),
      children: [
        if (_loading && sessions == null)
          const Center(child: CircularProgressIndicator())
        else if (sessions == null)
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
          SettingsGroup(
            palette: p,
            title: l10n.t('home_sessions_current_section'),
            children: [for (final session in current) _tile(l10n, session)],
          ),
          SettingsGroup(
            palette: p,
            title: l10n.t('home_sessions_other_section'),
            footer: (_management?.delegated ?? false)
                ? l10n.t('home_sessions_delegated_footer')
                : l10n.t('home_sessions_other_footer'),
            children: [
              if (others.isEmpty)
                ListTile(title: Text(l10n.t('home_sessions_no_others')))
              else
                for (final session in others) _tile(l10n, session),
            ],
          ),
          if (others.length > 1)
            OutlinedButton.icon(
              onPressed: _busy ? null : () => _signOut(others),
              icon: const Icon(Icons.logout_rounded),
              label: Text(l10n.t('home_sessions_sign_out_all_others')),
            ),
        ],
      ],
    );
  }
}
