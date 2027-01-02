// Server statistics: users' media usage and largest rooms by database size.
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../rooms_admin/admin_ui.dart';
import 'room_detail_screen.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';
import 'user_detail_screen.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({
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
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  final _searchCtrl = TextEditingController();
  final List<UserMediaStatistic> _userStats = [];
  int? _userNextToken;
  int _userTotal = 0;
  bool _userLoading = true;
  bool _userLoadingMore = false;
  Object? _userError;

  String _search = '';
  String _orderBy = 'media_length';
  String _dir = 'b';

  List<DatabaseRoomStatistic>? _dbRooms;
  bool _dbLoading = true;
  Object? _dbError;
  bool _dbNotPopulated = false;

  @override
  void initState() {
    super.initState();
    _loadUserMedia(reset: true);
    _loadDbRooms();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadUserMedia({required bool reset}) async {
    if (reset) {
      setState(() {
        _userLoading = true;
        _userError = null;
      });
    } else {
      if (_userLoadingMore || _userNextToken == null) return;
      setState(() => _userLoadingMore = true);
    }
    try {
      final page = await widget.api.listUserMediaStatistics(
        from: reset ? 0 : _userNextToken,
        limit: 50,
        orderBy: _orderBy,
        dir: _dir,
        searchTerm: _search.isEmpty ? null : _search,
      );
      if (!mounted) return;
      setState(() {
        if (reset) _userStats.clear();
        _userStats.addAll(page.users);
        _userNextToken = page.nextToken;
        _userTotal = page.total;
        _userLoading = false;
        _userLoadingMore = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _userError = e;
        _userLoading = false;
        _userLoadingMore = false;
      });
    }
  }

  Future<void> _loadDbRooms() async {
    setState(() {
      _dbLoading = true;
      _dbError = null;
      _dbNotPopulated = false;
    });
    try {
      final rooms = await widget.api.listDatabaseRoomStatistics();
      if (!mounted) return;
      setState(() {
        _dbRooms = rooms;
        _dbLoading = false;
      });
    } on ServerAdminException catch (e) {
      if (!mounted) return;
      if (e.statusCode == 500) {
        // Synapse returns HTTP 500 before its background stats job populates
        // the room size table (element-hq/synapse#19561).
        setState(() {
          _dbRooms = const [];
          _dbNotPopulated = true;
          _dbLoading = false;
        });
        return;
      }
      setState(() {
        _dbError = e;
        _dbLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _dbError = e;
        _dbLoading = false;
      });
    }
  }

  Widget _buildUserMediaTab(AppPalette p) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _searchCtrl,
              textInputAction: TextInputAction.search,
              onSubmitted: (v) {
                setState(() => _search = v.trim());
                _loadUserMedia(reset: true);
              },
              decoration: InputDecoration(
                hintText: 'Search users',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _search.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => _search = '');
                          _loadUserMedia(reset: true);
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
                  value: 'media_length',
                  child: Text('Size', overflow: TextOverflow.ellipsis),
                ),
                DropdownMenuItem(
                  value: 'media_count',
                  child: Text('File count', overflow: TextOverflow.ellipsis),
                ),
                DropdownMenuItem(
                  value: 'user_id',
                  child: Text('User ID', overflow: TextOverflow.ellipsis),
                ),
                DropdownMenuItem(
                  value: 'displayname',
                  child: Text('Display name', overflow: TextOverflow.ellipsis),
                ),
              ],
              onChanged: (v) {
                if (v == null) return;
                setState(() => _orderBy = v);
                _loadUserMedia(reset: true);
              },
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ActionChip(
                  label: Text(_dir == 'b' ? 'Descending' : 'Ascending'),
                  onPressed: () {
                    setState(() => _dir = _dir == 'b' ? 'f' : 'b');
                    _loadUserMedia(reset: true);
                  },
                ),
                Text(
                  '$_userTotal users',
                  style: TextStyle(color: p.muted, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
      Expanded(
        child: _userError != null && _userStats.isEmpty
            ? ServerAdminErrorView(
                palette: p,
                error: _userError!,
                onRetry: () => _loadUserMedia(reset: true),
              )
            : !_userLoading && _userStats.isEmpty
            ? AdminPlaceholder(
                palette: p,
                icon: Icons.bar_chart_rounded,
                title: 'No media usage data',
              )
            : ListView(
                padding: const EdgeInsets.only(bottom: 32),
                children: [
                  AdminSection(
                    palette: p,
                    children: [
                      for (final stat in _userStats)
                        ListTile(
                          title: Text(
                            stat.displayname?.isNotEmpty == true
                                ? stat.displayname!
                                : stat.userId,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CopyableIdText(
                                stat.userId,
                                maxLines: 1,
                                style: TextStyle(color: p.muted, fontSize: 12),
                              ),
                              Text(
                                '${stat.mediaCount} files · ${formatAdminBytes(stat.mediaLength)}',
                                style: TextStyle(color: p.muted, fontSize: 12),
                              ),
                            ],
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => UserDetailScreen(
                                backend: widget.backend,
                                api: widget.api,
                                palette: p,
                                userId: stat.userId,
                                setSecureWindow: widget.setSecureWindow,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (_userNextToken != null)
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Center(
                        child: OutlinedButton(
                          onPressed: _userLoadingMore
                              ? null
                              : () => _loadUserMedia(reset: false),
                          child: Text(
                            _userLoadingMore ? 'Loading…' : 'Load more',
                          ),
                        ),
                      ),
                    ),
                ],
              ),
      ),
    ],
  );

  Widget _buildDbRoomsTab(AppPalette p) {
    if (_dbLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_dbError != null) {
      return ServerAdminErrorView(
        palette: p,
        error: _dbError!,
        onRetry: _loadDbRooms,
      );
    }
    final rooms = _dbRooms ?? const [];
    if (rooms.isEmpty) {
      return AdminPlaceholder(
        palette: p,
        icon: Icons.storage_rounded,
        title: 'No room size estimates yet',
        message: _dbNotPopulated
            ? 'Synapse’s background statistics table has not been populated yet.'
            : 'Room database size estimates are available on PostgreSQL servers.',
        onRetry: _loadDbRooms,
      );
    }
    return ListView(
      padding: const EdgeInsets.only(bottom: 32),
      children: [
        AdminSection(
          palette: p,
          title: 'Largest rooms by estimated database size',
          footer:
              'Estimates come from PostgreSQL planner statistics and exclude '
              'uploaded media.',
          children: [
            for (final stat in rooms)
              ListTile(
                title: CopyableIdText(stat.roomId, maxLines: 2),
                subtitle: Text(
                  formatAdminBytes(stat.estimatedSize),
                  style: TextStyle(color: p.muted),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => RoomDetailScreen(
                      backend: widget.backend,
                      api: widget.api,
                      palette: p,
                      roomId: stat.roomId,
                      setSecureWindow: widget.setSecureWindow,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return DefaultTabController(
      length: 2,
      child: AdminPage(
        palette: p,
        title: 'Statistics',
        busy: _userLoading || _dbLoading,
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: () {
              _loadUserMedia(reset: true);
              _loadDbRooms();
            },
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
              tabs: const [
                Tab(text: 'User media'),
                Tab(text: 'Largest rooms'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [_buildUserMediaTab(p), _buildDbRoomsTab(p)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
