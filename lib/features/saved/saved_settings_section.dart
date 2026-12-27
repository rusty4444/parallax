import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import '../home/settings_widgets.dart';
import 'folder_tabs.dart';
import 'note_to_self.dart';
import 'saved_features.dart';
import 'saved_messages_screen.dart';

/// Settings → Chats → Saved: Note to self, Saved messages and Chat folders.
class SavedSettingsSection extends StatefulWidget {
  const SavedSettingsSection({
    super.key,
    required this.backend,
    required this.palette,
    required this.features,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final SavedFeatures features;

  @override
  State<SavedSettingsSection> createState() => _SavedSettingsSectionState();
}

class _SavedSettingsSectionState extends State<SavedSettingsSection> {
  late Listenable _changes = _merge();
  bool _opening = false;

  Listenable _merge() => Listenable.merge([
    widget.backend,
    if (!identical(widget.features, widget.backend)) widget.features,
  ]);

  @override
  void didUpdateWidget(SavedSettingsSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.backend, widget.backend) ||
        !identical(oldWidget.features, widget.features)) {
      _changes = _merge();
    }
  }

  Future<void> _openNote() async {
    if (_opening) return;
    setState(() => _opening = true);
    try {
      await openNoteToSelfRoom(
        context,
        backend: widget.backend,
        palette: widget.palette,
        features: widget.features,
      );
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return AnimatedBuilder(
      animation: _changes,
      builder: (context, _) {
        final l10n = ParallaxLocalizations.of(context);
        final saved = widget.features.bookmarks.length;
        final folders = widget.features.folders.folders.length;
        final hasNote = widget.features.noteToSelfRoomId != null;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Eyebrow(l10n.t('saved_eyebrow'), palette: p),
            const SizedBox(height: 10),
            SettingsGroup(
              palette: p,
              footer: l10n.t('saved_settings_footer'),
              children: [
                ListTile(
                  leading: NoteToSelfAvatar(palette: p, size: 36),
                  title: Text(l10n.t('saved_note_to_self')),
                  subtitle: Text(
                    hasNote
                        ? l10n.t('saved_note_to_self_subtitle_exists')
                        : l10n.t('saved_note_to_self_subtitle_new'),
                  ),
                  trailing: _opening
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.chevron_right_rounded),
                  onTap: _opening ? null : _openNote,
                ),
                ListTile(
                  leading: const Icon(Icons.bookmarks_outlined),
                  title: Text(l10n.t('saved_messages_title')),
                  subtitle: Text(
                    saved == 0
                        ? l10n.t('saved_nothing_saved_yet')
                        : l10n.t('saved_message_count', {'count': saved}),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => SavedMessagesScreen(
                        backend: widget.backend,
                        palette: p,
                        features: widget.features,
                      ),
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.folder_copy_outlined),
                  title: Text(l10n.t('saved_chat_folders')),
                  subtitle: Text(
                    folders == 0
                        ? l10n.t('saved_group_chats_into_tabs')
                        : l10n.t('saved_folder_count', {'count': folders}),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => openFoldersScreen(
                    context,
                    backend: widget.backend,
                    palette: p,
                    features: widget.features,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
