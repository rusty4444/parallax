// Event reports and user reports moderation screens.
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../rooms_admin/admin_ui.dart';
import 'fetch_event_screen.dart';
import 'room_detail_screen.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';
import 'user_detail_screen.dart';

// ---------------------------------------------------------------------------
// Event reports
// ---------------------------------------------------------------------------

class EventReportsScreen extends StatefulWidget {
  const EventReportsScreen({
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
  State<EventReportsScreen> createState() => _EventReportsScreenState();
}

class _EventReportsScreenState extends State<EventReportsScreen> {
  final List<EventReport> _reports = [];
  int? _nextToken;
  int _total = 0;
  bool _loading = true;
  bool _loadingMore = false;
  Object? _error;

  String _dir = 'b';
  String _filterUser = '';
  String _filterRoom = '';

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
      if (_loadingMore || _nextToken == null) return;
      setState(() => _loadingMore = true);
    }
    try {
      final page = await widget.api.listEventReports(
        from: reset ? 0 : _nextToken,
        limit: 50,
        dir: _dir,
        userId: _filterUser.isEmpty ? null : _filterUser,
        roomId: _filterRoom.isEmpty ? null : _filterRoom,
      );
      if (!mounted) return;
      setState(() {
        if (reset) _reports.clear();
        _reports.addAll(page.eventReports);
        _nextToken = page.nextToken;
        _total = page.total;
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

  Future<void> _openFilters() async {
    final userCtrl = TextEditingController(text: _filterUser);
    final roomCtrl = TextEditingController(text: _filterRoom);
    var dir = _dir;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Filter event reports'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'b', label: Text('Newest')),
                    ButtonSegment(value: 'f', label: Text('Oldest')),
                  ],
                  selected: {dir},
                  onSelectionChanged: (s) => setDialog(() => dir = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: userCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Reporter user ID',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: roomCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Room ID',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                userCtrl.clear();
                roomCtrl.clear();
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
    final u = userCtrl.text.trim();
    final r = roomCtrl.text.trim();
    userCtrl.dispose();
    roomCtrl.dispose();
    if (ok != true || !mounted) return;
    setState(() {
      _filterUser = u;
      _filterRoom = r;
      _dir = dir;
    });
    await _load(reset: true);
  }

  Future<void> _openDetail(int reportId) async {
    final deleted = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => EventReportDetailScreen(
          backend: widget.backend,
          api: widget.api,
          palette: widget.palette,
          reportId: reportId,
          setSecureWindow: widget.setSecureWindow,
        ),
      ),
    );
    if (deleted == true && mounted) await _load(reset: true);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return AdminPage(
      palette: p,
      title: 'Event reports',
      busy: _loading || _loadingMore,
      actions: [
        IconButton(
          tooltip: 'Filter',
          onPressed: _openFilters,
          icon: const Icon(Icons.filter_list_rounded),
        ),
        IconButton(
          tooltip: 'Fetch event',
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => FetchEventScreen(
                backend: widget.backend,
                api: widget.api,
                palette: p,
                setSecureWindow: widget.setSecureWindow,
              ),
            ),
          ),
          icon: const Icon(Icons.find_in_page_outlined),
        ),
        IconButton(
          tooltip: 'Refresh',
          onPressed: () => _load(reset: true),
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
      body: _error != null && _reports.isEmpty
          ? ServerAdminErrorView(
              palette: p,
              error: _error!,
              onRetry: () => _load(reset: true),
            )
          : !_loading && _reports.isEmpty
          ? AdminPlaceholder(
              palette: p,
              icon: Icons.flag_outlined,
              title: 'No event reports',
            )
          : ListView(
              padding: const EdgeInsets.only(bottom: 32),
              children: [
                AdminSection(
                  palette: p,
                  title: 'Reported events ($_total)',
                  children: [
                    for (final r in _reports)
                      ListTile(
                        title: Text(
                          '#${r.id} ${r.name?.isNotEmpty == true ? r.name! : r.roomId}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          'By ${r.userId} · ${formatAdminTimestamp(r.receivedTsMs)}'
                          '${r.reason != null && r.reason!.isNotEmpty ? '\n${r.reason}' : ''}',
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: p.muted, fontSize: 12),
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => _openDetail(r.id),
                      ),
                  ],
                ),
                if (_nextToken != null)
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

class EventReportDetailScreen extends StatefulWidget {
  const EventReportDetailScreen({
    super.key,
    required this.backend,
    required this.api,
    required this.palette,
    required this.reportId,
    this.setSecureWindow,
  });

  final ChatBackend backend;
  final ServerAdminApi api;
  final AppPalette palette;
  final int reportId;
  final Future<void> Function(bool enabled)? setSecureWindow;

  @override
  State<EventReportDetailScreen> createState() =>
      _EventReportDetailScreenState();
}

class _EventReportDetailScreenState extends State<EventReportDetailScreen> {
  EventReport? _report;
  bool _loading = true;
  bool _busy = false;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final report = await widget.api.getEventReport(widget.reportId);
      if (!mounted) return;
      setState(() {
        _report = report;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  Future<void> _delete() async {
    if (_busy) return;
    final ok = await confirmAction(
      context,
      title: 'Delete event report',
      message:
          'Dismiss report #${widget.reportId}? This clears the report record '
          'only and does not modify the user or event.',
      confirm: 'Delete report',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.deleteEventReport(widget.reportId);
      if (!mounted) return;
      showAdminMessage(context, 'Event report deleted.');
      Navigator.pop(context, true);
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
        ),
      ),
    );
  }

  void _openRoom(String roomId) {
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

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final report = _report;
    return AdminPage(
      palette: p,
      title: 'Event report #${widget.reportId}',
      busy: _loading || _busy,
      actions: [
        if (report != null)
          IconButton(
            tooltip: 'Delete report',
            onPressed: _busy ? null : _delete,
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: Color(0xFFFF6B5E),
            ),
          ),
      ],
      body: _error != null
          ? ServerAdminErrorView(palette: p, error: _error!, onRetry: _load)
          : report == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.only(bottom: 32),
              children: [
                AdminSection(
                  palette: p,
                  title: 'Report details',
                  children: [
                    AdminTile(
                      palette: p,
                      title: 'Received',
                      subtitle: formatAdminTimestamp(report.receivedTsMs),
                    ),
                    AdminTile(
                      palette: p,
                      title: 'Reason',
                      subtitle: report.reason?.isNotEmpty == true
                          ? report.reason
                          : 'No reason provided',
                    ),
                    if (report.score != null)
                      AdminTile(
                        palette: p,
                        title: 'Score',
                        subtitle: '${report.score}',
                      ),
                    ListTile(
                      title: const Text('Event ID'),
                      subtitle: CopyableIdText(report.eventId),
                    ),
                    AdminTile(
                      palette: p,
                      icon: Icons.forum_outlined,
                      title: 'Room',
                      subtitle: report.name?.isNotEmpty == true
                          ? '${report.name} (${report.roomId})'
                          : report.roomId,
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _openRoom(report.roomId),
                    ),
                    AdminTile(
                      palette: p,
                      icon: Icons.person_outline_rounded,
                      title: 'Event sender',
                      subtitle: report.sender,
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _openUser(report.sender),
                    ),
                    AdminTile(
                      palette: p,
                      icon: Icons.flag_outlined,
                      title: 'Reporter',
                      subtitle: report.userId,
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _openUser(report.userId),
                    ),
                  ],
                ),
                if (report.eventJson != null)
                  JsonViewerCard(
                    palette: p,
                    title: 'Reported event JSON',
                    data: report.eventJson,
                  ),
              ],
            ),
    );
  }
}

// ---------------------------------------------------------------------------
// User reports
// ---------------------------------------------------------------------------

class UserReportsScreen extends StatefulWidget {
  const UserReportsScreen({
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
  State<UserReportsScreen> createState() => _UserReportsScreenState();
}

class _UserReportsScreenState extends State<UserReportsScreen> {
  final List<UserReport> _reports = [];
  int? _nextToken;
  int _total = 0;
  bool _loading = true;
  bool _loadingMore = false;
  Object? _error;

  String _dir = 'b';
  String _filterReporter = '';
  String _filterTarget = '';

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
      if (_loadingMore || _nextToken == null) return;
      setState(() => _loadingMore = true);
    }
    try {
      final page = await widget.api.listUserReports(
        from: reset ? 0 : _nextToken,
        limit: 50,
        dir: _dir,
        userId: _filterReporter.isEmpty ? null : _filterReporter,
        targetUserId: _filterTarget.isEmpty ? null : _filterTarget,
      );
      if (!mounted) return;
      setState(() {
        if (reset) _reports.clear();
        _reports.addAll(page.userReports);
        _nextToken = page.nextToken;
        _total = page.total;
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

  Future<void> _openFilters() async {
    final reporterCtrl = TextEditingController(text: _filterReporter);
    final targetCtrl = TextEditingController(text: _filterTarget);
    var dir = _dir;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Filter user reports'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'b', label: Text('Newest')),
                    ButtonSegment(value: 'f', label: Text('Oldest')),
                  ],
                  selected: {dir},
                  onSelectionChanged: (s) => setDialog(() => dir = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: reporterCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Reporter user ID',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: targetCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Reported user ID',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                reporterCtrl.clear();
                targetCtrl.clear();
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
    final r = reporterCtrl.text.trim();
    final t = targetCtrl.text.trim();
    reporterCtrl.dispose();
    targetCtrl.dispose();
    if (ok != true || !mounted) return;
    setState(() {
      _filterReporter = r;
      _filterTarget = t;
      _dir = dir;
    });
    await _load(reset: true);
  }

  Future<void> _openDetail(int reportId) async {
    final deleted = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => UserReportDetailScreen(
          backend: widget.backend,
          api: widget.api,
          palette: widget.palette,
          reportId: reportId,
          setSecureWindow: widget.setSecureWindow,
        ),
      ),
    );
    if (deleted == true && mounted) await _load(reset: true);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return AdminPage(
      palette: p,
      title: 'User reports',
      busy: _loading || _loadingMore,
      actions: [
        IconButton(
          tooltip: 'Filter',
          onPressed: _openFilters,
          icon: const Icon(Icons.filter_list_rounded),
        ),
        IconButton(
          tooltip: 'Refresh',
          onPressed: () => _load(reset: true),
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
      body: _error != null && _reports.isEmpty
          ? ServerAdminErrorView(
              palette: p,
              error: _error!,
              onRetry: () => _load(reset: true),
            )
          : !_loading && _reports.isEmpty
          ? AdminPlaceholder(
              palette: p,
              icon: Icons.report_outlined,
              title: 'No user reports',
            )
          : ListView(
              padding: const EdgeInsets.only(bottom: 32),
              children: [
                AdminSection(
                  palette: p,
                  title: 'Reported users ($_total)',
                  children: [
                    for (final r in _reports)
                      ListTile(
                        title: Text(
                          '#${r.id} ${r.targetUserId}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          'By ${r.userId} · ${formatAdminTimestamp(r.receivedTsMs)}'
                          '${r.reason != null && r.reason!.isNotEmpty ? '\n${r.reason}' : ''}',
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: p.muted, fontSize: 12),
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => _openDetail(r.id),
                      ),
                  ],
                ),
                if (_nextToken != null)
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

class UserReportDetailScreen extends StatefulWidget {
  const UserReportDetailScreen({
    super.key,
    required this.backend,
    required this.api,
    required this.palette,
    required this.reportId,
    this.setSecureWindow,
  });

  final ChatBackend backend;
  final ServerAdminApi api;
  final AppPalette palette;
  final int reportId;
  final Future<void> Function(bool enabled)? setSecureWindow;

  @override
  State<UserReportDetailScreen> createState() => _UserReportDetailScreenState();
}

class _UserReportDetailScreenState extends State<UserReportDetailScreen> {
  UserReport? _report;
  bool _loading = true;
  bool _busy = false;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final report = await widget.api.getUserReport(widget.reportId);
      if (!mounted) return;
      setState(() {
        _report = report;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  Future<void> _delete() async {
    if (_busy) return;
    final ok = await confirmAction(
      context,
      title: 'Delete user report',
      message:
          'Dismiss report #${widget.reportId}? This clears the report only '
          'and does not modify either account.',
      confirm: 'Delete report',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.deleteUserReport(widget.reportId);
      if (!mounted) return;
      showAdminMessage(context, 'User report deleted.');
      Navigator.pop(context, true);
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
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final report = _report;
    return AdminPage(
      palette: p,
      title: 'User report #${widget.reportId}',
      busy: _loading || _busy,
      actions: [
        if (report != null)
          IconButton(
            tooltip: 'Delete report',
            onPressed: _busy ? null : _delete,
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: Color(0xFFFF6B5E),
            ),
          ),
      ],
      body: _error != null
          ? ServerAdminErrorView(palette: p, error: _error!, onRetry: _load)
          : report == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.only(bottom: 32),
              children: [
                AdminSection(
                  palette: p,
                  title: 'Report details',
                  children: [
                    AdminTile(
                      palette: p,
                      title: 'Received',
                      subtitle: formatAdminTimestamp(report.receivedTsMs),
                    ),
                    AdminTile(
                      palette: p,
                      title: 'Reason',
                      subtitle: report.reason?.isNotEmpty == true
                          ? report.reason
                          : 'No reason provided',
                    ),
                    AdminTile(
                      palette: p,
                      icon: Icons.person_outline_rounded,
                      title: 'Reported user',
                      subtitle: report.targetUserId,
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _openUser(report.targetUserId),
                    ),
                    AdminTile(
                      palette: p,
                      icon: Icons.flag_outlined,
                      title: 'Reporter',
                      subtitle: report.userId,
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _openUser(report.userId),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}
