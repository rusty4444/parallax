// Fetch any Matrix event by ID via GET /_synapse/admin/v1/fetch_event/<event_id>.
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../rooms_admin/admin_ui.dart';
import 'room_detail_screen.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';
import 'user_detail_screen.dart';

class FetchEventScreen extends StatefulWidget {
  const FetchEventScreen({
    super.key,
    required this.backend,
    required this.api,
    required this.palette,
    this.initialEventId,
    this.setSecureWindow,
  });

  final ChatBackend backend;
  final ServerAdminApi api;
  final AppPalette palette;
  final String? initialEventId;
  final Future<void> Function(bool enabled)? setSecureWindow;

  @override
  State<FetchEventScreen> createState() => _FetchEventScreenState();
}

class _FetchEventScreenState extends State<FetchEventScreen> {
  late final _controller = TextEditingController(
    text: widget.initialEventId ?? '',
  );
  RoomEventRecord? _event;
  bool _loading = false;
  Object? _error;

  @override
  void initState() {
    super.initState();
    if (widget.initialEventId != null &&
        widget.initialEventId!.trim().isNotEmpty) {
      _fetch();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _fetch() async {
    final id = _controller.text.trim();
    if (id.isEmpty || _loading) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final event = await widget.api.fetchEvent(id);
      if (!mounted) return;
      setState(() {
        _event = event;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _event = null;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final ev = _event;
    return AdminPage(
      palette: p,
      title: 'Fetch event',
      busy: _loading,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          AdminSection(
            palette: p,
            title: 'Event lookup',
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (_) => _fetch(),
                      decoration: const InputDecoration(
                        labelText: 'Event ID',
                        hintText: r'$event_id',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    FilledButton(
                      onPressed: _loading ? null : _fetch,
                      child: const Text('Fetch event'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (_error != null)
            ServerAdminErrorView(palette: p, error: _error!, onRetry: _fetch)
          else if (ev != null) ...[
            AdminSection(
              palette: p,
              title: 'Summary',
              children: [
                AdminTile(palette: p, title: 'Type', subtitle: ev.type),
                AdminTile(
                  palette: p,
                  title: 'Timestamp',
                  subtitle: formatAdminTimestamp(ev.originServerTsMs),
                ),
                if (ev.sender.isNotEmpty)
                  AdminTile(
                    palette: p,
                    icon: Icons.person_outline_rounded,
                    title: 'Sender',
                    subtitle: ev.sender,
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => UserDetailScreen(
                          backend: widget.backend,
                          api: widget.api,
                          palette: p,
                          userId: ev.sender,
                          setSecureWindow: widget.setSecureWindow,
                        ),
                      ),
                    ),
                  ),
                if (ev.roomId != null && ev.roomId!.isNotEmpty)
                  AdminTile(
                    palette: p,
                    icon: Icons.forum_outlined,
                    title: 'Room',
                    subtitle: ev.roomId,
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => RoomDetailScreen(
                          backend: widget.backend,
                          api: widget.api,
                          palette: p,
                          roomId: ev.roomId!,
                          setSecureWindow: widget.setSecureWindow,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            JsonViewerCard(palette: p, title: 'Event JSON', data: ev.raw),
          ],
        ],
      ),
    );
  }
}
