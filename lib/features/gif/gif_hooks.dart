// GIF sharing through the existing guarded media-send pipeline, using the
// bundled animated-emoji catalogue (no network, no provider, no API key).
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../feature_settings_scope.dart';
import '../../hooks/hook_types.dart';
import '../../l10n/app_localizations.dart';
import '../../messaging_features.dart';
import 'gif_catalog.dart';
import 'gif_picker.dart';

/// Animated-emoji button on the compose bar, beside the microphone. Opens the
/// bundled animated-emoji catalogue; no attachment-sheet entry.
List<ComposerAttachmentAction> gifComposerTrailing(
  BuildContext context,
  RoomHookContext ctx,
) {
  final l10n = ParallaxLocalizations.of(context);
  return [
    ComposerAttachmentAction(
      id: 'animated-emoji',
      icon: Icons.movie_outlined,
      label: l10n.t('gif_animated_emoji'),
      onSelected: (context) => pickAndSendGif(context, ctx),
    ),
  ];
}

Future<void> pickAndSendGif(BuildContext context, RoomHookContext ctx) async {
  // Start ownership before the picker: signing out and back into the same
  // account while it is open must not lend the new session an old gesture.
  final owner = BackendSessionOwner(ctx.backend);
  try {
    final gif = await showGifPicker(context, palette: ctx.palette);
    if (gif == null || !context.mounted || !owner.isCurrent) return;
    await sendGifResult(context, ctx, gif, owner: owner);
  } finally {
    owner.release();
  }
}

/// File name for a sent GIF: safe, stable, and keeps the .gif extension so
/// every Matrix client renders it animated.
String gifFileName(GifItem gif) {
  final id = gif.id.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '-');
  return 'parallax-$id.gif';
}

/// Load a selected bundled GIF and queue its unchanged bytes as image/gif.
Future<void> sendGifResult(
  BuildContext context,
  RoomHookContext ctx,
  GifItem gif, {
  AssetBundle? bundle,
  BackendSessionOwner? owner,
}) async {
  final session = owner ?? BackendSessionOwner(ctx.backend);
  final l10n = ParallaxLocalizations.of(context);
  final messenger = ScaffoldMessenger.maybeOf(context);
  void checkOwner() {
    if (!context.mounted || !session.isCurrent) {
      throw StateError('The chat or account changed. Nothing was sent.');
    }
  }

  try {
    checkOwner();
    final data = await (bundle ?? rootBundle).load(gif.assetPath);
    checkOwner();
    final bytes = data.buffer.asUint8List(
      data.offsetInBytes,
      data.lengthInBytes,
    );
    final media = MediaSelection(
      bytes: bytes,
      name: gifFileName(gif),
      mimeType: 'image/gif',
    );
    final backend = ctx.backend;
    if (backend is MessagingFeatures) {
      // Durable outbox, undo/retry and encrypt-before-upload in E2EE rooms.
      // The media sender never resizes/re-encodes GIFs.
      await (backend as MessagingFeatures).queueMedia(ctx.roomId, media);
    } else {
      await backend.sendAttachment(
        ctx.roomId,
        XFile.fromData(
          bytes,
          path: media.name,
          name: media.name,
          mimeType: media.mimeType,
        ),
      );
    }
  } catch (_) {
    if (context.mounted && session.isCurrent) {
      messenger
        ?..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.t('gif_send_error'))));
    }
  } finally {
    if (owner == null) session.release();
  }
}
