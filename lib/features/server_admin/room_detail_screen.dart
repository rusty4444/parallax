// Synapse room detail screen: overview + actions (block, publish, make admin,
// join user, purge history with polling, delete room v2 with polling), members,
// state events, messages viewer (filters + jump-to-date + context), media,
// forward extremities, and space hierarchy.
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../rooms_admin/admin_ui.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';
import 'user_detail_screen.dart';

class RoomDetailScreen extends StatefulWidget {
  const RoomDetailScreen({
    super.key,
    required this.backend,
    required this.api,
    required this.palette,
    required this.roomId,
    this.setSecureWindow,
  });

  final ChatBackend backend;
  final ServerAdminApi api;
  final AppPalette palette;
  final String roomId;
  final Future<void> Function(bool enabled)? setSecureWindow;

  @override
  State<RoomDetailScreen> createState() => _RoomDetailScreenState();
}

class _RoomDetailScreenState extends State<RoomDetailScreen> {
  AdminRoom? _room;
  bool _blocked = false;
  bool _loading = true;
  bool _busy = false;
  Object? _error;

  List<String>? _members;
  bool _localMembersOnly = false;
  Object? _membersError;

  List<RoomEventRecord>? _stateEvents;
  Object? _stateError;

  // Messages viewer state
  final List<RoomEventRecord> _messages = [];
  String? _msgStart;
  String? _msgEnd;
  String _msgDir = 'b';
  String _msgFilterSender = '';
  String _msgFilterType = '';
  String? _highlightedEventId;
  bool _messagesLoaded = false;
  bool _messagesLoading = false;
  Object? _messagesError;

  // Media & extremities
  RoomMediaList? _roomMedia;
  Object? _mediaError;
  ForwardExtremitiesResult? _extremities;
  Object? _extremitiesError;

  // Space hierarchy
  final List<RoomHierarchyRoom> _hierarchyRooms = [];
  String? _hierarchyNextBatch;
  int? _hierarchyMaxDepth;
  bool _hierarchyLoaded = false;
  Object? _hierarchyError;

  // Async operation polls
  Timer? _deletePollTimer;
  RoomDeleteStatus? _deleteStatus;
  Timer? _purgePollTimer;
  PurgeHistoryStatus? _purgeStatus;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _deletePollTimer?.cancel();
    _purgePollTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final room = await widget.api.getRoom(widget.roomId);
      bool blocked = false;
      try {
        blocked = await widget.api.getRoomBlockStatus(widget.roomId);
      } catch (_) {}
      if (!mounted) return;
      setState(() {
        _room = room;
        _blocked = blocked;
        _loading = false;
      });
      await Future.wait([
        _loadMembers(),
        _loadState(),
        _loadMessages(reset: true),
        _loadMedia(),
        _loadExtremities(),
        if (room.isSpace) _loadHierarchy(reset: true),
      ]);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  Future<void> _loadMembers() async {
    try {
      final members = await widget.api.getRoomMembers(widget.roomId);
      if (!mounted) return;
      setState(() {
        _members = members;
        _membersError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _membersError = e);
    }
  }

  Future<void> _loadState() async {
    try {
      final state = await widget.api.getRoomState(widget.roomId);
      if (!mounted) return;
      setState(() {
        _stateEvents = state;
        _stateError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _stateError = e);
    }
  }

  String? _encodeMessageFilter() {
    final map = <String, Object?>{};
    if (_msgFilterType.trim().isNotEmpty) {
      map['types'] = [
        for (final t in _msgFilterType.split(','))
          if (t.trim().isNotEmpty) t.trim(),
      ];
    }
    if (_msgFilterSender.trim().isNotEmpty) {
      map['senders'] = [
        for (final s in _msgFilterSender.split(','))
          if (s.trim().isNotEmpty) s.trim(),
      ];
    }
    return map.isEmpty ? null : jsonEncode(map);
  }

  Future<void> _loadMessages({required bool reset, String? fromToken}) async {
    if (_messagesLoading) return;
    setState(() {
      _messagesLoading = true;
      if (reset) {
        _messagesError = null;
        _highlightedEventId = null;
      }
    });
    try {
      final page = await widget.api.getRoomMessages(
        widget.roomId,
        from: fromToken ?? (reset ? '' : (_msgEnd ?? '')),
        limit: 20,
        dir: _msgDir,
        filter: _encodeMessageFilter(),
      );
      if (!mounted) return;
      setState(() {
        if (reset) _messages.clear();
        _messages.addAll(page.chunk);
        _msgStart = page.start;
        _msgEnd = page.end;
        _messagesLoaded = true;
        _messagesLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _messagesError = e;
        _messagesLoaded = true;
        _messagesLoading = false;
      });
    }
  }

  Future<void> _jumpToDate() async {
    final ts = await pickDateTimeMs(context);
    if (ts == null || !mounted) return;
    setState(() => _messagesLoading = true);
    try {
      final found = await widget.api.getEventByTimestamp(
        widget.roomId,
        ts: ts,
        dir: _msgDir,
      );
      if (!mounted) return;
      if (found.eventId.isEmpty) {
        setState(() {
          _messages.clear();
          _messagesLoading = false;
        });
        showAdminMessage(context, 'No event found near that date.');
        return;
      }
      final ctx = await widget.api.getEventContext(
        widget.roomId,
        found.eventId,
        limit: 10,
      );
      if (!mounted) return;
      final combined = <RoomEventRecord>[
        ...ctx.eventsBefore.reversed,
        ctx.event,
        ...ctx.eventsAfter,
      ];
      setState(() {
        _messages
          ..clear()
          ..addAll(combined);
        _msgStart = ctx.start;
        _msgEnd = ctx.end;
        _highlightedEventId = found.eventId;
        _messagesLoaded = true;
        _messagesLoading = false;
        _messagesError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _messagesLoading = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _openEventContext(RoomEventRecord event) async {
    setState(() => _busy = true);
    try {
      final ctx = await widget.api.getEventContext(
        widget.roomId,
        event.eventId,
        limit: 5,
      );
      if (!mounted) return;
      setState(() => _busy = false);
      await showJsonViewerDialog(
        context,
        palette: widget.palette,
        title: 'Event ${event.eventId}',
        data: {
          'event': ctx.event.raw,
          'events_before': [for (final e in ctx.eventsBefore) e.raw],
          'events_after': [for (final e in ctx.eventsAfter) e.raw],
        },
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      await showJsonViewerDialog(
        context,
        palette: widget.palette,
        title: 'Event ${event.eventId}',
        data: event.raw,
      );
    }
  }

  Future<void> _openMessageFilters() async {
    final senderCtrl = TextEditingController(text: _msgFilterSender);
    final typeCtrl = TextEditingController(text: _msgFilterType);
    var dir = _msgDir;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Filter messages'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'b', label: Text('Newest first')),
                    ButtonSegment(value: 'f', label: Text('Oldest first')),
                  ],
                  selected: {dir},
                  onSelectionChanged: (s) => setDialog(() => dir = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: senderCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Sender MXIDs (comma-separated)',
                    hintText: '@alice:example.org',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: typeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Event types (comma-separated)',
                    hintText: 'm.room.message, m.room.member',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                senderCtrl.clear();
                typeCtrl.clear();
                setDialog(() => dir = 'b');
              },
              child: const Text('Clear'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogCtx, true),
              child: const Text('Apply'),
            ),
          ],
        ),
      ),
    );
    final s = senderCtrl.text.trim();
    final t = typeCtrl.text.trim();
    senderCtrl.dispose();
    typeCtrl.dispose();
    if (ok != true || !mounted) return;
    setState(() {
      _msgFilterSender = s;
      _msgFilterType = t;
      _msgDir = dir;
    });
    await _loadMessages(reset: true);
  }

  Future<void> _loadMedia() async {
    try {
      final media = await widget.api.getRoomMedia(widget.roomId);
      if (!mounted) return;
      setState(() {
        _roomMedia = media;
        _mediaError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _mediaError = e);
    }
  }

  Future<void> _loadExtremities() async {
    try {
      final ext = await widget.api.getForwardExtremities(widget.roomId);
      if (!mounted) return;
      setState(() {
        _extremities = ext;
        _extremitiesError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _extremitiesError = e);
    }
  }

  Future<void> _loadHierarchy({required bool reset}) async {
    try {
      final page = await widget.api.getRoomHierarchy(
        widget.roomId,
        from: reset ? null : _hierarchyNextBatch,
        limit: 50,
        maxDepth: _hierarchyMaxDepth,
      );
      if (!mounted) return;
      setState(() {
        if (reset) _hierarchyRooms.clear();
        _hierarchyRooms.addAll(page.rooms);
        _hierarchyNextBatch = page.nextBatch;
        _hierarchyLoaded = true;
        _hierarchyError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _hierarchyError = e;
        _hierarchyLoaded = true;
      });
    }
  }

  // --- Room actions --------------------------------------------------------

  Future<void> _toggleBlock() async {
    if (_busy) return;
    final next = !_blocked;
    final ok = await confirmAction(
      context,
      title: next ? 'Block room' : 'Unblock room',
      message: next
          ? 'Prevent new local users from joining ${widget.roomId}?'
          : 'Allow local users to join ${widget.roomId} again?',
      confirm: next ? 'Block' : 'Unblock',
      destructive: next,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.setRoomBlocked(widget.roomId, block: next);
      final fresh = await widget.api.getRoomBlockStatus(widget.roomId);
      if (!mounted) return;
      setState(() {
        _blocked = fresh;
        _busy = false;
      });
      showAdminMessage(context, fresh ? 'Room blocked.' : 'Room unblocked.');
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _togglePublish() async {
    final room = _room;
    if (room == null || _busy) return;
    final next = !room.public;
    final ok = await confirmAction(
      context,
      title: next ? 'Publish to room directory' : 'Remove from room directory',
      message: next
          ? 'List ${room.displayLabel} in this server’s public room directory?'
          : 'Remove ${room.displayLabel} from the public room directory?',
      confirm: next ? 'Publish' : 'Unpublish',
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.setRoomDirectoryVisibility(widget.roomId, public: next);
      final fresh = await widget.api.getRoom(widget.roomId);
      if (!mounted) return;
      setState(() {
        _room = fresh;
        _busy = false;
      });
      showAdminMessage(
        context,
        next ? 'Published to room directory.' : 'Removed from room directory.',
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _makeRoomAdmin() async {
    if (_busy) return;
    final ctrl = TextEditingController(text: widget.api.currentUserId ?? '');
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Make room administrator'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'User ID',
            hintText: '@admin:example.org',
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
            child: const Text('Make admin'),
          ),
        ],
      ),
    );
    final userId = ctrl.text.trim();
    ctrl.dispose();
    if (ok != true || !isValidMxid(userId) || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.makeRoomAdmin(widget.roomId, userId);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Granted room admin to $userId.');
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _joinUser() async {
    if (_busy) return;
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Join user to room'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'User ID',
            hintText: '@alice:example.org',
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
            child: const Text('Join'),
          ),
        ],
      ),
    );
    final userId = ctrl.text.trim();
    ctrl.dispose();
    if (ok != true || !isValidMxid(userId) || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.joinUserToRoom(widget.roomId, userId);
      await _loadMembers();
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Joined $userId to room.');
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _purgeHistory() async {
    if (_busy) return;
    var mode = 'timestamp';
    int? cutoffTs = DateTime.now()
        .subtract(const Duration(days: 30))
        .millisecondsSinceEpoch;
    final eventCtrl = TextEditingController();
    var deleteLocal = false;

    final proceed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Purge room history'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'timestamp', label: Text('By date')),
                    ButtonSegment(value: 'event', label: Text('By event ID')),
                  ],
                  selected: {mode},
                  onSelectionChanged: (s) => setDialog(() => mode = s.first),
                ),
                const SizedBox(height: 12),
                if (mode == 'timestamp') ...[
                  Text(
                    'Purge events before: ${formatAdminTimestamp(cutoffTs)}',
                  ),
                  const SizedBox(height: 6),
                  OutlinedButton(
                    onPressed: () async {
                      final picked = await pickDateTimeMs(
                        dialogCtx,
                        initial: cutoffTs == null
                            ? null
                            : DateTime.fromMillisecondsSinceEpoch(cutoffTs!),
                      );
                      if (picked != null) setDialog(() => cutoffTs = picked);
                    },
                    child: const Text('Choose date and time'),
                  ),
                ] else
                  TextField(
                    controller: eventCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Purge up to event ID',
                      hintText: r'$event_id',
                      border: OutlineInputBorder(),
                    ),
                  ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: deleteLocal,
                  onChanged: (v) => setDialog(() => deleteLocal = v ?? false),
                  title: const Text('Also delete events sent by local users'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogCtx, true),
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
    final evId = eventCtrl.text.trim();
    eventCtrl.dispose();
    if (proceed != true || !mounted) return;
    if (mode == 'event' && evId.isEmpty) {
      showAdminMessage(context, 'Enter an event ID.');
      return;
    }

    final confirmed = await confirmTypedAction(
      context,
      title: 'Confirm history purge',
      message:
          'Permanently delete historical events in ${widget.roomId}. '
          'This cannot be undone.',
      expectedText: 'PURGE',
      confirmLabel: 'Purge history',
    );
    if (!confirmed || !mounted) return;

    setState(() => _busy = true);
    try {
      final purgeId = await widget.api.purgeHistory(
        widget.roomId,
        eventId: mode == 'event' ? evId : null,
        purgeUpToTs: mode == 'timestamp' ? cutoffTs : null,
        deleteLocalEvents: deleteLocal,
      );
      if (!mounted) return;
      setState(() {
        _busy = false;
        _purgeStatus = PurgeHistoryStatus(purgeId: purgeId, status: 'active');
      });
      showAdminMessage(context, 'History purge started ($purgeId).');
      _pollPurgeStatus(purgeId);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  void _pollPurgeStatus(String purgeId) {
    _purgePollTimer?.cancel();
    _purgePollTimer = Timer.periodic(const Duration(seconds: 3), (_) async {
      try {
        final status = await widget.api.getPurgeHistoryStatus(purgeId);
        if (!mounted) return;
        setState(() => _purgeStatus = status);
        if (!status.isActive) {
          _purgePollTimer?.cancel();
          _purgePollTimer = null;
        }
      } catch (_) {
        _purgePollTimer?.cancel();
        _purgePollTimer = null;
      }
    });
  }

  Future<void> _deleteRoom() async {
    if (_busy) return;
    var block = false;
    var purge = true;
    var forcePurge = false;
    final msgCtrl = TextEditingController();
    final newUserCtrl = TextEditingController();
    final newNameCtrl = TextEditingController();

    final opts = await showDialog<RoomDeleteOptions>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Delete room'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: block,
                  onChanged: (v) => setDialog(() => block = v ?? false),
                  title: const Text('Block room from rejoining'),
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
                const SizedBox(height: 8),
                TextField(
                  controller: newUserCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Replacement room creator (optional)',
                    hintText: '@admin:example.org',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: newNameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Replacement room name (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: msgCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Shutdown message (optional)',
                    border: OutlineInputBorder(),
                  ),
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
                  message: msgCtrl.text.trim(),
                  newRoomUserId: newUserCtrl.text.trim(),
                  roomName: newNameCtrl.text.trim(),
                ),
              ),
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
    msgCtrl.dispose();
    newUserCtrl.dispose();
    newNameCtrl.dispose();
    if (opts == null || !mounted) return;

    final confirmed = await confirmTypedAction(
      context,
      title: 'Confirm room deletion',
      message:
          'Permanently delete ${widget.roomId} and kick all local members. '
          'This cannot be undone.',
      expectedText: 'DELETE',
      confirmLabel: 'Delete room',
    );
    if (!confirmed || !mounted) return;

    setState(() => _busy = true);
    try {
      final deleteId = await widget.api.deleteRoom(widget.roomId, opts);
      if (!mounted) return;
      setState(() {
        _busy = false;
        _deleteStatus = RoomDeleteStatus(
          deleteId: deleteId,
          status: 'shutting_down',
        );
      });
      showAdminMessage(context, 'Room deletion started ($deleteId).');
      _pollDeleteStatus(deleteId);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  void _pollDeleteStatus(String deleteId) {
    _deletePollTimer?.cancel();
    _deletePollTimer = Timer.periodic(const Duration(seconds: 3), (_) async {
      try {
        final status = await widget.api.getRoomDeleteStatus(deleteId);
        if (!mounted) return;
        setState(() => _deleteStatus = status);
        if (!status.isActive) {
          _deletePollTimer?.cancel();
          _deletePollTimer = null;
        }
      } catch (_) {
        _deletePollTimer?.cancel();
        _deletePollTimer = null;
      }
    });
  }

  Future<void> _quarantineRoomMedia() async {
    if (_busy) return;
    final ok = await confirmAction(
      context,
      title: 'Quarantine room media',
      message: 'Quarantine all local and remote media in ${widget.roomId}?',
      confirm: 'Quarantine all',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      final count = await widget.api.quarantineRoomMedia(widget.roomId);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Quarantined $count media files.');
      await _loadMedia();
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _deleteSingleRoomMedia(String mxc) async {
    final parsed = parseMxcOrMediaId(
      mxc,
      defaultServerName: widget.api.homeserverName,
    );
    if (parsed == null || _busy) return;
    final ok = await confirmAction(
      context,
      title: 'Delete media',
      message: 'Permanently delete $mxc?',
      confirm: 'Delete',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.deleteMediaById(parsed.serverName, parsed.mediaId);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Media deleted.');
      await _loadMedia();
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _deleteExtremities() async {
    if (_busy) return;
    final ok = await confirmAction(
      context,
      title: 'Delete forward extremities',
      message:
          'Delete redundant forward extremities for ${widget.roomId}? '
          'The room’s latest state is preserved.',
      confirm: 'Delete extremities',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      final deleted = await widget.api.deleteForwardExtremities(widget.roomId);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Deleted $deleted forward extremities.');
      await _loadExtremities();
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  void _openUser(String userId) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => UserDetailScreen(
          backend: widget.backend,
          api: widget.api,
          palette: widget.palette,
          userId: userId,
          setSecureWindow: widget.setSecureWindow,
          onOpenRoom: (ctx, id) => Navigator.of(ctx).push(
            MaterialPageRoute<void>(
              builder: (_) => RoomDetailScreen(
                backend: widget.backend,
                api: widget.api,
                palette: widget.palette,
                roomId: id,
                setSecureWindow: widget.setSecureWindow,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openChildRoom(String roomId) {
    Navigator.of(context).push(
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
  }

  // --- Tabs ----------------------------------------------------------------

  Widget _buildOverviewTab(AppPalette p, AdminRoom room) => ListView(
    padding: const EdgeInsets.only(bottom: 32),
    children: [
      AdminSection(
        palette: p,
        title: 'Summary',
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  room.displayLabel,
                  style: TextStyle(
                    color: p.foreground,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                CopyableIdText(
                  room.roomId,
                  style: TextStyle(color: p.muted, fontSize: 12.5),
                ),
                if (room.canonicalAlias != null) ...[
                  const SizedBox(height: 2),
                  CopyableIdText(
                    room.canonicalAlias!,
                    style: TextStyle(color: p.muted, fontSize: 12.5),
                  ),
                ],
                if (room.topic != null && room.topic!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(room.topic!, style: TextStyle(color: p.foreground)),
                ],
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    AdminStatusChip(
                      palette: p,
                      label: room.isEncrypted ? 'Encrypted' : 'Unencrypted',
                      color: room.isEncrypted
                          ? const Color(0xFF4CAF50)
                          : const Color(0xFFFF8428),
                    ),
                    if (_blocked)
                      AdminStatusChip(
                        palette: p,
                        label: 'Blocked',
                        color: const Color(0xFFD7263D),
                      ),
                    if (room.public)
                      AdminStatusChip(palette: p, label: 'Public'),
                    if (room.federatable)
                      AdminStatusChip(palette: p, label: 'Federatable'),
                    if (room.isSpace)
                      AdminStatusChip(
                        palette: p,
                        label: 'Space',
                        color: const Color(0xFF4C8BF5),
                      ),
                  ],
                ),
              ],
            ),
          ),
          AdminTile(
            palette: p,
            title: 'Members',
            subtitle:
                '${room.joinedMembers} total · ${room.joinedLocalMembers} local'
                '${room.joinedLocalDevices != null ? ' · ${room.joinedLocalDevices} local devices' : ''}',
          ),
          AdminTile(
            palette: p,
            title: 'Configuration',
            subtitle:
                'Version: ${room.version ?? '—'} · State events: ${room.stateEvents}\n'
                'Join rule: ${room.joinRules ?? '—'} · Guest: ${room.guestAccess ?? '—'} · '
                'History: ${room.historyVisibility ?? '—'}',
          ),
          if (room.creator != null && room.creator!.isNotEmpty)
            AdminTile(
              palette: p,
              icon: Icons.person_outline_rounded,
              title: 'Creator',
              subtitle: room.creator,
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _openUser(room.creator!),
            ),
        ],
      ),
      if (_deleteStatus != null)
        AdminSection(
          palette: p,
          title: 'Room deletion status',
          children: [
            AdminTile(
              palette: p,
              icon: Icons.delete_sweep_outlined,
              title: 'Status: ${_deleteStatus!.status}',
              subtitle:
                  'ID: ${_deleteStatus!.deleteId}'
                  '${_deleteStatus!.kickedUsers.isNotEmpty ? ' · Kicked ${_deleteStatus!.kickedUsers.length} users' : ''}'
                  '${_deleteStatus!.error != null ? '\nError: ${_deleteStatus!.error}' : ''}',
            ),
          ],
        ),
      if (_purgeStatus != null)
        AdminSection(
          palette: p,
          title: 'History purge status',
          children: [
            AdminTile(
              palette: p,
              icon: Icons.history_rounded,
              title: 'Status: ${_purgeStatus!.status}',
              subtitle:
                  'ID: ${_purgeStatus!.purgeId}'
                  '${_purgeStatus!.error != null ? '\nError: ${_purgeStatus!.error}' : ''}',
            ),
          ],
        ),
      AdminSection(
        palette: p,
        title: 'Actions',
        children: [
          AdminTile(
            palette: p,
            icon: _blocked ? Icons.check_circle_outline : Icons.block_rounded,
            title: _blocked ? 'Unblock room' : 'Block room',
            subtitle: _blocked
                ? 'Allow local users to join this room again'
                : 'Prevent local users from joining this room',
            onTap: _busy ? null : _toggleBlock,
          ),
          AdminTile(
            palette: p,
            icon: room.public
                ? Icons.visibility_off_outlined
                : Icons.public_rounded,
            title: room.public
                ? 'Remove from room directory'
                : 'Publish in room directory',
            onTap: _busy ? null : _togglePublish,
          ),
          AdminTile(
            palette: p,
            icon: Icons.admin_panel_settings_outlined,
            title: 'Make room administrator',
            subtitle: 'Grant highest power level to a user',
            onTap: _busy ? null : _makeRoomAdmin,
          ),
          AdminTile(
            palette: p,
            icon: Icons.person_add_alt_1_outlined,
            title: 'Join user to room',
            onTap: _busy ? null : _joinUser,
          ),
          AdminTile(
            palette: p,
            icon: Icons.history_toggle_off_rounded,
            title: 'Purge history',
            subtitle: 'Irreversibly delete events before a date or event ID',
            destructive: true,
            onTap: _busy ? null : _purgeHistory,
          ),
          AdminTile(
            palette: p,
            icon: Icons.delete_forever_outlined,
            title: 'Delete room',
            subtitle: 'Kick local members and remove this room from the server',
            destructive: true,
            onTap: _busy ? null : _deleteRoom,
          ),
        ],
      ),
    ],
  );

  Widget _buildMembersTab(AppPalette p) {
    final hs = widget.api.homeserverName;
    final visible = (_members ?? const <String>[]).where((m) {
      if (!_localMembersOnly || hs == null || hs.isEmpty) return true;
      return m.endsWith(':$hs');
    }).toList();
    return ListView(
      padding: const EdgeInsets.only(bottom: 32),
      children: [
        SwitchListTile(
          title: const Text('Local members only'),
          value: _localMembersOnly,
          onChanged: (v) => setState(() => _localMembersOnly = v),
        ),
        if (_membersError != null)
          ServerAdminErrorView(
            palette: p,
            error: _membersError!,
            onRetry: _loadMembers,
          )
        else
          AdminSection(
            palette: p,
            title: 'Members (${visible.length})',
            children: [
              if (_members == null)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (visible.isEmpty)
                AdminTile(palette: p, title: 'No matching members')
              else
                for (final userId in visible)
                  ListTile(
                    leading: Icon(Icons.person_outline, color: p.secondary),
                    title: CopyableIdText(userId, maxLines: 2),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _openUser(userId),
                  ),
            ],
          ),
      ],
    );
  }

  Widget _buildStateTab(AppPalette p) => ListView(
    padding: const EdgeInsets.only(bottom: 32),
    children: [
      if (_stateError != null)
        ServerAdminErrorView(
          palette: p,
          error: _stateError!,
          onRetry: _loadState,
        )
      else
        AdminSection(
          palette: p,
          title: 'State events (${_stateEvents?.length ?? 0})',
          children: [
            if (_stateEvents == null)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_stateEvents!.isEmpty)
              AdminTile(palette: p, title: 'No state events')
            else
              for (final ev in _stateEvents!)
                ListTile(
                  title: Text(
                    ev.type,
                    style: TextStyle(
                      color: p.foreground,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    '${ev.stateKey?.isNotEmpty == true ? 'Key: ${ev.stateKey} · ' : ''}'
                    '${ev.sender}\n${formatAdminTimestamp(ev.originServerTsMs)}',
                    style: TextStyle(color: p.muted, fontSize: 12),
                  ),
                  isThreeLine: true,
                  trailing: const Icon(Icons.data_object_rounded, size: 18),
                  onTap: () => showJsonViewerDialog(
                    context,
                    palette: p,
                    title: ev.type,
                    data: ev.raw,
                  ),
                ),
          ],
        ),
    ],
  );

  String _messagePreview(RoomEventRecord ev) {
    final body = ev.content['body'];
    if (body is String && body.isNotEmpty) return body;
    final membership = ev.content['membership'];
    if (membership is String) return 'Membership: $membership';
    final name = ev.content['name'];
    if (name is String) return 'Name: $name';
    return prettyJson(ev.content);
  }

  Widget _buildMessagesTab(AppPalette p) => ListView(
    padding: const EdgeInsets.only(bottom: 32),
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            OutlinedButton.icon(
              onPressed: _messagesLoading ? null : _openMessageFilters,
              icon: const Icon(Icons.filter_list_rounded, size: 16),
              label: Text(
                (_msgFilterSender.isEmpty && _msgFilterType.isEmpty)
                    ? 'Filters'
                    : 'Filters active',
              ),
            ),
            OutlinedButton.icon(
              onPressed: _messagesLoading ? null : _jumpToDate,
              icon: const Icon(Icons.calendar_today_rounded, size: 16),
              label: const Text('Jump to date'),
            ),
            if (_msgStart != null && _msgStart!.isNotEmpty)
              TextButton(
                onPressed: _messagesLoading
                    ? null
                    : () => _loadMessages(reset: true),
                child: const Text('Latest'),
              ),
          ],
        ),
      ),
      if (_messagesError != null && _messages.isEmpty)
        ServerAdminErrorView(
          palette: p,
          error: _messagesError!,
          onRetry: () => _loadMessages(reset: true),
        )
      else if (!_messagesLoaded && _messagesLoading)
        const Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        )
      else if (_messages.isEmpty)
        AdminPlaceholder(
          palette: p,
          icon: Icons.chat_bubble_outline_rounded,
          title: 'No messages returned',
        )
      else ...[
        for (final ev in _messages)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Material(
              color: ev.eventId == _highlightedEventId
                  ? p.accent.withValues(alpha: 0.14)
                  : p.surface.withValues(alpha: 0.86),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: ev.eventId == _highlightedEventId
                      ? p.accent
                      : p.stroke,
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => _openEventContext(ev),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          Text(
                            ev.sender,
                            style: TextStyle(
                              color: p.foreground,
                              fontWeight: FontWeight.w600,
                              fontSize: 12.5,
                            ),
                          ),
                          AdminStatusChip(palette: p, label: ev.type),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _messagePreview(ev),
                        maxLines: 5,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: p.foreground, fontSize: 13),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${formatAdminTimestamp(ev.originServerTsMs)} · ${ev.eventId}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: p.muted, fontSize: 11.5),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        if (_msgEnd != null && _msgEnd!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: OutlinedButton(
                onPressed: _messagesLoading
                    ? null
                    : () => _loadMessages(reset: false, fromToken: _msgEnd),
                child: Text(
                  _messagesLoading
                      ? 'Loading…'
                      : (_msgDir == 'b' ? 'Load older' : 'Load newer'),
                ),
              ),
            ),
          ),
      ],
    ],
  );

  Widget _buildMediaTab(AppPalette p) => ListView(
    padding: const EdgeInsets.only(bottom: 32),
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: Wrap(
          spacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: _busy ? null : _quarantineRoomMedia,
              icon: const Icon(Icons.shield_outlined, size: 16),
              label: const Text('Quarantine all media'),
            ),
          ],
        ),
      ),
      if (_mediaError != null)
        ServerAdminErrorView(
          palette: p,
          error: _mediaError!,
          onRetry: _loadMedia,
        )
      else if (_roomMedia == null)
        const Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        )
      else ...[
        AdminSection(
          palette: p,
          title: 'Local media (${_roomMedia!.local.length})',
          children: [
            if (_roomMedia!.local.isEmpty)
              AdminTile(palette: p, title: 'No unencrypted local media')
            else
              for (final mxc in _roomMedia!.local)
                ListTile(
                  title: CopyableIdText(mxc, maxLines: 2),
                  trailing: IconButton(
                    tooltip: 'Delete media',
                    onPressed: _busy ? null : () => _deleteSingleRoomMedia(mxc),
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      color: Color(0xFFFF6B5E),
                    ),
                  ),
                ),
          ],
        ),
        AdminSection(
          palette: p,
          title: 'Remote media (${_roomMedia!.remote.length})',
          children: [
            if (_roomMedia!.remote.isEmpty)
              AdminTile(palette: p, title: 'No remote media')
            else
              for (final mxc in _roomMedia!.remote)
                ListTile(title: CopyableIdText(mxc, maxLines: 2)),
          ],
        ),
      ],
    ],
  );

  Widget _buildExtremitiesTab(AppPalette p) => ListView(
    padding: const EdgeInsets.only(bottom: 32),
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: Wrap(
          spacing: 8,
          children: [
            FilledButton.tonalIcon(
              onPressed:
                  (_busy ||
                      _extremities == null ||
                      _extremities!.results.isEmpty)
                  ? null
                  : _deleteExtremities,
              icon: const Icon(Icons.cleaning_services_outlined, size: 16),
              label: const Text('Delete forward extremities'),
            ),
          ],
        ),
      ),
      if (_extremitiesError != null)
        ServerAdminErrorView(
          palette: p,
          error: _extremitiesError!,
          onRetry: _loadExtremities,
        )
      else
        AdminSection(
          palette: p,
          title: 'Forward extremities (${_extremities?.count ?? 0})',
          children: [
            if (_extremities == null)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_extremities!.results.isEmpty)
              AdminTile(palette: p, title: 'No forward extremities reported')
            else
              for (final ext in _extremities!.results)
                ListTile(
                  title: CopyableIdText(ext.eventId, maxLines: 2),
                  subtitle: Text(
                    'State group: ${ext.stateGroup ?? '—'} · '
                    'Depth: ${ext.depth ?? '—'} · '
                    '${formatAdminTimestamp(ext.receivedTsMs)}',
                    style: TextStyle(color: p.muted, fontSize: 12),
                  ),
                ),
          ],
        ),
    ],
  );

  Widget _buildHierarchyTab(AppPalette p) => ListView(
    padding: const EdgeInsets.only(bottom: 32),
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: DropdownButtonFormField<int?>(
          initialValue: _hierarchyMaxDepth,
          isExpanded: true,
          decoration: const InputDecoration(
            labelText: 'Max depth',
            border: OutlineInputBorder(),
            isDense: true,
          ),
          items: const [
            DropdownMenuItem(value: null, child: Text('Unlimited')),
            DropdownMenuItem(value: 1, child: Text('1')),
            DropdownMenuItem(value: 2, child: Text('2')),
            DropdownMenuItem(value: 3, child: Text('3')),
            DropdownMenuItem(value: 5, child: Text('5')),
            DropdownMenuItem(value: 10, child: Text('10')),
          ],
          onChanged: (v) {
            setState(() => _hierarchyMaxDepth = v);
            _loadHierarchy(reset: true);
          },
        ),
      ),
      if (_hierarchyError != null)
        ServerAdminErrorView(
          palette: p,
          error: _hierarchyError!,
          onRetry: () => _loadHierarchy(reset: true),
        )
      else if (!_hierarchyLoaded)
        const Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        )
      else ...[
        AdminSection(
          palette: p,
          title: 'Hierarchy (${_hierarchyRooms.length})',
          children: [
            if (_hierarchyRooms.isEmpty)
              AdminTile(palette: p, title: 'No rooms in hierarchy')
            else
              for (final hr in _hierarchyRooms)
                ListTile(
                  leading: Icon(
                    hr.isSpace
                        ? Icons.workspaces_outline
                        : Icons.forum_outlined,
                    color: p.secondary,
                  ),
                  title: Text(
                    hr.displayLabel,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CopyableIdText(
                        hr.roomId,
                        maxLines: 1,
                        style: TextStyle(color: p.muted, fontSize: 12),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          AdminStatusChip(
                            palette: p,
                            label: hr.isSpace ? 'Space' : 'Room',
                          ),
                          if (hr.numJoinedMembers > 0)
                            AdminStatusChip(
                              palette: p,
                              label: '${hr.numJoinedMembers} members',
                            ),
                          if (hr.joinRule != null)
                            AdminStatusChip(palette: p, label: hr.joinRule!),
                        ],
                      ),
                    ],
                  ),
                  trailing: hr.roomId == widget.roomId
                      ? null
                      : const Icon(Icons.chevron_right_rounded),
                  onTap: hr.roomId == widget.roomId
                      ? null
                      : () => _openChildRoom(hr.roomId),
                ),
          ],
        ),
        if (_hierarchyNextBatch != null && _hierarchyNextBatch!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: OutlinedButton(
                onPressed: () => _loadHierarchy(reset: false),
                child: const Text('Load more'),
              ),
            ),
          ),
      ],
    ],
  );

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    if (_loading) {
      return AdminPage(
        palette: p,
        title: widget.roomId,
        busy: true,
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (_error != null || _room == null) {
      return AdminPage(
        palette: p,
        title: widget.roomId,
        body: ServerAdminErrorView(
          palette: p,
          error: _error ?? 'Room not found.',
          onRetry: _loadAll,
        ),
      );
    }
    final room = _room!;
    final tabs = <Tab>[
      const Tab(text: 'Overview'),
      const Tab(text: 'Members'),
      const Tab(text: 'State'),
      const Tab(text: 'Messages'),
      const Tab(text: 'Media'),
      const Tab(text: 'Extremities'),
      if (room.isSpace) const Tab(text: 'Hierarchy'),
    ];
    final views = <Widget>[
      _buildOverviewTab(p, room),
      _buildMembersTab(p),
      _buildStateTab(p),
      _buildMessagesTab(p),
      _buildMediaTab(p),
      _buildExtremitiesTab(p),
      if (room.isSpace) _buildHierarchyTab(p),
    ];
    return DefaultTabController(
      length: tabs.length,
      child: AdminPage(
        palette: p,
        title: room.displayLabel,
        busy: _busy,
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _busy ? null : _loadAll,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
        body: Column(
          children: [
            TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelColor: p.foreground,
              unselectedLabelColor: p.muted,
              indicatorColor: p.accent,
              tabs: tabs,
            ),
            Expanded(child: TabBarView(children: views)),
          ],
        ),
      ),
    );
  }
}
