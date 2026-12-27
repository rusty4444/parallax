import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import '../home/settings_widgets.dart';
import 'folder_tabs.dart';
import 'note_to_self.dart';
import 'saved_features.dart';
import 'saved_models.dart';

/// Settings → Saved → Chat folders: reorder, edit, delete and create.
class ChatFoldersScreen extends StatefulWidget {
  const ChatFoldersScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.features,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final SavedFeatures features;

  @override
  State<ChatFoldersScreen> createState() => _ChatFoldersScreenState();
}

class _ChatFoldersScreenState extends State<ChatFoldersScreen> {
  late final _owner = BackendSessionOwner(widget.backend);
  late final Listenable _changes = Listenable.merge([
    widget.backend,
    if (!identical(widget.features, widget.backend)) widget.features,
  ]);
  bool _busy = false;

  /// Order shown while a reorder write is in flight.
  List<String>? _pendingOrder;

  @override
  void dispose() {
    _owner.release();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action, String failure) async {
    if (_busy || !_owner.isCurrent) return;
    setState(() => _busy = true);
    try {
      await action();
    } catch (_) {
      if (mounted && _owner.isCurrent) showSavedSnack(context, failure);
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _pendingOrder = null;
        });
      }
    }
  }

  /// [newIndex] is already adjusted for the removed item.
  void _reorder(List<ChatFolder> folders, int oldIndex, int newIndex) {
    final ids = [for (final f in folders) f.id];
    final moved = ids.removeAt(oldIndex);
    ids.insert(newIndex, moved);
    setState(() => _pendingOrder = ids);
    _run(
      () => widget.features
          .updateFolders((current) => current.withOrder(ids))
          .then((_) {}),
      ParallaxLocalizations.of(context).t('saved_folders_reorder_error'),
    );
  }

  Future<void> _delete(ChatFolder folder) async {
    if (!await confirmDeleteFolder(context, folder) ||
        !mounted ||
        !_owner.isCurrent) {
      return;
    }
    await _run(
      () => widget.features
          .updateFolders((current) => current.withRemoved(folder.id))
          .then((_) {}),
      ParallaxLocalizations.of(context).t('saved_folder_delete_error'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    return AnimatedBuilder(
      animation: _changes,
      builder: (context, _) {
        final stored = widget.features.folders;
        final order = _pendingOrder;
        final folders = order == null
            ? stored.folders
            : stored.withOrder(order).folders;
        return SettingsPage(
          palette: p,
          eyebrow: l10n.t('saved_eyebrow'),
          title: l10n.t('saved_chat_folders'),
          children: [
            SettingsGroup(
              palette: p,
              footer: l10n.t('saved_folders_screen_footer'),
              children: [
                if (folders.isEmpty)
                  ListTile(
                    leading: const Icon(Icons.folder_off_outlined),
                    title: Text(l10n.t('saved_no_folders_yet')),
                    subtitle: Text(l10n.t('saved_no_folders_subtitle')),
                  )
                else
                  ReorderableListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    buildDefaultDragHandles: false,
                    itemCount: folders.length,
                    onReorderItem: (from, to) => _reorder(folders, from, to),
                    itemBuilder: (context, index) {
                      final folder = folders[index];
                      return Material(
                        key: ValueKey('folder-${folder.id}'),
                        color: p.surface,
                        child: ListTile(
                          leading: ReorderableDragStartListener(
                            index: index,
                            enabled: !_busy,
                            child: const Icon(Icons.drag_handle_rounded),
                          ),
                          title: Text(
                            folder.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(_summary(l10n, folder)),
                          onTap: _busy
                              ? null
                              : () => openFolderEditor(
                                  context,
                                  backend: widget.backend,
                                  palette: p,
                                  features: widget.features,
                                  folder: folder,
                                ),
                          trailing: IconButton(
                            tooltip: l10n.t('saved_delete_folder'),
                            onPressed: _busy ? null : () => _delete(folder),
                            icon: const Icon(Icons.delete_outline_rounded),
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
            AccentButton(
              palette: p,
              label: l10n.t('saved_new_folder'),
              icon: Icons.create_new_folder_outlined,
              onPressed: _busy || folders.length >= maxFolders
                  ? null
                  : () => openFolderEditor(
                      context,
                      backend: widget.backend,
                      palette: p,
                      features: widget.features,
                    ),
            ),
          ],
        );
      },
    );
  }
}

String _summary(ParallaxLocalizations l10n, ChatFolder folder) {
  final include = folder.include;
  final parts = [
    if (include.unread) l10n.t('saved_type_unread'),
    if (include.people) l10n.t('saved_type_people'),
    if (include.groups) l10n.t('rooms'),
    if (include.favourites) l10n.t('saved_type_favourites'),
    if (include.invites) l10n.t('saved_type_invites'),
    if (folder.includeRooms.isNotEmpty)
      l10n.t('saved_chat_count', {'count': folder.includeRooms.length}),
  ];
  return parts.isEmpty ? l10n.t('saved_folder_empty') : parts.join(' · ');
}
