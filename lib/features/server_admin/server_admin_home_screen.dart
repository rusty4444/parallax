// Server management home screen: shows server name, Synapse version, and
// navigation tiles to every Synapse administration section.
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../rooms_admin/admin_ui.dart';
import 'federation_screens.dart';
import 'fetch_event_screen.dart';
import 'media_tools_screen.dart';
import 'registration_tokens_screen.dart';
import 'reports_screens.dart';
import 'room_detail_screen.dart';
import 'room_directory_screen.dart';
import 'rooms_list_screen.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';
import 'server_ops_screens.dart';
import 'statistics_screen.dart';
import 'users_list_screen.dart';

class ServerAdminHomeScreen extends StatefulWidget {
  const ServerAdminHomeScreen({
    super.key,
    required this.backend,
    required this.palette,
    this.setSecureWindow,
  });

  final ChatBackend backend;
  final AppPalette palette;
  final Future<void> Function(bool enabled)? setSecureWindow;

  @override
  State<ServerAdminHomeScreen> createState() => _ServerAdminHomeScreenState();
}

class _ServerAdminHomeScreenState extends State<ServerAdminHomeScreen> {
  ServerAdminApi? get _api => serverAdminFeaturesOf(widget.backend);

  ServerVersion? _version;
  Object? _versionError;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final api = _api;
    if (api == null) {
      setState(() {
        _loading = false;
        _versionError = const ServerAdminException(
          error: 'Server management is unavailable for this account.',
        );
      });
      return;
    }
    setState(() {
      _loading = true;
      _versionError = null;
    });
    try {
      final version = await api.getServerVersion();
      if (!mounted) return;
      setState(() {
        _version = version;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _versionError = e;
        _loading = false;
      });
    }
  }

  void _open(Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final api = _api;
    final p = widget.palette;
    if (api == null) {
      return AdminPage(
        palette: p,
        title: 'Server management',
        body: AdminPlaceholder(
          palette: p,
          icon: Icons.dns_outlined,
          title: 'Unavailable',
          message: 'Server management requires a Synapse homeserver session.',
        ),
      );
    }

    final serverName = api.homeserverName ?? 'Homeserver';
    return AdminPage(
      palette: p,
      title: 'Server management',
      busy: _loading,
      actions: [
        IconButton(
          tooltip: 'Refresh',
          onPressed: _loading ? null : _load,
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          AdminSection(
            palette: p,
            title: 'Homeserver',
            children: [
              AdminTile(
                palette: p,
                icon: Icons.dns_outlined,
                title: serverName,
                subtitle: _version != null
                    ? 'Synapse ${_version!.serverVersion}'
                          '${_version!.pythonVersion != null ? ' · Python ${_version!.pythonVersion}' : ''}'
                    : _versionError != null
                    ? errorMessageOf(_versionError!)
                    : 'Loading server version…',
              ),
            ],
          ),
          AdminSection(
            palette: p,
            title: 'Accounts and rooms',
            children: [
              AdminTile(
                key: const ValueKey('serverAdmin.users'),
                palette: p,
                icon: Icons.people_outline_rounded,
                title: 'Users',
                subtitle: 'Browse, create, edit, lookup and import accounts',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _open(
                  UsersListScreen(
                    backend: widget.backend,
                    api: api,
                    palette: p,
                    setSecureWindow: widget.setSecureWindow,
                    onOpenRoom: (ctx, roomId) => Navigator.of(ctx).push(
                      MaterialPageRoute<void>(
                        builder: (_) => RoomDetailScreen(
                          backend: widget.backend,
                          api: api,
                          palette: p,
                          roomId: roomId,
                          setSecureWindow: widget.setSecureWindow,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              AdminTile(
                key: const ValueKey('serverAdmin.rooms'),
                palette: p,
                icon: Icons.forum_outlined,
                title: 'Rooms',
                subtitle: 'Inspect, moderate, purge history and delete rooms',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _open(
                  RoomsListScreen(
                    backend: widget.backend,
                    api: api,
                    palette: p,
                    setSecureWindow: widget.setSecureWindow,
                  ),
                ),
              ),
              AdminTile(
                key: const ValueKey('serverAdmin.roomDirectory'),
                palette: p,
                icon: Icons.public_outlined,
                title: 'Room directory',
                subtitle: 'Published rooms on this server',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _open(
                  RoomDirectoryScreen(
                    backend: widget.backend,
                    api: api,
                    palette: p,
                    setSecureWindow: widget.setSecureWindow,
                  ),
                ),
              ),
              AdminTile(
                key: const ValueKey('serverAdmin.fetchEvent'),
                palette: p,
                icon: Icons.find_in_page_outlined,
                title: 'Fetch event',
                subtitle: 'Look up any event by ID',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _open(
                  FetchEventScreen(
                    backend: widget.backend,
                    api: api,
                    palette: p,
                    setSecureWindow: widget.setSecureWindow,
                  ),
                ),
              ),
            ],
          ),
          AdminSection(
            palette: p,
            title: 'Moderation and access',
            children: [
              AdminTile(
                key: const ValueKey('serverAdmin.eventReports'),
                palette: p,
                icon: Icons.flag_outlined,
                title: 'Event reports',
                subtitle: 'Review and dismiss reported messages',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _open(
                  EventReportsScreen(
                    backend: widget.backend,
                    api: api,
                    palette: p,
                    setSecureWindow: widget.setSecureWindow,
                  ),
                ),
              ),
              AdminTile(
                key: const ValueKey('serverAdmin.userReports'),
                palette: p,
                icon: Icons.report_outlined,
                title: 'User reports',
                subtitle: 'Review and dismiss reported users',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _open(
                  UserReportsScreen(
                    backend: widget.backend,
                    api: api,
                    palette: p,
                    setSecureWindow: widget.setSecureWindow,
                  ),
                ),
              ),
              AdminTile(
                key: const ValueKey('serverAdmin.registrationTokens'),
                palette: p,
                icon: Icons.vpn_key_outlined,
                title: 'Registration tokens',
                subtitle: 'Create, edit and delete invite tokens',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () =>
                    _open(RegistrationTokensScreen(api: api, palette: p)),
              ),
              AdminTile(
                key: const ValueKey('serverAdmin.serverNotices'),
                palette: p,
                icon: Icons.campaign_outlined,
                title: 'Server notices',
                subtitle: 'Send administrative notices to users',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _open(ServerNoticesScreen(api: api, palette: p)),
              ),
            ],
          ),
          AdminSection(
            palette: p,
            title: 'Storage, federation and server',
            children: [
              AdminTile(
                key: const ValueKey('serverAdmin.mediaTools'),
                palette: p,
                icon: Icons.perm_media_outlined,
                title: 'Media tools',
                subtitle: 'Look up, quarantine, protect and purge media',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _open(MediaToolsScreen(api: api, palette: p)),
              ),
              AdminTile(
                key: const ValueKey('serverAdmin.statistics'),
                palette: p,
                icon: Icons.bar_chart_rounded,
                title: 'Statistics',
                subtitle: 'Users’ media usage and largest rooms',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _open(
                  StatisticsScreen(
                    backend: widget.backend,
                    api: api,
                    palette: p,
                    setSecureWindow: widget.setSecureWindow,
                  ),
                ),
              ),
              AdminTile(
                key: const ValueKey('serverAdmin.federation'),
                palette: p,
                icon: Icons.hub_outlined,
                title: 'Federation',
                subtitle: 'Remote server status, rooms and reconnect',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _open(
                  FederationDestinationsScreen(
                    backend: widget.backend,
                    api: api,
                    palette: p,
                    setSecureWindow: widget.setSecureWindow,
                  ),
                ),
              ),
              AdminTile(
                key: const ValueKey('serverAdmin.scheduledTasks'),
                palette: p,
                icon: Icons.schedule_rounded,
                title: 'Scheduled tasks',
                subtitle: 'Inspect background Synapse jobs',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _open(ScheduledTasksScreen(api: api, palette: p)),
              ),
              AdminTile(
                key: const ValueKey('serverAdmin.clientConfig'),
                palette: p,
                icon: Icons.tune_rounded,
                title: 'Admin client config',
                subtitle: 'Soft-failed and policy-server event toggles',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () =>
                    _open(AdminClientConfigScreen(api: api, palette: p)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
