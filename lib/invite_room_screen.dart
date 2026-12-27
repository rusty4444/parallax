import 'dart:async';

import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'chat_backend.dart';
import 'feature_settings_scope.dart';
import 'l10n/app_localizations.dart';

/// The room you were invited to, before you join it. Accept joins and opens
/// the chat; Reject declines and leaves.
class InviteRoomScreen extends StatefulWidget {
  const InviteRoomScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.roomId,
    this.embedded = false,
    this.onAccepted,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final String roomId;

  /// Shown in the tablet detail pane, which has no route to pop.
  final bool embedded;

  /// Replaces this route with the joined room. Null in the detail pane,
  /// which rebuilds itself once the invite is accepted.
  final void Function(BuildContext context)? onAccepted;

  @override
  State<InviteRoomScreen> createState() => _InviteRoomScreenState();
}

class _InviteRoomScreenState extends State<InviteRoomScreen> {
  late final _owner = BackendSessionOwner(widget.backend);
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    widget.backend.addListener(_changed);
  }

  @override
  void dispose() {
    widget.backend.removeListener(_changed);
    _owner.release();
    super.dispose();
  }

  void _changed() {
    if (mounted && _owner.isCurrent) setState(() {});
  }

  ChatRoom? get _room {
    for (final room in widget.backend.rooms) {
      if (room.id == widget.roomId) return room;
    }
    return null;
  }

  Future<void> _accept() async {
    if (_busy || !_owner.isCurrent) return;
    setState(() => _busy = true);
    try {
      await widget.backend.acceptInvite(widget.roomId);
      if (!mounted || !_owner.isCurrent || widget.embedded) return;
      widget.onAccepted?.call(context);
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        _showError(ParallaxLocalizations.of(context).t('invite_accept_failed'));
      }
    } finally {
      if (mounted && _owner.isCurrent) setState(() => _busy = false);
    }
  }

  Future<void> _reject() async {
    if (_busy || !_owner.isCurrent) return;
    setState(() => _busy = true);
    try {
      await widget.backend.declineInvite(widget.roomId);
      if (!mounted || !_owner.isCurrent || widget.embedded) return;
      Navigator.of(context).pop();
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        _showError(ParallaxLocalizations.of(context).t('invite_reject_failed'));
      }
    } finally {
      if (mounted && _owner.isCurrent) setState(() => _busy = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final l10n = ParallaxLocalizations.of(context);
    final room = _room;
    final invited = room != null && room.invited;
    final body = Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mail_outline_rounded, size: 48, color: p.secondary),
            const SizedBox(height: 16),
            Text(
              room?.name ?? l10n.t('invite_default_title'),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: p.foreground,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              invited
                  ? (room.isDirect
                        ? l10n.t('invite_direct_subtitle')
                        : l10n.t('invite_room_subtitle'))
                  : l10n.t('invite_unavailable'),
              textAlign: TextAlign.center,
              style: TextStyle(color: p.muted, fontSize: 15),
            ),
            if (invited) ...[
              const SizedBox(height: 28),
              OverflowBar(
                alignment: MainAxisAlignment.center,
                spacing: 12,
                overflowSpacing: 8,
                children: [
                  OutlinedButton(
                    key: const ValueKey('invite.reject'),
                    onPressed: _busy ? null : () => unawaited(_reject()),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: p.foreground,
                      side: BorderSide(color: p.stroke),
                    ),
                    child: Text(l10n.t('common_reject')),
                  ),
                  FilledButton(
                    key: const ValueKey('invite.accept'),
                    onPressed: _busy ? null : () => unawaited(_accept()),
                    child: Text(l10n.t('common_accept')),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
    if (widget.embedded) {
      return Material(
        color: p.background,
        child: SafeArea(child: body),
      );
    }
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(
        backgroundColor: p.background,
        title: Text(room?.name ?? l10n.t('invite_default_title')),
      ),
      body: body,
    );
  }
}
