// Synapse users list screen: search, filters, sorting, pagination, role badges,
// lookup by 3PID / auth provider, multi-select bulk actions, and CSV import.
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../rooms_admin/admin_ui.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';
import 'user_create_screen.dart';
import 'user_csv_import_screen.dart';
import 'user_detail_screen.dart';

enum _TriState { all, only, exclude }

class UsersListScreen extends StatefulWidget {
  const UsersListScreen({
    super.key,
    required this.backend,
    required this.api,
    required this.palette,
    this.setSecureWindow,
    this.onOpenRoom,
  });

  final ChatBackend backend;
  final ServerAdminApi api;
  final AppPalette palette;
  final Future<void> Function(bool enabled)? setSecureWindow;
  final void Function(BuildContext context, String roomId)? onOpenRoom;

  @override
  State<UsersListScreen> createState() => _UsersListScreenState();
}

class _UsersListScreenState extends State<UsersListScreen> {
  final _searchController = TextEditingController();
  final List<AdminUser> _users = [];
  final Set<String> _selected = {};

  SystemManagedMatcher _managedMatcher = SystemManagedMatcher.empty;
  String? _nextToken;
  int _total = 0;
  bool _loading = true;
  bool _loadingMore = false;
  bool _busy = false;
  bool _selectionMode = false;
  Object? _error;

  String _search = '';
  _TriState _guests = _TriState.all;
  _TriState _deactivated = _TriState.all;
  _TriState _locked = _TriState.all;
  _TriState _suspended = _TriState.all;
  _TriState _admins = _TriState.all;
  _TriState _systemUsers = _TriState.all;
  String? _userType;
  String _orderBy = 'name';
  String _dir = 'f';

  static const _sortOptions = <(String, String)>[
    ('name', 'User ID'),
    ('displayname', 'Display name'),
    ('creation_ts', 'Created'),
    ('last_seen_ts', 'Last seen'),
    ('admin', 'Admin'),
    ('is_guest', 'Guest'),
    ('deactivated', 'Deactivated'),
    ('shadow_banned', 'Shadow-banned'),
  ];

  @override
  void initState() {
    super.initState();
    _initLoad();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _initLoad() async {
    try {
      final matcher = await widget.api.getSystemManagedMatcher();
      if (!mounted) return;
      _managedMatcher = matcher;
    } catch (_) {}
    if (!mounted) return;
    await _load(reset: true);
  }

  bool? _triToBool(_TriState state) => switch (state) {
    _TriState.all => null,
    _TriState.only => true,
    _TriState.exclude => false,
  };

  UserListQuery _buildQuery({String? from}) => UserListQuery(
    from: from,
    limit: 50,
    name: _search.isEmpty ? null : _search,
    guests: _triToBool(_guests),
    deactivated: _triToBool(_deactivated),
    locked: _triToBool(_locked),
    suspended: _triToBool(_suspended),
    admins: _triToBool(_admins),
    userType: _userType,
    orderBy: _orderBy,
    dir: _dir,
  );

  Future<void> _load({required bool reset}) async {
    if (reset) {
      setState(() {
        _loading = true;
        _error = null;
        _selected.clear();
      });
    } else {
      if (_loadingMore || _nextToken == null) return;
      setState(() => _loadingMore = true);
    }
    try {
      final page = await widget.api.listUsers(
        _buildQuery(from: reset ? null : _nextToken),
      );
      if (!mounted) return;
      setState(() {
        if (reset) _users.clear();
        _users.addAll(page.users);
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

  List<AdminUser> get _visibleUsers {
    if (_systemUsers == _TriState.all || _managedMatcher.isEmpty) {
      return _users;
    }
    final wantManaged = _systemUsers == _TriState.only;
    return [
      for (final u in _users)
        if (_managedMatcher.matches(u.name) == wantManaged) u,
    ];
  }

  int get _activeFilterCount {
    var count = 0;
    if (_guests != _TriState.all) count++;
    if (_deactivated != _TriState.all) count++;
    if (_locked != _TriState.all) count++;
    if (_suspended != _TriState.all) count++;
    if (_admins != _TriState.all) count++;
    if (_systemUsers != _TriState.all) count++;
    if (_userType != null && _userType!.isNotEmpty) count++;
    return count;
  }

  Future<void> _openFilters() async {
    var guests = _guests;
    var deactivated = _deactivated;
    var locked = _locked;
    var suspended = _suspended;
    var admins = _admins;
    var systemUsers = _systemUsers;
    var userType = _userType ?? '';
    var orderBy = _orderBy;
    var dir = _dir;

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
                  'Filter and sort users',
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
                _triDropdown(
                  'Admins',
                  admins,
                  (v) => setSheet(() => admins = v),
                ),
                const SizedBox(height: 8),
                _triDropdown(
                  'Deactivated',
                  deactivated,
                  (v) => setSheet(() => deactivated = v),
                ),
                const SizedBox(height: 8),
                _triDropdown(
                  'Locked',
                  locked,
                  (v) => setSheet(() => locked = v),
                ),
                const SizedBox(height: 8),
                _triDropdown(
                  'Suspended',
                  suspended,
                  (v) => setSheet(() => suspended = v),
                ),
                const SizedBox(height: 8),
                _triDropdown(
                  'Guests',
                  guests,
                  (v) => setSheet(() => guests = v),
                ),
                if (_managedMatcher.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  _triDropdown(
                    'System-managed',
                    systemUsers,
                    (v) => setSheet(() => systemUsers = v),
                  ),
                ],
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: userType,
                  decoration: const InputDecoration(
                    labelText: 'User type',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: '', child: Text('All types')),
                    DropdownMenuItem(value: 'bot', child: Text('Bot')),
                    DropdownMenuItem(value: 'support', child: Text('Support')),
                  ],
                  onChanged: (v) => setSheet(() => userType = v ?? ''),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => setSheet(() {
                        guests = _TriState.all;
                        deactivated = _TriState.all;
                        locked = _TriState.all;
                        suspended = _TriState.all;
                        admins = _TriState.all;
                        systemUsers = _TriState.all;
                        userType = '';
                        orderBy = 'name';
                        dir = 'f';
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
      _guests = guests;
      _deactivated = deactivated;
      _locked = locked;
      _suspended = suspended;
      _admins = admins;
      _systemUsers = systemUsers;
      _userType = userType.isEmpty ? null : userType;
      _orderBy = orderBy;
      _dir = dir;
    });
    await _load(reset: true);
  }

  Widget _triDropdown(
    String label,
    _TriState value,
    ValueChanged<_TriState> onChanged,
  ) => DropdownButtonFormField<_TriState>(
    initialValue: value,
    decoration: InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
    ),
    items: const [
      DropdownMenuItem(value: _TriState.all, child: Text('All')),
      DropdownMenuItem(value: _TriState.only, child: Text('Only matching')),
      DropdownMenuItem(value: _TriState.exclude, child: Text('Exclude')),
    ],
    onChanged: (v) {
      if (v != null) onChanged(v);
    },
  );

  Future<void> _openLookupDialog() async {
    var mode = 'threepid';
    var medium = 'email';
    final field1 = TextEditingController();
    final field2 = TextEditingController();

    final submitted = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Look up user'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'threepid', label: Text('3PID')),
                    ButtonSegment(value: 'auth', label: Text('Auth provider')),
                  ],
                  selected: {mode},
                  onSelectionChanged: (s) => setDialog(() => mode = s.first),
                ),
                const SizedBox(height: 12),
                if (mode == 'threepid') ...[
                  DropdownButtonFormField<String>(
                    initialValue: medium,
                    decoration: const InputDecoration(
                      labelText: 'Medium',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'email', child: Text('Email')),
                      DropdownMenuItem(
                        value: 'msisdn',
                        child: Text('Phone (MSISDN)'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setDialog(() => medium = v);
                    },
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: field1,
                    decoration: const InputDecoration(
                      labelText: 'Address',
                      hintText: 'alice@example.org',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ] else ...[
                  TextField(
                    controller: field1,
                    decoration: const InputDecoration(
                      labelText: 'Provider ID',
                      hintText: 'oidc-keycloak',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: field2,
                    decoration: const InputDecoration(
                      labelText: 'External user ID',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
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
              child: const Text('Look up'),
            ),
          ],
        ),
      ),
    );
    final v1 = field1.text.trim();
    final v2 = field2.text.trim();
    field1.dispose();
    field2.dispose();
    if (submitted != true || !mounted) return;
    if (v1.isEmpty || (mode == 'auth' && v2.isEmpty)) {
      showAdminMessage(context, 'Enter all required lookup fields.');
      return;
    }

    setState(() => _busy = true);
    try {
      final userId = mode == 'threepid'
          ? await widget.api.findUserByThreepid(medium, v1)
          : await widget.api.findUserByAuthProvider(v1, v2);
      if (!mounted) return;
      setState(() => _busy = false);
      if (userId.isEmpty) {
        showAdminMessage(context, 'No matching user found.');
        return;
      }
      await _openUserDetail(userId);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _openUserDetail(String userId) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => UserDetailScreen(
          backend: widget.backend,
          api: widget.api,
          palette: widget.palette,
          userId: userId,
          managedMatcher: _managedMatcher,
          setSecureWindow: widget.setSecureWindow,
          onOpenRoom: widget.onOpenRoom,
        ),
      ),
    );
    if (!mounted) return;
    await _load(reset: true);
  }

  Future<void> _openCreateUser() async {
    final createdUserId = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (_) =>
            UserCreateScreen(api: widget.api, palette: widget.palette),
      ),
    );
    if (!mounted) return;
    if (createdUserId != null) {
      await _load(reset: true);
      if (!mounted) return;
      await _openUserDetail(createdUserId);
    }
  }

  Future<void> _openCsvImport() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) =>
            UserCsvImportScreen(api: widget.api, palette: widget.palette),
      ),
    );
    if (!mounted) return;
    await _load(reset: true);
  }

  // --- Bulk actions --------------------------------------------------------

  Future<void> _bulkSendNotice() async {
    if (_busy || _selected.isEmpty) return;
    final body = await askServerNoticeBody(
      context,
      recipientSummary: '${_selected.length} selected users',
    );
    if (body == null || body.isEmpty || !mounted) return;
    final targets = _selected.toList();
    setState(() => _busy = true);
    var ok = 0;
    var failed = 0;
    String? lastError;
    for (final userId in targets) {
      try {
        await widget.api.sendServerNotice(userId, body);
        ok++;
      } catch (e) {
        failed++;
        lastError = errorMessageOf(e);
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
          ? 'Sent server notice to $ok users.'
          : 'Sent to $ok users; $failed failed ($lastError).',
    );
  }

  Future<void> _bulkDeactivate({required bool erase}) async {
    if (_busy || _selected.isEmpty) return;
    final me = widget.api.currentUserId;
    if (me != null && _selected.contains(me)) {
      showAdminMessage(
        context,
        'You cannot deactivate or erase your own administrator account.',
      );
      return;
    }
    if (_selected.any(_managedMatcher.matches)) {
      showAdminMessage(
        context,
        'System-managed accounts cannot be deactivated or erased in bulk.',
      );
      return;
    }
    final count = _selected.length;
    final verb = erase ? 'Erase' : 'Deactivate';
    final confirmed = await confirmTypedAction(
      context,
      title: '$verb $count users',
      message: erase
          ? 'Permanently erase $count accounts and purge their messages and '
                'media. This cannot be undone.'
          : 'Deactivate $count accounts, invalidating their sessions and '
                'removing them from rooms.',
      expectedText: '$count',
      confirmLabel: '$verb $count',
      inputHint: 'Type $count to confirm',
    );
    if (!confirmed || !mounted) return;
    final targets = _selected.toList();
    setState(() => _busy = true);
    var ok = 0;
    var failed = 0;
    String? lastError;
    for (final userId in targets) {
      try {
        await widget.api.deactivateUser(userId, erase: erase);
        ok++;
      } catch (e) {
        failed++;
        lastError = errorMessageOf(e);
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
          ? '${erase ? 'Erased' : 'Deactivated'} $ok users.'
          : '${erase ? 'Erased' : 'Deactivated'} $ok; $failed failed ($lastError).',
    );
    await _load(reset: true);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final visible = _visibleUsers;

    return AdminPage(
      palette: p,
      title: _selectionMode ? '${_selected.length} selected' : 'Users',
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
        else ...[
          IconButton(
            tooltip: 'Create user',
            onPressed: _busy ? null : _openCreateUser,
            icon: const Icon(Icons.person_add_alt_1_rounded),
          ),
          PopupMenuButton<String>(
            tooltip: 'More user actions',
            enabled: !_busy,
            onSelected: (value) {
              switch (value) {
                case 'lookup':
                  _openLookupDialog();
                case 'csv':
                  _openCsvImport();
                case 'select':
                  setState(() => _selectionMode = true);
                case 'refresh':
                  _load(reset: true);
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: 'lookup',
                child: Text('Look up by 3PID / SSO'),
              ),
              PopupMenuItem(value: 'csv', child: Text('CSV import')),
              PopupMenuItem(value: 'select', child: Text('Select multiple')),
              PopupMenuItem(value: 'refresh', child: Text('Refresh')),
            ],
          ),
        ],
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
                    hintText: 'Search by name or user ID',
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
                  onSubmitted: (value) {
                    setState(() => _search = value.trim());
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
                spacing: 8,
                runSpacing: 6,
                children: [
                  FilledButton.tonalIcon(
                    onPressed: _busy ? null : _bulkSendNotice,
                    icon: const Icon(Icons.campaign_outlined, size: 18),
                    label: const Text('Notice'),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: _busy
                        ? null
                        : () => _bulkDeactivate(erase: false),
                    icon: const Icon(Icons.person_off_outlined, size: 18),
                    label: const Text('Deactivate'),
                  ),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFD7263D),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _busy
                        ? null
                        : () => _bulkDeactivate(erase: true),
                    icon: const Icon(Icons.delete_forever_outlined, size: 18),
                    label: const Text('Erase'),
                  ),
                ],
              ),
            ),
          Expanded(
            child: _error != null && _users.isEmpty
                ? ServerAdminErrorView(
                    palette: p,
                    error: _error!,
                    onRetry: () => _load(reset: true),
                  )
                : !_loading && visible.isEmpty
                ? AdminPlaceholder(
                    palette: p,
                    icon: Icons.people_outline_rounded,
                    title: 'No users found',
                    message: 'Try adjusting your search or filters.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 32),
                    itemCount: visible.length + (_nextToken != null ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == visible.length) {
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
                      final user = visible[index];
                      final isManaged = _managedMatcher.matches(user.name);
                      final badge = userRoleBadgeFor(
                        userId: user.name,
                        currentUserId: widget.api.currentUserId,
                        homeserverName: widget.api.homeserverName,
                        isAdmin: user.admin,
                        userType: user.userType,
                        isSystemManaged: isManaged,
                      );
                      final selected = _selected.contains(user.name);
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
                                  _selected.remove(user.name);
                                } else {
                                  _selected.add(user.name);
                                }
                              });
                            },
                            onTap: () {
                              if (_selectionMode) {
                                setState(() {
                                  if (selected) {
                                    _selected.remove(user.name);
                                  } else {
                                    _selected.add(user.name);
                                  }
                                });
                              } else {
                                _openUserDetail(user.name);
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
                                      onChanged: (v) {
                                        setState(() {
                                          if (v == true) {
                                            _selected.add(user.name);
                                          } else {
                                            _selected.remove(user.name);
                                          }
                                        });
                                      },
                                    )
                                  else
                                    UserBadgeAvatar(
                                      backend: widget.backend,
                                      palette: p,
                                      userId: user.name,
                                      displayName: user.displayLabel,
                                      badge: badge,
                                      avatarUrl: user.avatarUrl,
                                    ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          user.displayLabel,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: p.foreground,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        CopyableIdText(
                                          user.name,
                                          maxLines: 2,
                                          style: TextStyle(
                                            color: p.muted,
                                            fontSize: 12.5,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Wrap(
                                          spacing: 6,
                                          runSpacing: 4,
                                          children: [
                                            if (user.admin)
                                              AdminStatusChip(
                                                palette: p,
                                                label: 'Admin',
                                                color: const Color(0xFFFFB238),
                                              ),
                                            if (isManaged)
                                              AdminStatusChip(
                                                palette: p,
                                                label: 'System',
                                                color: const Color(0xFF4C8BF5),
                                              ),
                                            if (user.isGuest)
                                              AdminStatusChip(
                                                palette: p,
                                                label: 'Guest',
                                              ),
                                            if (user.locked)
                                              AdminStatusChip(
                                                palette: p,
                                                label: 'Locked',
                                                color: const Color(0xFFFF8428),
                                              ),
                                            if (user.suspended)
                                              AdminStatusChip(
                                                palette: p,
                                                label: 'Suspended',
                                                color: const Color(0xFFFF8428),
                                              ),
                                            if (user.shadowBanned)
                                              AdminStatusChip(
                                                palette: p,
                                                label: 'Shadow-banned',
                                                color: const Color(0xFF9B72CF),
                                              ),
                                            if (user.deactivated)
                                              AdminStatusChip(
                                                palette: p,
                                                label: 'Deactivated',
                                                color: const Color(0xFFD7263D),
                                              ),
                                            if (user.erased)
                                              AdminStatusChip(
                                                palette: p,
                                                label: 'Erased',
                                                color: const Color(0xFFD7263D),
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
