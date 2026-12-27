import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets.dart';
import '../home/settings_widgets.dart';
import '../reactions/emoji_picker_sheet.dart';
import 'folder_tabs.dart';
import 'note_to_self.dart';
import 'saved_features.dart';
import 'saved_models.dart';

/// Create or edit a chat folder: name, emoji icon, chat types, and chats that
/// are always included or always excluded.
class FolderEditorScreen extends StatefulWidget {
  const FolderEditorScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.features,
    this.folder,
    this.initialRooms = const [],
  });

  final ChatBackend backend;
  final AppPalette palette;
  final SavedFeatures features;

  /// The folder to edit; null creates a new one.
  final ChatFolder? folder;

  /// Chats included in a new folder ("Add to folder… → New folder").
  final List<String> initialRooms;

  @override
  State<FolderEditorScreen> createState() => _FolderEditorScreenState();
}

class _FolderEditorScreenState extends State<FolderEditorScreen> {
  late final _owner = BackendSessionOwner(widget.backend);
  late final _name = TextEditingController(text: widget.folder?.name ?? '');
  late String? _icon = widget.folder?.icon;
  late FolderIncludes _include =
      widget.folder?.include ?? const FolderIncludes();
  late List<String> _included = [
    ...?widget.folder?.includeRooms,
    for (final id in widget.initialRooms)
      if (!(widget.folder?.includeRooms.contains(id) ?? false)) id,
  ];
  late List<String> _excluded = [
    ...?widget.folder?.excludeRooms.where(
      (id) => !widget.initialRooms.contains(id),
    ),
  ];
  bool _saving = false;

  bool get _editing => widget.folder != null;

  @override
  void initState() {
    super.initState();
    _name.addListener(_changed);
  }

  @override
  void dispose() {
    _name.removeListener(_changed);
    _name.dispose();
    _owner.release();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  bool get _valid =>
      cleanFolderName(_name.text).isNotEmpty &&
      (_include.any || _included.isNotEmpty);

  String _roomName(ParallaxLocalizations l10n, String id) {
    if (id == widget.features.noteToSelfRoomId) {
      return l10n.t('saved_note_to_self');
    }
    for (final room in widget.backend.rooms) {
      if (room.id == id) return room.name;
    }
    return l10n.t('saved_unknown_room');
  }

  Future<void> _pickIcon() async {
    final emoji = await showEmojiPickerSheet(context, palette: widget.palette);
    if (!mounted || emoji == null) return;
    final icon = cleanFolderIcon(emoji);
    if (icon != null) setState(() => _icon = icon);
  }

  Future<void> _pickRooms({required bool include}) async {
    final l10n = ParallaxLocalizations.of(context);
    final current = include ? _included : _excluded;
    final other = include ? _excluded : _included;
    final picked = await Navigator.of(context).push<List<String>>(
      MaterialPageRoute(
        builder: (_) => FolderRoomPickerScreen(
          backend: widget.backend,
          palette: widget.palette,
          title: include
              ? l10n.t('saved_included_chats')
              : l10n.t('saved_excluded_chats'),
          selected: current,
          noteToSelfRoomId: widget.features.noteToSelfRoomId,
        ),
      ),
    );
    if (!mounted || picked == null) return;
    setState(() {
      final capped = picked.take(maxFolderRooms).toList();
      if (include) {
        _included = capped;
        _excluded = other.where((id) => !capped.contains(id)).toList();
      } else {
        _excluded = capped;
        _included = other.where((id) => !capped.contains(id)).toList();
      }
    });
  }

  Future<void> _save() async {
    if (!_valid || _saving || !_owner.isCurrent) return;
    setState(() => _saving = true);
    final base =
        widget.folder ??
        ChatFolder(id: newFolderId(), name: cleanFolderName(_name.text));
    final folder = base.copyWith(
      name: cleanFolderName(_name.text),
      icon: _icon,
      clearIcon: _icon == null,
      include: _include,
      includeRooms: List.unmodifiable(_included),
      excludeRooms: List.unmodifiable(_excluded),
    );
    try {
      await widget.features.updateFolders(
        (current) => current.withUpserted(folder),
      );
      if (mounted && _owner.isCurrent) Navigator.pop(context, folder.id);
    } on SavedDataTooLarge {
      if (mounted && _owner.isCurrent) {
        showSavedSnack(
          context,
          ParallaxLocalizations.of(context).t('saved_folder_too_large'),
        );
      }
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        showSavedSnack(
          context,
          ParallaxLocalizations.of(context).t('saved_folder_save_error'),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    final folder = widget.folder;
    if (folder == null || _saving || !_owner.isCurrent) return;
    if (!await confirmDeleteFolder(context, folder) ||
        !mounted ||
        !_owner.isCurrent) {
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.features.updateFolders(
        (current) => current.withRemoved(folder.id),
      );
      if (mounted && _owner.isCurrent) Navigator.pop(context);
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        showSavedSnack(
          context,
          ParallaxLocalizations.of(context).t('saved_folder_delete_error'),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _typeSwitch(
    String title,
    String subtitle,
    bool value,
    FolderIncludes Function(bool value) update,
  ) => SwitchListTile(
    title: Text(title),
    subtitle: Text(subtitle),
    value: value,
    onChanged: _saving
        ? null
        : (next) => setState(() => _include = update(next)),
  );

  List<Widget> _roomRows(
    ParallaxLocalizations l10n,
    List<String> ids, {
    required bool include,
  }) => [
    ListTile(
      leading: Icon(
        include ? Icons.add_circle_outline_rounded : Icons.block_rounded,
      ),
      title: Text(
        include ? l10n.t('saved_add_chats') : l10n.t('saved_exclude_chats'),
      ),
      onTap: _saving ? null : () => _pickRooms(include: include),
    ),
    for (final id in ids)
      ListTile(
        key: ValueKey('${include ? 'in' : 'out'}-$id'),
        leading: InitialAvatar(
          name: _roomName(l10n, id),
          palette: widget.palette,
          size: 34,
        ),
        title: Text(
          _roomName(l10n, id),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          tooltip: l10n.t('common_remove'),
          onPressed: _saving
              ? null
              : () => setState(() {
                  if (include) {
                    _included = _included.where((i) => i != id).toList();
                  } else {
                    _excluded = _excluded.where((i) => i != id).toList();
                  }
                }),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    return SettingsPage(
      palette: p,
      eyebrow: l10n.t('saved_chat_folders'),
      title: _editing
          ? l10n.t('saved_edit_folder')
          : l10n.t('saved_new_folder'),
      children: [
        SettingsGroup(
          palette: p,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: TextField(
                controller: _name,
                autofocus: !_editing,
                maxLength: maxFolderNameLength,
                enabled: !_saving,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.t('saved_folder_name_label'),
                  hintText: l10n.t('saved_folder_name_hint'),
                ),
              ),
            ),
            ListTile(
              leading: _icon == null
                  ? const Icon(Icons.emoji_emotions_outlined)
                  : Text(_icon!, style: const TextStyle(fontSize: 24)),
              title: Text(
                _icon == null
                    ? l10n.t('saved_add_icon')
                    : l10n.t('saved_change_icon'),
              ),
              subtitle: Text(l10n.t('saved_icon_subtitle')),
              onTap: _saving ? null : _pickIcon,
              trailing: _icon == null
                  ? null
                  : IconButton(
                      tooltip: l10n.t('saved_remove_icon'),
                      onPressed: _saving
                          ? null
                          : () => setState(() => _icon = null),
                      icon: const Icon(Icons.close_rounded),
                    ),
            ),
          ],
        ),
        SettingsGroup(
          palette: p,
          title: l10n.t('saved_chat_types'),
          footer: l10n.t('saved_chat_types_footer'),
          children: [
            _typeSwitch(
              l10n.t('saved_type_unread'),
              l10n.t('saved_type_unread_subtitle'),
              _include.unread,
              (v) => _include.copyWith(unread: v),
            ),
            _typeSwitch(
              l10n.t('saved_type_people'),
              l10n.t('saved_type_people_subtitle'),
              _include.people,
              (v) => _include.copyWith(people: v),
            ),
            _typeSwitch(
              l10n.t('rooms'),
              l10n.t('saved_type_rooms_subtitle'),
              _include.groups,
              (v) => _include.copyWith(groups: v),
            ),
            _typeSwitch(
              l10n.t('saved_type_favourites'),
              l10n.t('saved_type_favourites_subtitle'),
              _include.favourites,
              (v) => _include.copyWith(favourites: v),
            ),
            _typeSwitch(
              l10n.t('saved_type_invites'),
              l10n.t('saved_type_invites_subtitle'),
              _include.invites,
              (v) => _include.copyWith(invites: v),
            ),
          ],
        ),
        SettingsGroup(
          palette: p,
          title: l10n.t('saved_included_chats'),
          footer: l10n.t('saved_included_chats_footer'),
          children: _roomRows(l10n, _included, include: true),
        ),
        SettingsGroup(
          palette: p,
          title: l10n.t('saved_excluded_chats'),
          footer: l10n.t('saved_excluded_chats_footer'),
          children: _roomRows(l10n, _excluded, include: false),
        ),
        if (!_valid && cleanFolderName(_name.text).isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              l10n.t('saved_folder_validation_hint'),
              style: TextStyle(color: p.secondary, fontSize: 13),
            ),
          ),
        AccentButton(
          palette: p,
          label: _saving
              ? l10n.t('common_saving')
              : _editing
              ? l10n.t('saved_save_changes')
              : l10n.t('saved_create_folder'),
          icon: Icons.check_rounded,
          onPressed: _valid && !_saving ? _save : null,
        ),
        if (_editing) ...[
          const SizedBox(height: 10),
          TextButton.icon(
            onPressed: _saving ? null : _delete,
            icon: Icon(
              Icons.delete_outline_rounded,
              color: Theme.of(context).colorScheme.error,
            ),
            label: Text(
              l10n.t('saved_delete_folder'),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
        const SizedBox(height: 10),
        Text(
          l10n.t('saved_folder_sync_footer'),
          textAlign: TextAlign.center,
          style: TextStyle(color: p.muted, fontSize: 12),
        ),
      ],
    );
  }
}

/// Multi-select list of chats for a folder's included or excluded chats.
/// Resolves to the selected room IDs, or null when cancelled.
class FolderRoomPickerScreen extends StatefulWidget {
  const FolderRoomPickerScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.title,
    required this.selected,
    this.noteToSelfRoomId,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final String title;
  final List<String> selected;
  final String? noteToSelfRoomId;

  @override
  State<FolderRoomPickerScreen> createState() => _FolderRoomPickerScreenState();
}

class _FolderRoomPickerScreenState extends State<FolderRoomPickerScreen> {
  late final _selected = <String>[...widget.selected];
  String _query = '';

  String _name(ParallaxLocalizations l10n, ChatRoom room) =>
      room.id == widget.noteToSelfRoomId
      ? l10n.t('saved_note_to_self')
      : room.name;

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    return AnimatedBuilder(
      animation: widget.backend,
      builder: (context, _) {
        final query = _query.trim().toLowerCase();
        final rooms = [
          for (final room in widget.backend.rooms)
            if (!room.isSpace &&
                (query.isEmpty ||
                    _name(l10n, room).toLowerCase().contains(query)))
              room,
        ];
        // Chats already chosen but no longer in the list (left rooms) stay
        // visible so they can be removed.
        final known = {for (final room in widget.backend.rooms) room.id};
        final missing = _selected.where((id) => !known.contains(id)).toList();
        return SettingsPage(
          palette: p,
          eyebrow: l10n.t('saved_chat_folders'),
          title: widget.title,
          trailing: TextButton(
            onPressed: () => Navigator.pop(context, List.of(_selected)),
            child: Text(
              l10n.t('saved_done_count', {'count': _selected.length}),
            ),
          ),
          children: [
            TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: l10n.t('saved_find_chat_hint'),
                prefixIcon: const Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: 14),
            SettingsGroup(
              palette: p,
              children: [
                if (rooms.isEmpty && missing.isEmpty)
                  ListTile(title: Text(l10n.t('saved_no_chats_found'))),
                for (final room in rooms)
                  CheckboxListTile(
                    key: ValueKey('pick-${room.id}'),
                    value: _selected.contains(room.id),
                    title: Text(
                      _name(l10n, room),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      room.invited
                          ? l10n.t('saved_chat_invitation')
                          : room.isDirect
                          ? l10n.t('saved_chat_direct')
                          : l10n.t('saved_chat_room'),
                    ),
                    onChanged: (value) => setState(() {
                      _selected.remove(room.id);
                      if (value == true && _selected.length < maxFolderRooms) {
                        _selected.add(room.id);
                      }
                    }),
                  ),
                for (final id in missing)
                  CheckboxListTile(
                    value: true,
                    title: Text(l10n.t('saved_unknown_room')),
                    subtitle: Text(id, maxLines: 1),
                    onChanged: (_) => setState(() => _selected.remove(id)),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}
