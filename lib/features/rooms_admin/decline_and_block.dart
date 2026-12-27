import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import 'admin_ui.dart';
import 'rooms_admin_features.dart';
import 'rooms_admin_models.dart';

/// Element X "Decline and block" for an invitation: decline, optionally
/// block the inviter and optionally report the room. Pops true once the
/// invitation was declined.
class DeclineAndBlockScreen extends StatefulWidget {
  const DeclineAndBlockScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.roomId,
    this.roomName,
  });
  final ChatBackend backend;
  final AppPalette palette;
  final String roomId;
  final String? roomName;

  @override
  State<DeclineAndBlockScreen> createState() => _DeclineAndBlockScreenState();
}

class _DeclineAndBlockScreenState extends State<DeclineAndBlockScreen> {
  late final _owner = BackendSessionOwner(widget.backend);
  late final String? _inviter = roomsAdminFeaturesOf(
    widget.backend,
  )?.inviterOf(widget.roomId);
  final _reason = TextEditingController();
  late bool _block = _inviter != null;
  bool _report = false;
  bool _busy = false;
  bool _reported = false;
  bool _blocked = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _reason.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _owner.release();
    _reason.dispose();
    super.dispose();
  }

  bool get _ready =>
      !_busy &&
      (_block || _report) &&
      (!_report || _reason.text.trim().isNotEmpty);

  Future<void> _decline() async {
    final admin = roomsAdminFeaturesOf(widget.backend);
    if (!_ready || !_owner.isCurrent) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      // Report and block first: they need the invite's state, and a retry
      // after a partial failure skips steps that already succeeded.
      if (_report && !_reported) {
        if (admin == null) throw const ReportRoomUnsupported();
        await admin.reportRoom(widget.roomId, _reason.text.trim());
        _reported = true;
      }
      if (_block && !_blocked && _inviter != null) {
        await admin!.setIgnored(_inviter, true);
        _blocked = true;
      }
      await widget.backend.declineInvite(widget.roomId);
      if (mounted && _owner.isCurrent) Navigator.pop(context, true);
    } on ReportRoomUnsupported {
      if (mounted) {
        final l10n = ParallaxLocalizations.of(context);
        setState(
          () => _error = l10n.t('rooms_admin_report_unsupported_decline_block'),
        );
      }
    } catch (_) {
      if (mounted) {
        final l10n = ParallaxLocalizations.of(context);
        setState(
          () => _error = switch ((_reported, _blocked)) {
            (true, true) => l10n.t(
              'rooms_admin_decline_error_reported_and_blocked',
            ),
            (true, false) => l10n.t('rooms_admin_decline_error_reported'),
            (false, true) => l10n.t('rooms_admin_decline_error_blocked'),
            (false, false) => l10n.t('rooms_admin_decline_error'),
          },
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    return AdminPage(
      palette: p,
      title: l10n.t('rooms_admin_decline_and_block'),
      busy: _busy,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(0, 8, 0, 28),
        children: [
          AdminSection(
            palette: p,
            children: [
              SwitchListTile(
                title: Text(
                  l10n.t('rooms_admin_block_user'),
                  style: TextStyle(color: p.foreground),
                ),
                subtitle: Text(
                  _inviter == null
                      ? l10n.t('rooms_admin_inviter_unknown')
                      : l10n.t('rooms_admin_block_inviter_desc', {
                          'userId': _inviter,
                        }),
                  style: TextStyle(color: p.muted),
                ),
                value: _block,
                onChanged: _busy || _inviter == null
                    ? null
                    : (value) => setState(() => _block = value),
              ),
              SwitchListTile(
                title: Text(
                  l10n.t('rooms_admin_report_room'),
                  style: TextStyle(color: p.foreground),
                ),
                subtitle: Text(
                  l10n.t('rooms_admin_report_room_to_provider'),
                  style: TextStyle(color: p.muted),
                ),
                value: _report,
                onChanged: _busy
                    ? null
                    : (value) => setState(() => _report = value),
              ),
            ],
          ),
          if (_report)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: TextField(
                controller: _reason,
                enabled: !_busy,
                minLines: 2,
                maxLines: 5,
                maxLength: 1000,
                decoration: InputDecoration(
                  labelText: l10n.t('rooms_admin_reason'),
                  hintText: l10n.t('rooms_admin_describe_report_reason'),
                ),
              ),
            ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
              child: Text(_error!, style: TextStyle(color: p.foreground)),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFD7263D),
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(52),
              ),
              onPressed: _ready ? _decline : null,
              child: Text(l10n.t('common_decline')),
            ),
          ),
        ],
      ),
    );
  }
}
