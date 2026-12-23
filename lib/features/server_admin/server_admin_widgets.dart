// Shared UI widgets and helpers for the Server management screens.
//
// Built on top of Parallax's existing admin components (`AdminPage`,
// `AdminSection`, `AdminTile`, `AdminBadge`, `PersonAvatar`, `confirmAction`,
// `showAdminMessage`, `AdminPlaceholder`) and [AppPalette]. All layouts are
// designed to avoid horizontal overflow at 320dp width with 2.0 text scale.
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../secure_window.dart';
import '../rooms_admin/admin_ui.dart';
import 'server_admin_models.dart';

// ---------------------------------------------------------------------------
// Formatting helpers
// ---------------------------------------------------------------------------

String formatAdminBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) {
    return '${(bytes / 1024).toStringAsFixed(1)} KiB';
  }
  if (bytes < 1024 * 1024 * 1024) {
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MiB';
  }
  return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GiB';
}

String formatAdminTimestamp(int? epochMs) {
  if (epochMs == null || epochMs <= 0) return '—';
  final dt = DateTime.fromMillisecondsSinceEpoch(epochMs).toLocal();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${dt.year}-${two(dt.month)}-${two(dt.day)} '
      '${two(dt.hour)}:${two(dt.minute)}';
}

String formatAdminDurationMs(int ms) {
  if (ms <= 0) return '0s';
  final secs = (ms / 1000).round();
  if (secs < 60) return '${secs}s';
  final mins = secs ~/ 60;
  if (mins < 60) return '${mins}m ${secs % 60}s';
  final hours = mins ~/ 60;
  if (hours < 24) return '${hours}h ${mins % 60}m';
  final days = hours ~/ 24;
  return '${days}d ${hours % 24}h';
}

String prettyJson(Object? data) {
  try {
    return const JsonEncoder.withIndent('  ').convert(data);
  } catch (_) {
    return data.toString();
  }
}

String errorMessageOf(Object error) {
  if (error is ServerAdminException) return error.displayMessage;
  return error.toString();
}

Future<void> copyToClipboard(
  BuildContext context,
  String text, {
  String label = 'Copied to clipboard.',
}) async {
  await Clipboard.setData(ClipboardData(text: text));
  if (context.mounted) showAdminMessage(context, label);
}

// ---------------------------------------------------------------------------
// Typed confirmation dialog for irreversible actions
// ---------------------------------------------------------------------------

/// Prompts the administrator to type [expectedText] verbatim before enabling
/// the destructive confirm button.
Future<bool> confirmTypedAction(
  BuildContext context, {
  required String title,
  required String message,
  required String expectedText,
  required String confirmLabel,
  String? inputHint,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (_) => _TypedConfirmDialog(
      title: title,
      message: message,
      expectedText: expectedText,
      confirmLabel: confirmLabel,
      inputHint: inputHint ?? 'Type $expectedText to confirm',
    ),
  );
  return result == true;
}

class _TypedConfirmDialog extends StatefulWidget {
  const _TypedConfirmDialog({
    required this.title,
    required this.message,
    required this.expectedText,
    required this.confirmLabel,
    required this.inputHint,
  });

  final String title;
  final String message;
  final String expectedText;
  final String confirmLabel;
  final String inputHint;

  @override
  State<_TypedConfirmDialog> createState() => _TypedConfirmDialogState();
}

class _TypedConfirmDialogState extends State<_TypedConfirmDialog> {
  final _controller = TextEditingController();
  bool _matches = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
  }

  void _onChanged() {
    final next = _controller.text.trim() == widget.expectedText;
    if (next != _matches) setState(() => _matches = next);
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.message),
          const SizedBox(height: 12),
          Text(
            'Type "${widget.expectedText}" below to continue:',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _controller,
            autofocus: true,
            decoration: InputDecoration(
              hintText: widget.inputHint,
              border: const OutlineInputBorder(),
            ),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context, false),
        child: const Text('Cancel'),
      ),
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFD7263D),
          foregroundColor: Colors.white,
        ),
        onPressed: _matches ? () => Navigator.pop(context, true) : null,
        child: Text(widget.confirmLabel),
      ),
    ],
  );
}

// ---------------------------------------------------------------------------
// Secure one-time secret dialog (e.g. Login as user access token)
// ---------------------------------------------------------------------------

Future<void> showSecretOnceDialog(
  BuildContext context, {
  required String title,
  required String warning,
  required String secret,
  Future<void> Function(bool enabled)? setSecureWindow,
}) async {
  final setSecure = setSecureWindow ?? SecureWindow.setEnabled;
  var protected = false;
  try {
    await setSecure(true);
    protected = true;
  } catch (_) {
    // Non-Android / desktop platforms may not implement the secure channel.
  }
  if (!context.mounted) {
    if (protected) {
      try {
        await setSecure(false);
      } catch (_) {}
    }
    return;
  }
  try {
    final route = DialogRoute<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(warning),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(
                    dialogContext,
                  ).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SelectableText(
                  secret,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () => copyToClipboard(
              dialogContext,
              secret,
              label: 'Access token copied to clipboard.',
            ),
            icon: const Icon(Icons.copy_rounded, size: 18),
            label: const Text('Copy token'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Done'),
          ),
        ],
      ),
    );
    await Navigator.of(context).push(route);
    await route.completed;
  } finally {
    if (protected) {
      try {
        await setSecure(false);
      } catch (_) {}
    }
  }
}

// ---------------------------------------------------------------------------
// Copyable IDs, status chips, role badges, JSON viewer, errors
// ---------------------------------------------------------------------------

/// Displays a potentially long Matrix ID (`@user:example.org`,
/// `!room:example.org`, `$event`) with wrapping or ellipsis and copy on
/// long-press.
class CopyableIdText extends StatelessWidget {
  const CopyableIdText(
    this.text, {
    super.key,
    this.style,
    this.maxLines,
    this.copyLabel = 'Copied ID to clipboard.',
  });

  final String text;
  final TextStyle? style;
  final int? maxLines;
  final String copyLabel;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onLongPress: () => copyToClipboard(context, text, label: copyLabel),
    child: Tooltip(
      message: 'Long-press to copy',
      child: Text(
        text,
        maxLines: maxLines,
        overflow: maxLines == null ? null : TextOverflow.ellipsis,
        softWrap: true,
        style: style,
      ),
    ),
  );
}

class AdminStatusChip extends StatelessWidget {
  const AdminStatusChip({
    super.key,
    required this.palette,
    required this.label,
    this.icon,
    this.color,
  });

  final AppPalette palette;
  final String label;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? palette.secondary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: tint.withValues(alpha: 0.16),
        border: Border.all(color: tint.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: tint),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: palette.foreground,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Avatar with a Ketesa-style role badge (You, System, Admin, Federated, Bot,
/// Support, Regular).
class UserBadgeAvatar extends StatelessWidget {
  const UserBadgeAvatar({
    super.key,
    required this.backend,
    required this.palette,
    required this.userId,
    required this.displayName,
    required this.badge,
    this.avatarUrl,
    this.size = 42,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final String userId;
  final String displayName;
  final UserRoleBadge badge;
  final String? avatarUrl;
  final double size;

  static IconData _iconFor(UserRoleKind kind) => switch (kind) {
    UserRoleKind.you => Icons.auto_awesome_rounded,
    UserRoleKind.systemManaged => Icons.shield_rounded,
    UserRoleKind.admin => Icons.workspace_premium_rounded,
    UserRoleKind.federated => Icons.public_rounded,
    UserRoleKind.bot => Icons.smart_toy_rounded,
    UserRoleKind.support => Icons.support_agent_rounded,
    UserRoleKind.regular => Icons.person_rounded,
  };

  Color _colorFor(UserRoleKind kind) => switch (kind) {
    UserRoleKind.you => palette.accent,
    UserRoleKind.systemManaged => const Color(0xFF4C8BF5),
    UserRoleKind.admin => const Color(0xFFFFB238),
    UserRoleKind.federated => const Color(0xFF2EC4B6),
    UserRoleKind.bot => const Color(0xFF9B72CF),
    UserRoleKind.support => const Color(0xFF4CAF50),
    UserRoleKind.regular => palette.muted,
  };

  @override
  Widget build(BuildContext context) {
    final uri = avatarUrl == null || avatarUrl!.isEmpty
        ? null
        : Uri.tryParse(avatarUrl!);
    final badgeColor = _colorFor(badge.kind);
    return Tooltip(
      message: badge.tooltip,
      child: SizedBox(
        width: size + 4,
        height: size + 4,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            PersonAvatar(
              backend: backend,
              palette: palette,
              name: displayName.isEmpty ? userId : displayName,
              url: uri,
              size: size,
            ),
            if (badge.kind != UserRoleKind.regular)
              Positioned(
                right: -2,
                bottom: -2,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: palette.background,
                    shape: BoxShape.circle,
                    border: Border.all(color: badgeColor, width: 1.5),
                  ),
                  child: Icon(
                    _iconFor(badge.kind),
                    size: 11,
                    color: badgeColor,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Read-only JSON inspector card with copy button.
class JsonViewerCard extends StatelessWidget {
  const JsonViewerCard({
    super.key,
    required this.palette,
    required this.data,
    this.title,
  });

  final AppPalette palette;
  final Object? data;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final formatted = prettyJson(data);
    return AdminSection(
      palette: palette,
      title: title,
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'JSON',
                      style: TextStyle(
                        color: palette.muted,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => copyToClipboard(
                      context,
                      formatted,
                      label: 'JSON copied to clipboard.',
                    ),
                    icon: const Icon(Icons.copy_rounded, size: 16),
                    label: const Text('Copy'),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: palette.raised.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: palette.stroke),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SelectableText(
                    formatted,
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                      color: palette.foreground,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Opens a full-screen dialog/sheet displaying pretty-printed JSON.
Future<void> showJsonViewerDialog(
  BuildContext context, {
  required AppPalette palette,
  required String title,
  required Object? data,
}) {
  final formatted = prettyJson(data);
  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: SelectableText(
            formatted,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
          ),
        ),
      ),
      actions: [
        TextButton.icon(
          onPressed: () => copyToClipboard(
            dialogContext,
            formatted,
            label: 'JSON copied to clipboard.',
          ),
          icon: const Icon(Icons.copy_rounded, size: 16),
          label: const Text('Copy'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Close'),
        ),
      ],
    ),
  );
}

class ServerAdminErrorView extends StatelessWidget {
  const ServerAdminErrorView({
    super.key,
    required this.palette,
    required this.error,
    this.onRetry,
  });

  final AppPalette palette;
  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final ex = error is ServerAdminException
        ? error as ServerAdminException
        : null;
    final title = ex?.isUnauthorized == true
        ? 'Not a server administrator'
        : ex?.isUnsupported == true
        ? 'Not supported by this server'
        : 'Couldn’t load data';
    final icon = ex?.isUnauthorized == true
        ? Icons.lock_outline_rounded
        : ex?.isUnsupported == true
        ? Icons.block_rounded
        : Icons.error_outline_rounded;
    return AdminPlaceholder(
      palette: palette,
      icon: icon,
      title: title,
      message: errorMessageOf(error),
      onRetry: ex?.isUnsupported == true ? null : onRetry,
    );
  }
}

/// Prompts for a date and time, returning epoch milliseconds or null if cancelled.
Future<int?> pickDateTimeMs(BuildContext context, {DateTime? initial}) async {
  final now = DateTime.now();
  final base = initial ?? now;
  final date = await showDatePicker(
    context: context,
    initialDate: base,
    firstDate: DateTime(2014),
    lastDate: DateTime(now.year + 20),
  );
  if (date == null || !context.mounted) return null;
  final time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.fromDateTime(base),
  );
  if (time == null) return null;
  return DateTime(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
  ).millisecondsSinceEpoch;
}

/// Prompts for a server notice message body. Returns null when cancelled.
Future<String?> askServerNoticeBody(
  BuildContext context, {
  required String recipientSummary,
}) => askReason(
  context,
  title: 'Send server notice',
  message: 'Send a one-way administrative notice to $recipientSummary.',
  confirm: 'Send',
  label: 'Notice message',
  destructive: false,
  maxLength: 2000,
);
