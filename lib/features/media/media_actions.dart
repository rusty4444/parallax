import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../app_temporary_directory.dart';
import '../../attachment_picker.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import '../../media_player_owner.dart';
import '../../room_events.dart';
import 'media_content.dart';
import 'media_features.dart';

/// Hands a private temporary file to the platform share sheet. Completes when
/// the platform has taken the file (share_plus copies it into its own share
/// cache on Android), after which the caller deletes its copy.
typedef MediaSharePresenter =
    Future<void> Function(String path, String mimeType, String name);

Future<void> _systemShare(String path, String mimeType, String name) async {
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(path, mimeType: mimeType, name: name)],
    ),
  );
}

/// Overridable in tests; production uses share_plus.
@visibleForTesting
MediaSharePresenter debugMediaSharePresenter = _systemShare;

/// Overridable in tests; production uses the app cache directory.
@visibleForTesting
Future<Directory> Function() debugShareTemporaryRoot = appTemporaryDirectory;

/// Loader for one media event: the live timeline when the room is open (its
/// cached event), falling back to the module's history-capable loader for
/// events outside the loaded timeline (for example, the media gallery).
MediaLoader mediaLoaderFor(ChatBackend backend, String roomId, String eventId) {
  final features = mediaFeaturesOf(backend);
  if (features == null) return () => backend.loadAttachment(roomId, eventId);
  return () async {
    var active = false;
    try {
      active = backend.activeRoomId == roomId;
    } catch (_) {
      // Minimal backends may not track an active room.
    }
    if (active) {
      try {
        return await backend.loadAttachment(roomId, eventId);
      } catch (_) {
        // Not in the loaded timeline: fetch it directly below.
      }
    }
    return features.loadOriginal(roomId, eventId);
  };
}

/// Downloads, decrypts and shares one attachment. The decrypted copy lives in
/// a unique private directory that is deleted once sharing returns or fails.
Future<void> shareMedia(
  BuildContext context, {
  required ChatBackend backend,
  required MediaLoader loader,
}) async {
  final l10n = ParallaxLocalizations.of(context);
  final owner = BackendSessionOwner(backend);
  final messenger = ScaffoldMessenger.maybeOf(context);
  Directory? directory;
  try {
    messenger?.showSnackBar(
      SnackBar(
        content: Text(l10n.t('media_preparing_to_share')),
        duration: const Duration(seconds: 2),
      ),
    );
    final file = await loader();
    if (!owner.isCurrent) return;
    final root = await debugShareTemporaryRoot();
    directory = await root.createTemp('parallax-share-');
    final name = safeAttachmentName(file.name);
    final path = '${directory.path}/$name';
    await File(path).writeAsBytes(file.bytes, flush: true);
    if (!owner.isCurrent) return;
    await debugMediaSharePresenter(path, file.mimeType, name);
  } catch (_) {
    if (owner.isCurrent) {
      messenger?.showSnackBar(
        SnackBar(content: Text(l10n.t('media_share_failed'))),
      );
    }
  } finally {
    owner.release();
    try {
      await directory?.delete(recursive: true);
    } catch (_) {
      // Cache cleanup is best effort; the directory is app-private.
    }
  }
}

/// Element X "Delete file?" confirmation.
Future<bool> confirmDeleteMedia(BuildContext context) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final dialogL10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(dialogL10n.t('media_delete_file_title')),
          content: Text(dialogL10n.t('media_delete_file_body')),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(dialogL10n.t('common_cancel')),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(dialogL10n.t('common_delete')),
            ),
          ],
        );
      },
    ) ==
    true;

/// Redacts one of the user's media events via the module's guarded path.
Future<void> deleteMediaEvent(
  ChatBackend backend,
  String roomId,
  String eventId,
) {
  final features = mediaFeaturesOf(backend);
  if (features != null) return features.deleteMedia(roomId, eventId);
  if (backend is RoomEventFeatures) {
    return (backend as RoomEventFeatures).redactEvent(roomId, eventId);
  }
  return backend.redactMessage(roomId, eventId);
}

String localizedMediaMonth(ParallaxLocalizations l10n, int month) =>
    switch (month) {
      1 => l10n.t('media_month_1'),
      2 => l10n.t('media_month_2'),
      3 => l10n.t('media_month_3'),
      4 => l10n.t('media_month_4'),
      5 => l10n.t('media_month_5'),
      6 => l10n.t('media_month_6'),
      7 => l10n.t('media_month_7'),
      8 => l10n.t('media_month_8'),
      9 => l10n.t('media_month_9'),
      10 => l10n.t('media_month_10'),
      11 => l10n.t('media_month_11'),
      _ => l10n.t('media_month_12'),
    };

String _date(ParallaxLocalizations l10n, DateTime time) {
  final local = time.toLocal();
  final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final minute = local.minute.toString().padLeft(2, '0');
  final period = local.hour < 12 ? l10n.t('media_am') : l10n.t('media_pm');
  return l10n.t('media_uploaded_date_format', {
    'day': local.day,
    'month': localizedMediaMonth(l10n, local.month),
    'year': local.year,
    'hour': hour,
    'minute': minute,
    'period': period,
  });
}

/// Element X "File info": name, uploader, date, format and size.
Future<void> showMediaInfo(BuildContext context, ChatEntry entry) {
  final l10n = ParallaxLocalizations.of(context);
  final info = MediaInfo.fromEntry(entry);
  final rows = <(String, String)>[
    (l10n.t('media_info_name'), info.name),
    (l10n.t('media_info_uploaded_by'), entry.senderLabel),
    (l10n.t('media_info_uploaded_on'), _date(l10n, entry.time)),
    if (info.mimeType != null) (l10n.t('media_info_format'), info.mimeType!),
    if (info.size != null)
      (l10n.t('media_info_size'), formatFileSize(info.size!)),
    if (info.width != null && info.height != null)
      (l10n.t('media_info_dimensions'), '${info.width} × ${info.height}'),
    if (info.duration != null)
      (l10n.t('media_info_duration'), formatMediaDuration(info.duration!)),
    if (info.caption != null) (l10n.t('media_info_caption'), info.caption!),
  ];
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      final sheetL10n = ParallaxLocalizations.of(sheetContext);
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 0, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                sheetL10n.t('media_file_info'),
                style: Theme.of(sheetContext).textTheme.titleLarge,
              ),
              const SizedBox(height: 14),
              for (final (label, value) in rows) ...[
                Text(
                  label,
                  style: Theme.of(sheetContext).textTheme.labelMedium?.copyWith(
                    color: Theme.of(sheetContext).colorScheme.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                SelectableText(value),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      );
    },
  );
}
