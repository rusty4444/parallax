import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'chat_backend.dart';
import 'features/media/media_limits.dart';
import 'l10n/app_localizations.dart';

String safeAttachmentName(String raw) {
  final name = raw
      .replaceAll(RegExp(r'[\\/\x00-\x1F:*?"<>|]'), '_')
      .replaceFirst(RegExp(r'^\.+'), '')
      .trim();
  if (name.isEmpty) return 'attachment';
  return name.length > 120 ? name.substring(0, 120) : name;
}

Future<void> pickAndSendAttachment(
  BuildContext context,
  ChatBackend backend,
  String roomId,
) async {
  if (backend.isRoomSending(roomId)) return;
  final l10n = ParallaxLocalizations.of(context);
  try {
    final file = await FilePicker.pickFile(type: FileType.any);
    if (file == null || !context.mounted) return;
    final length = await file.length();
    if (length == null || length <= 0 || length > maxAttachmentBytes) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.t('room_media_file_too_large'))),
        );
      }
      return;
    }
    if (!context.mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final dialogL10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(dialogL10n.t('room_media_send_file_title')),
          content: Text(
            file.name,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(dialogL10n.t('common_cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(dialogL10n.t('room_media_send_file_action')),
            ),
          ],
        );
      },
    );
    if (confirmed == true && context.mounted) {
      await backend.sendAttachment(roomId, file.xFile);
    }
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.t('room_media_file_upload_failed'))),
      );
    }
  }
}

/// Saves an attachment through the system file picker. [loader] overrides the
/// active-timeline download (for example, gallery items from older history).
Future<bool> saveAttachment(
  BuildContext context,
  ChatBackend backend,
  String roomId,
  String eventId, {
  Future<DownloadedAttachment> Function()? loader,
}) async {
  final l10n = ParallaxLocalizations.of(context);
  try {
    final file =
        await (loader?.call() ?? backend.loadAttachment(roomId, eventId));
    if (!context.mounted) return false;
    final saved = await FilePicker.saveFile(
      fileName: safeAttachmentName(file.name),
      bytes: file.bytes,
      mimeType: file.mimeType,
    );
    if (!context.mounted) return false;
    if (saved == null) return false;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.t('room_media_file_saved'))));
    return true;
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.t('room_media_could_not_save_attachment'))),
      );
    }
    return false;
  }
}
