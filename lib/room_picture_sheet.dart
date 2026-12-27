import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'app_theme.dart';
import 'chat_backend.dart';
import 'chat_network.dart';
import 'l10n/app_localizations.dart';
import 'network_logo.dart';
import 'room_logos.dart';
import 'room_pictures.dart';

/// Long-press a chat → Chat picture…: choose a picture only this phone
/// shows for the chat, pick the app logo used when it has no picture, or
/// remove them. Saved on the phone by [RoomPictures] and [RoomLogos].
Future<void> showRoomPictureSheet(
  BuildContext context, {
  required ChatRoom room,
  RoomPictures? pictures,
  RoomLogos? logos,
  AppPalette? palette,
}) async {
  final store = pictures ?? RoomPictures.shared;
  final logoStore = logos ?? RoomLogos.shared;
  final colours = palette ?? paletteFor(defaultVisualTheme);
  final messenger = ScaffoldMessenger.maybeOf(context);
  final l10n = ParallaxLocalizations.of(context);
  await store.ensureLoaded();
  if (!context.mounted) return;
  final hasPicture = store.has(room.id);
  final choice = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      final sheetL10n = ParallaxLocalizations.of(sheetContext);
      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  room.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(sheetL10n.t('room_media_chat_picture_subtitle')),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(
                  hasPicture
                      ? sheetL10n.t('room_media_change_picture')
                      : sheetL10n.t('room_media_choose_picture'),
                ),
                onTap: () => Navigator.pop(sheetContext, 'choose'),
              ),
              if (hasPicture)
                ListTile(
                  leading: const Icon(Icons.hide_image_outlined),
                  title: Text(sheetL10n.t('room_media_remove_picture')),
                  onTap: () => Navigator.pop(sheetContext, 'remove'),
                ),
              ListTile(
                leading: const Icon(Icons.apps_rounded),
                title: Text(sheetL10n.t('room_media_app_logo_ellipsis')),
                subtitle: Text(
                  sheetL10n.t('room_media_app_logo_menu_subtitle'),
                ),
                onTap: () => Navigator.pop(sheetContext, 'logo'),
              ),
            ],
          ),
        ),
      );
    },
  );
  if (choice == null || !context.mounted) return;
  if (choice == 'logo') {
    await _chooseLogo(context, room: room, store: logoStore, palette: colours);
    return;
  }
  try {
    if (choice == 'remove') {
      await store.remove(room.id);
      return;
    }
    final selection = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      requestFullMetadata: false,
    );
    if (selection == null) return;
    await store.setFromImage(room.id, await selection.readAsBytes());
  } catch (error) {
    final message = switch (error) {
      ArgumentError(:final message) => '$message',
      FormatException() => l10n.t('room_media_invalid_picture_file'),
      _ => l10n.t('room_media_could_not_update_picture'),
    };
    messenger?.showSnackBar(SnackBar(content: Text(message)));
  }
}

class _LogoChoice {
  const _LogoChoice(this.network);

  /// Null means automatic detection.
  final ChatNetwork? network;
}

/// The per-room logo picker: automatic, no logo, or a specific app.
Future<void> _chooseLogo(
  BuildContext context, {
  required ChatRoom room,
  required RoomLogos store,
  required AppPalette palette,
}) async {
  await store.ensureLoaded();
  if (!context.mounted) return;
  final current = store.overrideFor(room.id);
  final detected = room.network;
  final options = <_LogoChoice>[
    const _LogoChoice(null),
    const _LogoChoice(ChatNetwork.otherBridge),
    for (final network in ChatNetwork.values)
      if (network.hasLogo) _LogoChoice(network),
  ];
  String label(ParallaxLocalizations l10n, ChatNetwork? network) =>
      switch (network) {
        null => l10n.t('room_media_logo_automatic'),
        ChatNetwork.otherBridge => l10n.t('room_media_logo_none'),
        _ => network.label,
      };
  final choice = await showModalBottomSheet<_LogoChoice>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      final sheetL10n = ParallaxLocalizations.of(sheetContext);
      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(sheetL10n.t('room_media_app_logo')),
                subtitle: Text(
                  sheetL10n.t('room_media_app_logo_picker_subtitle'),
                ),
              ),
              for (final option in options)
                ListTile(
                  leading: SizedBox(
                    width: 28,
                    height: 28,
                    child: option.network == null
                        ? const Icon(Icons.auto_awesome_outlined)
                        : option.network!.hasLogo
                        ? NetworkLogo(
                            network: option.network!,
                            palette: palette,
                            size: 28,
                          )
                        : const Icon(Icons.text_fields_rounded),
                  ),
                  title: Text(label(sheetL10n, option.network)),
                  subtitle: option.network == null
                      ? Text(
                          detected == null || detected == ChatNetwork.unknown
                              ? sheetL10n.t('room_media_logo_nothing_detected')
                              : sheetL10n.t('room_media_logo_detected', {
                                  'network': detected.label,
                                }),
                        )
                      : null,
                  trailing: option.network == current
                      ? const Icon(Icons.check_rounded)
                      : null,
                  onTap: () => Navigator.pop(sheetContext, option),
                ),
            ],
          ),
        ),
      );
    },
  );
  if (choice == null) return;
  await store.set(room.id, choice.network);
}
