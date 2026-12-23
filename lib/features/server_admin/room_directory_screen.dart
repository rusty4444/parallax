// Public room directory management screen (/_matrix/client/v3/publicRooms and
// /_matrix/client/v3/directory/list/room/<room_id>).
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../rooms_admin/admin_ui.dart';
import 'room_detail_screen.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';

class RoomDirectoryScreen extends StatefulWidget {
  const RoomDirectoryScreen({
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
  State<RoomDirectoryScreen> createState() => _RoomDirectoryScreenState();
}

class _RoomDirectoryScreenState extends State<RoomDirectoryScreen> {
  final List<PublicRoomEntry> _rooms = [];
  String? _nextBatch;
  int? _estimate;
  bool _loading = true;
  bool _loadingMore = false;
  bool _busy = false;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load(reset: true);
  }

  Future<void> _load({required bool reset}) async {
    if (reset) {
      setState(() {
        _loading = true;
        _error = null;
      });
    } else {
      if (_loadingMore || _nextBatch == null) return;
      setState(() => _loadingMore = true);
    }
    try {
      final page = await widget.api.listPublicRooms(
        since: reset ? null : _nextBatch,
        limit: 50,
      );
      if (!mounted) return;
      setState(() {
        if (reset) _rooms.clear();
        _rooms.addAll(page.chunk);
        _nextBatch = page.nextBatch;
        _estimate = page.totalRoomCountEstimate;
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

  Future<void> _publishById() async {
    if (_busy) return;
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Publish room'),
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
            child: const Text('Publish'),
          ),
        ],
      ),
    );
    final roomId = ctrl.text.trim();
    ctrl.dispose();
    if (ok != true || roomId.isEmpty || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.setRoomDirectoryVisibility(roomId, public: true);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Published $roomId.');
      await _load(reset: true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _unpublish(PublicRoomEntry room) async {
    if (_busy) return;
    final ok = await confirmAction(
      context,
      title: 'Unpublish room',
      message: 'Remove ${room.displayLabel} from the public room directory?',
      confirm: 'Unpublish',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.setRoomDirectoryVisibility(room.roomId, public: false);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Removed from room directory.');
      await _load(reset: true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return AdminPage(
      palette: p,
      title: 'Room directory',
      busy: _loading || _loadingMore || _busy,
      actions: [
        IconButton(
          tooltip: 'Publish room by ID',
          onPressed: _busy ? null : _publishById,
          icon: const Icon(Icons.add_rounded),
        ),
        IconButton(
          tooltip: 'Refresh',
          onPressed: _busy ? null : () => _load(reset: true),
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
      body: _error != null && _rooms.isEmpty
          ? ServerAdminErrorView(
              palette: p,
              error: _error!,
              onRetry: () => _load(reset: true),
            )
          : !_loading && _rooms.isEmpty
          ? AdminPlaceholder(
              palette: p,
              icon: Icons.public_outlined,
              title: 'No published rooms',
              message: 'Publish a room from Room detail or with the + button.',
            )
          : ListView(
              padding: const EdgeInsets.only(bottom: 32),
              children: [
                AdminSection(
                  palette: p,
                  title: 'Published rooms (${_estimate ?? _rooms.length})',
                  children: [
                    for (final room in _rooms)
                      ListTile(
                        leading: PersonAvatar(
                          backend: widget.backend,
                          palette: p,
                          name: room.displayLabel,
                          url: room.avatarUrl == null
                              ? null
                              : Uri.tryParse(room.avatarUrl!),
                          size: 38,
                        ),
                        title: Text(
                          room.displayLabel,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CopyableIdText(
                              room.roomId,
                              maxLines: 1,
                              style: TextStyle(color: p.muted, fontSize: 12),
                            ),
                            Text(
                              '${room.numJoinedMembers} members',
                              style: TextStyle(color: p.muted, fontSize: 12),
                            ),
                          ],
                        ),
                        trailing: IconButton(
                          tooltip: 'Unpublish',
                          onPressed: _busy ? null : () => _unpublish(room),
                          icon: const Icon(Icons.visibility_off_outlined),
                        ),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => RoomDetailScreen(
                              backend: widget.backend,
                              api: widget.api,
                              palette: p,
                              roomId: room.roomId,
                              setSecureWindow: widget.setSecureWindow,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                if (_nextBatch != null && _nextBatch!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Center(
                      child: OutlinedButton(
                        onPressed: _loadingMore
                            ? null
                            : () => _load(reset: false),
                        child: Text(_loadingMore ? 'Loading…' : 'Load more'),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
