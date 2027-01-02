import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../chat_backend.dart';
import '../../hooks/hook_types.dart';
import '../../l10n/app_localizations.dart';
import '../../messaging_features.dart';
import 'room_media_limit.dart';
import 'video_prep.dart';

/// Round video messages ("video notes", Telegram style). Sent as a standard
/// `m.video` so every client can play it, with a Parallax marker so Parallax
/// renders it as a circular inline note.
const videoNoteMarker = 'net.samrusselltech.parallax.video_note';

bool isVideoNote(Map<String, Object?> content) =>
    content[videoNoteMarker] == true;

/// Records a short video with the system camera and sends it as a video note.
Future<void> recordAndSendVideoNote(
  BuildContext context,
  ChatBackend backend,
  String roomId,
) async {
  final l10n = ParallaxLocalizations.of(context);
  final messenger = ScaffoldMessenger.maybeOf(context);
  try {
    final picked = await ImagePicker().pickVideo(
      source: ImageSource.camera,
      maxDuration: const Duration(seconds: 60),
    );
    if (picked == null) return;
    if (await picked.length() == 0) return;
    final features = backend is MessagingFeatures
        ? backend as MessagingFeatures
        : null;
    if (features == null) return;
    final mimeType = picked.mimeType ?? 'video/mp4';
    final video = await prepareVideoForSending(
      picked,
      mimeType: mimeType,
      maxBytes: roomMediaLimit(backend, roomId, mimeType),
    );
    await features.queueMedia(
      roomId,
      MediaSelection(
        bytes: video.bytes,
        name: video.name.isEmpty ? 'video-note.mp4' : video.name,
        mimeType: video.mimeType,
        durationMs: video.durationMs,
        extraContent: const {videoNoteMarker: true},
      ),
    );
  } on FormatException catch (error) {
    messenger?.showSnackBar(SnackBar(content: Text(error.message)));
  } catch (_) {
    messenger?.showSnackBar(
      SnackBar(content: Text(l10n.t('media_video_note_record_failed'))),
    );
  }
}

/// Composer attachment sheet → "Video note".
List<ComposerAttachmentAction> videoNoteComposerAttachments(
  BuildContext context,
  RoomHookContext ctx,
) {
  if (ctx.room?.invited ?? false) return const [];
  final l10n = ParallaxLocalizations.of(context);
  return [
    ComposerAttachmentAction(
      id: 'media.video-note',
      icon: Icons.videocam_outlined,
      label: l10n.t('media_video_note'),
      onSelected: (context) =>
          recordAndSendVideoNote(context, ctx.backend, ctx.roomId),
    ),
  ];
}
