// Federation destinations list and detail screens.
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../rooms_admin/admin_ui.dart';
import 'room_detail_screen.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';

class FederationDestinationsScreen extends StatefulWidget {
  const FederationDestinationsScreen({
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
  State<FederationDestinationsScreen> createState() =>
      _FederationDestinationsScreenState();
}

class _FederationDestinationsScreenState
    extends State<FederationDestinationsScreen> {
  final _searchCtrl = TextEditingController();
  final List<FederationDestination> _destinations = [];
  String? _nextToken;
  int _total = 0;
  bool _loading = true;
  bool _loadingMore = false;
  bool _busy = false;
  Object? _error;

  String _search = '';
  String _orderBy = 'destination';
  String _dir = 'f';

  @override
  void initState() {
    super.initState();
    _load(reset: true);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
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
      final page = await widget.api.listFederationDestinations(
        from: reset ? 0 : int.tryParse(_nextToken ?? ''),
        limit: 50,
        destination: _search.isEmpty ? null : _search,
        orderBy: _orderBy,
        dir: _dir,
      );
      if (!mounted) return;
      setState(() {
        if (reset) _destinations.clear();
        _destinations.addAll(page.destinations);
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

  Future<void> _resetConnection(String destination) async {
    if (_busy) return;
    final ok = await confirmAction(
      context,
      title: 'Reset federation connection',
      message:
          'Clear retry backoff and attempt to reconnect to $destination now?',
      confirm: 'Reconnect',
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.resetDestinationConnection(destination);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Connection reset for $destination.');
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
      title: 'Federation',
      busy: _loading || _loadingMore || _busy,
      actions: [
        IconButton(
          tooltip: 'Refresh',
          onPressed: _busy ? null : () => _load(reset: true),
          icon: const Icon(Icons.refresh_rounded),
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
                  controller: _searchCtrl,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (v) {
                    setState(() => _search = v.trim());
                    _load(reset: true);
                  },
                  decoration: InputDecoration(
                    hintText: 'Search remote server',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _search.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _search = '');
                              _load(reset: true);
                            },
                            icon: const Icon(Icons.clear_rounded),
                          ),
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: _orderBy,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Sort by',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'destination',
                      child: Text('Server', overflow: TextOverflow.ellipsis),
                    ),
                    DropdownMenuItem(
                      value: 'failure_ts',
                      child: Text(
                        'Failure time',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'retry_last_ts',
                      child: Text(
                        'Last retry',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'retry_interval',
                      child: Text(
                        'Retry interval',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'last_successful_stream_ordering',
                      child: Text(
                        'Stream ordering',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() => _orderBy = v);
                    _load(reset: true);
                  },
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ActionChip(
                      label: Text(_dir == 'f' ? 'Ascending' : 'Descending'),
                      onPressed: () {
                        setState(() => _dir = _dir == 'f' ? 'b' : 'f');
                        _load(reset: true);
                      },
                    ),
                    Text(
                      '$_total servers',
                      style: TextStyle(color: p.muted, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: _error != null && _destinations.isEmpty
                ? ServerAdminErrorView(
                    palette: p,
                    error: _error!,
                    onRetry: () => _load(reset: true),
                  )
                : !_loading && _destinations.isEmpty
                ? AdminPlaceholder(
                    palette: p,
                    icon: Icons.hub_outlined,
                    title: 'No federation destinations',
                  )
                : ListView(
                    padding: const EdgeInsets.only(bottom: 32),
                    children: [
                      AdminSection(
                        palette: p,
                        children: [
                          for (final dest in _destinations)
                            ListTile(
                              leading: Icon(
                                dest.isFailing
                                    ? Icons.error_outline_rounded
                                    : Icons.check_circle_outline_rounded,
                                color: dest.isFailing
                                    ? const Color(0xFFFF6B5E)
                                    : const Color(0xFF4CAF50),
                              ),
                              title: CopyableIdText(
                                dest.destination,
                                maxLines: 2,
                                style: TextStyle(
                                  color: p.foreground,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                dest.isFailing
                                    ? 'Failing since ${formatAdminTimestamp(dest.failureTsMs)} · '
                                          'Retry ${formatAdminDurationMs(dest.retryIntervalMs)}'
                                    : 'Healthy · Stream ${dest.lastSuccessfulStreamOrdering ?? '—'}',
                                style: TextStyle(color: p.muted, fontSize: 12),
                              ),
                              trailing: dest.canResetConnection
                                  ? IconButton(
                                      tooltip: 'Reconnect',
                                      onPressed: _busy
                                          ? null
                                          : () => _resetConnection(
                                              dest.destination,
                                            ),
                                      icon: const Icon(Icons.autorenew_rounded),
                                    )
                                  : const Icon(Icons.chevron_right_rounded),
                              onTap: () async {
                                await Navigator.of(context).push<void>(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        FederationDestinationDetailScreen(
                                          backend: widget.backend,
                                          api: widget.api,
                                          palette: p,
                                          destination: dest.destination,
                                          setSecureWindow:
                                              widget.setSecureWindow,
                                        ),
                                  ),
                                );
                                if (mounted) await _load(reset: true);
                              },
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
                              child: Text(
                                _loadingMore ? 'Loading…' : 'Load more',
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class FederationDestinationDetailScreen extends StatefulWidget {
  const FederationDestinationDetailScreen({
    super.key,
    required this.backend,
    required this.api,
    required this.palette,
    required this.destination,
    this.setSecureWindow,
  });

  final ChatBackend backend;
  final ServerAdminApi api;
  final AppPalette palette;
  final String destination;
  final Future<void> Function(bool enabled)? setSecureWindow;

  @override
  State<FederationDestinationDetailScreen> createState() =>
      _FederationDestinationDetailScreenState();
}

class _FederationDestinationDetailScreenState
    extends State<FederationDestinationDetailScreen> {
  FederationDestination? _detail;
  final List<DestinationRoom> _rooms = [];
  String? _roomsNextToken;
  int _roomsTotal = 0;
  bool _loading = true;
  bool _loadingMore = false;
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
      final detail = await widget.api.getFederationDestination(
        widget.destination,
      );
      final roomsPage = await widget.api.listDestinationRooms(
        widget.destination,
        from: 0,
        limit: 50,
      );
      if (!mounted) return;
      setState(() {
        _detail = detail;
        _rooms
          ..clear()
          ..addAll(roomsPage.rooms);
        _roomsNextToken = roomsPage.nextToken;
        _roomsTotal = roomsPage.total;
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

  Future<void> _loadMoreRooms() async {
    if (_loadingMore || _roomsNextToken == null) return;
    setState(() => _loadingMore = true);
    try {
      final page = await widget.api.listDestinationRooms(
        widget.destination,
        from: int.tryParse(_roomsNextToken!),
        limit: 50,
      );
      if (!mounted) return;
      setState(() {
        _rooms.addAll(page.rooms);
        _roomsNextToken = page.nextToken;
        _roomsTotal = page.total;
        _loadingMore = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loadingMore = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _resetConnection() async {
    if (_busy) return;
    final ok = await confirmAction(
      context,
      title: 'Reset federation connection',
      message: 'Reset retry backoff and reconnect to ${widget.destination}?',
      confirm: 'Reconnect',
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.resetDestinationConnection(widget.destination);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Connection reset requested.');
      await _load();
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final d = _detail;
    return AdminPage(
      palette: p,
      title: widget.destination,
      busy: _loading || _busy,
      actions: [
        if (d != null && d.canResetConnection)
          IconButton(
            tooltip: 'Reset connection',
            onPressed: _busy ? null : _resetConnection,
            icon: const Icon(Icons.autorenew_rounded),
          ),
        IconButton(
          tooltip: 'Refresh',
          onPressed: _busy ? null : _load,
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
      body: _error != null
          ? ServerAdminErrorView(palette: p, error: _error!, onRetry: _load)
          : d == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.only(bottom: 32),
              children: [
                AdminSection(
                  palette: p,
                  title: 'Connection status',
                  children: [
                    AdminTile(
                      palette: p,
                      title: 'Destination',
                      subtitle: d.destination,
                    ),
                    AdminTile(
                      palette: p,
                      title: 'Failure started',
                      subtitle: formatAdminTimestamp(d.failureTsMs),
                    ),
                    AdminTile(
                      palette: p,
                      title: 'Last retry',
                      subtitle: formatAdminTimestamp(d.retryLastTsMs),
                    ),
                    AdminTile(
                      palette: p,
                      title: 'Retry interval',
                      subtitle: formatAdminDurationMs(d.retryIntervalMs),
                    ),
                    AdminTile(
                      palette: p,
                      title: 'Last successful stream ordering',
                      subtitle:
                          d.lastSuccessfulStreamOrdering?.toString() ?? '—',
                    ),
                    if (d.canResetConnection)
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: FilledButton.icon(
                          onPressed: _busy ? null : _resetConnection,
                          icon: const Icon(Icons.autorenew_rounded, size: 18),
                          label: const Text('Reset connection'),
                        ),
                      ),
                  ],
                ),
                AdminSection(
                  palette: p,
                  title: 'Shared rooms ($_roomsTotal)',
                  children: [
                    if (_rooms.isEmpty)
                      AdminTile(palette: p, title: 'No shared rooms')
                    else
                      for (final r in _rooms)
                        ListTile(
                          title: CopyableIdText(r.roomId, maxLines: 2),
                          subtitle: Text(
                            'Stream ordering: ${r.streamOrdering ?? '—'}',
                            style: TextStyle(color: p.muted, fontSize: 12),
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => RoomDetailScreen(
                                backend: widget.backend,
                                api: widget.api,
                                palette: p,
                                roomId: r.roomId,
                                setSecureWindow: widget.setSecureWindow,
                              ),
                            ),
                          ),
                        ),
                  ],
                ),
                if (_roomsNextToken != null)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Center(
                      child: OutlinedButton(
                        onPressed: _loadingMore ? null : _loadMoreRooms,
                        child: Text(_loadingMore ? 'Loading…' : 'Load more'),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
