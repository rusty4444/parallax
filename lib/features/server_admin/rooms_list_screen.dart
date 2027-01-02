// Synapse rooms list screen: search, sort, filters, pagination, block by ID,
// and multi-select bulk actions (block, unblock, publish, unpublish, delete).
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../rooms_admin/admin_ui.dart';
import 'room_detail_screen.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';

enum _RoomTriFilter { all, only, exclude }

class RoomsListScreen extends StatefulWidget {
  const RoomsListScreen({
    super.key,
    required this.backend,
    required this.api,
    required this.palette,
    this.setSecureWindow,
  });

  final ChatBackend backend;
  final ServerAdminApi api;
  final AppPalette palette;
  final Future<void> Function(bool enabled)? setSecureWindow;

  @override
  State<RoomsListScreen> createState() => _RoomsListScreenState();
}

class _RoomsListScreenState extends State<RoomsListScreen> {
  final _searchController = TextEditingController();
  final List<AdminRoom> _rooms = [];
  final Set<String> _selected = {};

  int? _nextBatch;
  int _total = 0;
  bool _loading = true;
  bool _loadingMore = false;
  bool _busy = false;
  bool _selectionMode = false;
  Object? _error;

  String _search = '';
  String _orderBy = 'name';
  String _dir = 'f';
  _RoomTriFilter _publicRooms = _RoomTriFilter.all;
  _RoomTriFilter _emptyRooms = _RoomTriFilter.all;

  static const _sortOptions = <(String, String)>[
    ('name', 'Name'),
    ('canonical_alias', 'Canonical alias'),
    ('joined_members', 'Members'),
    ('joined_local_members', 'Local members'),
    ('state_events', 'State events'),
    ('version', 'Room version'),
    ('creator', 'Creator'),
    ('encryption', 'Encryption'),
    ('federatable', 'Federatable'),
    ('public', 'Public'),
    ('join_rules', 'Join rules'),
    ('guest_access', 'Guest access'),
    ('history_visibility', 'History visibility'),
  ];

  @override
  void initState() {
    super.initState();
    _load(reset: true);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool? _triToBool(_RoomTriFilter value) => switch (value) {
    _RoomTriFilter.all => null,
    _RoomTriFilter.only => true,
    _RoomTriFilter.exclude => false,
  };

  Future<void> _load({required bool reset}) async {
    if (reset) {
      setState(() {
        _loading = true;
        _error = null;
        _selected.clear();
      });
    } else {
      if (_loadingMore || _nextBatch == null) return;
      setState(() => _loadingMore = true);
    }
    try {
      final page = await widget.api.listRooms(
        RoomListQuery(
          from: reset ? 0 : _nextBatch,
          limit: 50,
          searchTerm: _search.isEmpty ? null : _search,
          orderBy: _orderBy,
          dir: _dir,
          publicRooms: _triToBool(_publicRooms),
          emptyRooms: _triToBool(_emptyRooms),
        ),
      );
      if (!mounted) return;
      setState(() {
        if (reset) _rooms.clear();
        _rooms.addAll(page.rooms);
        _nextBatch = page.nextBatch;
        _total = page.totalRooms;
        _loading = false;
        _loadingMore = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _loading = false;
        _loadingMore = false;
      });
    }
  }

  int get _activeFilterCount =>
      (_publicRooms != _RoomTriFilter.all ? 1 : 0) +
      (_emptyRooms != _RoomTriFilter.all ? 1 : 0);

  Future<void> _openFilters() async {
    var orderBy = _orderBy;
    var dir = _dir;
    var pub = _publicRooms;
    var empty = _emptyRooms;

    final apply = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetCtx) => StatefulBuilder(
        builder: (sheetCtx, setSheet) => SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Filter and sort rooms',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: orderBy,
                  decoration: const InputDecoration(
                    labelText: 'Sort by',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final (key, label) in _sortOptions)
                      DropdownMenuItem(value: key, child: Text(label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setSheet(() => orderBy = v);
                  },
                ),
                const SizedBox(height: 10),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'f', label: Text('Ascending')),
                    ButtonSegment(value: 'b', label: Text('Descending')),
                  ],
                  selected: {dir},
                  onSelectionChanged: (s) => setSheet(() => dir = s.first),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<_RoomTriFilter>(
                  initialValue: pub,
                  decoration: const InputDecoration(
                    labelText: 'Public directory rooms',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: _RoomTriFilter.all,
                      child: Text('All'),
                    ),
                    DropdownMenuItem(
                      value: _RoomTriFilter.only,
                      child: Text('Public only'),
                    ),
                    DropdownMenuItem(
                      value: _RoomTriFilter.exclude,
                      child: Text('Non-public only'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setSheet(() => pub = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<_RoomTriFilter>(
                  initialValue: empty,
                  decoration: const InputDecoration(
                    labelText: 'Empty rooms (no local members)',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: _RoomTriFilter.all,
                      child: Text('All'),
                    ),
                    DropdownMenuItem(
                      value: _RoomTriFilter.only,
                      child: Text('Empty only'),
                    ),
                    DropdownMenuItem(
                      value: _RoomTriFilter.exclude,
                      child: Text('Non-empty only'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setSheet(() => empty = v);
                  },
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  alignment: WrapAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => setSheet(() {
                        orderBy = 'name';
                        dir = 'f';
                        pub = _RoomTriFilter.all;
                        empty = _RoomTriFilter.all;
                      }),
                      child: const Text('Reset'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(sheetCtx, true),
                      child: const Text('Apply'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (apply != true || !mounted) return;
    setState(() {
      _orderBy = orderBy;
      _dir = dir;
      _publicRooms = pub;
      _emptyRooms = empty;
    });
    await _load(reset: true);
  }

  Future<void> _blockRoomById() async {
    if (_busy) return;
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Block room by ID'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Room ID',
            hintText: '!room:example.org',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogCtx, true),
            child: const Text('Block'),
          ),
        ],
      ),
    );
    final roomId = ctrl.text.trim();
    ctrl.dispose();
    if (ok != true || roomId.isEmpty || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.setRoomBlocked(roomId, block: true);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Blocked $roomId.');
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _bulkRun(
    String verb,
    Future<void> Function(String roomId) action, {
    bool typedConfirm = false,
  }) async {
    if (_busy || _selected.isEmpty) return;
    final ids = _selected.toList();
    final ok = typedConfirm
        ? await confirmTypedAction(
            context,
            title: '$verb ${ids.length} rooms',
            message:
                'Permanently delete ${ids.length} selected rooms? This cannot '
                'be undone.',
            expectedText: '${ids.length}',
            confirmLabel: '$verb ${ids.length}',
          )
        : await confirmAction(
            context,
            title: '$verb ${ids.length} rooms',
            message: 'Apply "$verb" to ${ids.length} selected rooms?',
            confirm: verb,
          );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    var succeeded = 0;
    var failed = 0;
    String? lastErr;
    for (final id in ids) {
      try {
        await action(id);
        succeeded++;
      } catch (e) {
        failed++;
        lastErr = errorMessageOf(e);
      }
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _selected.clear();
      _selectionMode = false;
    });
    showAdminMessage(
      context,
      failed == 0
          ? '$verb succeeded for $succeeded rooms.'
          : '$verb: $succeeded succeeded, $failed failed ($lastErr).',
    );
    await _load(reset: true);
  }

  Future<void> _bulkDelete() async {
    if (_busy || _selected.isEmpty) return;
    var block = false;
    var purge = true;
    var forcePurge = false;
    final opts = await showDialog<RoomDeleteOptions>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: Text('Delete ${_selected.length} rooms'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: block,
                  onChanged: (v) => setDialog(() => block = v ?? false),
                  title: const Text('Block rooms from rejoining'),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: purge,
                  onChanged: (v) => setDialog(() {
                    purge = v ?? true;
                    if (!purge) forcePurge = false;
                  }),
                  title: const Text('Purge room from database'),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: forcePurge,
                  onChanged: !purge
                      ? null
                      : (v) => setDialog(() => forcePurge = v ?? false),
                  title: const Text('Force purge'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(
                dialogCtx,
                RoomDeleteOptions(
                  block: block,
                  purge: purge,
                  forcePurge: forcePurge,
                ),
              ),
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
    if (opts == null || !mounted) return;
    await _bulkRun(
      'Delete',
      (id) => widget.api.deleteRoom(id, opts),
      typedConfirm: true,
    );
  }

  Future<void> _openRoom(String roomId) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => RoomDetailScreen(
          backend: widget.backend,
          api: widget.api,
          palette: widget.palette,
          roomId: roomId,
          setSecureWindow: widget.setSecureWindow,
        ),
      ),
    );
    if (!mounted) return;
    await _load(reset: true);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return AdminPage(
      palette: p,
      title: _selectionMode ? '${_selected.length} selected' : 'Rooms',
      busy: _loading || _loadingMore || _busy,
      actions: [
        if (_selectionMode)
          IconButton(
            tooltip: 'Cancel selection',
            onPressed: _busy
                ? null
                : () => setState(() {
                    _selectionMode = false;
                    _selected.clear();
                  }),
            icon: const Icon(Icons.close_rounded),
          )
        else
          PopupMenuButton<String>(
            tooltip: 'More room actions',
            enabled: !_busy,
            onSelected: (value) {
              switch (value) {
                case 'block_id':
                  _blockRoomById();
                case 'select':
                  setState(() => _selectionMode = true);
                case 'refresh':
                  _load(reset: true);
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'block_id', child: Text('Block room by ID')),
              PopupMenuItem(value: 'select', child: Text('Select multiple')),
              PopupMenuItem(value: 'refresh', child: Text('Refresh')),
            ],
          ),
      ],
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _searchController,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search by room name, alias or ID',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _search.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _search = '');
                              _load(reset: true);
                            },
                            icon: const Icon(Icons.clear_rounded),
                          ),
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                  onSubmitted: (v) {
                    setState(() => _search = v.trim());
                    _load(reset: true);
                  },
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ActionChip(
                      avatar: const Icon(Icons.tune_rounded, size: 16),
                      label: Text(
                        _activeFilterCount == 0
                            ? 'Filter & sort'
                            : 'Filters ($_activeFilterCount)',
                      ),
                      onPressed: _openFilters,
                    ),
                    Text(
                      '$_total total',
                      style: TextStyle(color: p.muted, fontSize: 12.5),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (_selectionMode && _selected.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  FilledButton.tonal(
                    onPressed: _busy
                        ? null
                        : () => _bulkRun(
                            'Block',
                            (id) => widget.api.setRoomBlocked(id, block: true),
                          ),
                    child: const Text('Block'),
                  ),
                  FilledButton.tonal(
                    onPressed: _busy
                        ? null
                        : () => _bulkRun(
                            'Unblock',
                            (id) => widget.api.setRoomBlocked(id, block: false),
                          ),
                    child: const Text('Unblock'),
                  ),
                  FilledButton.tonal(
                    onPressed: _busy
                        ? null
                        : () => _bulkRun(
                            'Publish',
                            (id) => widget.api.setRoomDirectoryVisibility(
                              id,
                              public: true,
                            ),
                          ),
                    child: const Text('Publish'),
                  ),
                  FilledButton.tonal(
                    onPressed: _busy
                        ? null
                        : () => _bulkRun(
                            'Unpublish',
                            (id) => widget.api.setRoomDirectoryVisibility(
                              id,
                              public: false,
                            ),
                          ),
                    child: const Text('Unpublish'),
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFD7263D),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _busy ? null : _bulkDelete,
                    child: const Text('Delete'),
                  ),
                ],
              ),
            ),
          Expanded(
            child: _error != null && _rooms.isEmpty
                ? ServerAdminErrorView(
                    palette: p,
                    error: _error!,
                    onRetry: () => _load(reset: true),
                  )
                : !_loading && _rooms.isEmpty
                ? AdminPlaceholder(
                    palette: p,
                    icon: Icons.forum_outlined,
                    title: 'No rooms found',
                    message: 'Try adjusting your search or filters.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 32),
                    itemCount: _rooms.length + (_nextBatch != null ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == _rooms.length) {
                        return Padding(
                          padding: const EdgeInsets.all(16),
                          child: Center(
                            child: OutlinedButton(
                              onPressed: _loadingMore
                                  ? null
                                  : () => _load(reset: false),
                              child: Text(
                                _loadingMore ? 'Loading…' : 'Load more',
                              ),
                            ),
                          ),
                        );
                      }
                      final room = _rooms[index];
                      final selected = _selected.contains(room.roomId);
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                        child: Material(
                          color: p.surface.withValues(alpha: 0.86),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: BorderSide(
                              color: selected ? p.accent : p.stroke,
                              width: selected ? 1.5 : 1,
                            ),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onLongPress: () {
                              setState(() {
                                _selectionMode = true;
                                if (selected) {
                                  _selected.remove(room.roomId);
                                } else {
                                  _selected.add(room.roomId);
                                }
                              });
                            },
                            onTap: () {
                              if (_selectionMode) {
                                setState(() {
                                  if (selected) {
                                    _selected.remove(room.roomId);
                                  } else {
                                    _selected.add(room.roomId);
                                  }
                                });
                              } else {
                                _openRoom(room.roomId);
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (_selectionMode)
                                    Checkbox(
                                      value: selected,
                                      onChanged: (v) => setState(() {
                                        if (v == true) {
                                          _selected.add(room.roomId);
                                        } else {
                                          _selected.remove(room.roomId);
                                        }
                                      }),
                                    )
                                  else
                                    PersonAvatar(
                                      backend: widget.backend,
                                      palette: p,
                                      name: room.displayLabel,
                                      url: room.avatarUrl == null
                                          ? null
                                          : Uri.tryParse(room.avatarUrl!),
                                      size: 40,
                                    ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          room.displayLabel,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: p.foreground,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        if (room.canonicalAlias != null &&
                                            room.canonicalAlias !=
                                                room.displayLabel) ...[
                                          const SizedBox(height: 2),
                                          CopyableIdText(
                                            room.canonicalAlias!,
                                            maxLines: 1,
                                            style: TextStyle(
                                              color: p.muted,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                        const SizedBox(height: 2),
                                        CopyableIdText(
                                          room.roomId,
                                          maxLines: 2,
                                          style: TextStyle(
                                            color: p.muted,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${room.joinedMembers} members '
                                          '(${room.joinedLocalMembers} local) · '
                                          '${room.stateEvents} state'
                                          '${room.version != null ? ' · v${room.version}' : ''}',
                                          style: TextStyle(
                                            color: p.muted,
                                            fontSize: 12,
                                          ),
                                        ),
                                        if (room.creator != null &&
                                            room.creator!.isNotEmpty) ...[
                                          const SizedBox(height: 2),
                                          Text(
                                            'Creator: ${room.creator}',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: p.muted,
                                              fontSize: 11.5,
                                            ),
                                          ),
                                        ],
                                        const SizedBox(height: 6),
                                        Wrap(
                                          spacing: 6,
                                          runSpacing: 4,
                                          children: [
                                            AdminStatusChip(
                                              palette: p,
                                              icon: room.isEncrypted
                                                  ? Icons.lock_outline_rounded
                                                  : Icons.lock_open_rounded,
                                              label: room.isEncrypted
                                                  ? 'Encrypted'
                                                  : 'Unencrypted',
                                              color: room.isEncrypted
                                                  ? const Color(0xFF4CAF50)
                                                  : const Color(0xFFFF8428),
                                            ),
                                            if (room.isSpace)
                                              AdminStatusChip(
                                                palette: p,
                                                label: 'Space',
                                                color: const Color(0xFF4C8BF5),
                                              ),
                                            if (room.public)
                                              AdminStatusChip(
                                                palette: p,
                                                label: 'Public',
                                              ),
                                            if (room.federatable)
                                              AdminStatusChip(
                                                palette: p,
                                                label: 'Federatable',
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
