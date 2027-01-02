// Scheduled tasks, server notices composer, and admin client config screens.
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../rooms_admin/admin_ui.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';

// ---------------------------------------------------------------------------
// Scheduled tasks
// ---------------------------------------------------------------------------

class ScheduledTasksScreen extends StatefulWidget {
  const ScheduledTasksScreen({
    super.key,
    required this.api,
    required this.palette,
  });

  final ServerAdminApi api;
  final AppPalette palette;

  @override
  State<ScheduledTasksScreen> createState() => _ScheduledTasksScreenState();
}

class _ScheduledTasksScreenState extends State<ScheduledTasksScreen> {
  List<ScheduledTask> _tasks = const [];
  bool _loading = true;
  Object? _error;

  String _status = '';
  String _actionName = '';
  String _resourceId = '';
  int? _maxTs;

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
      final tasks = await widget.api.listScheduledTasks(
        status: _status.isEmpty ? null : _status,
        actionName: _actionName.isEmpty ? null : _actionName,
        resourceId: _resourceId.isEmpty ? null : _resourceId,
        maxTimestamp: _maxTs,
      );
      if (!mounted) return;
      setState(() {
        _tasks = tasks;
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

  Future<void> _openFilters() async {
    var status = _status;
    final actionCtrl = TextEditingController(text: _actionName);
    final resourceCtrl = TextEditingController(text: _resourceId);
    var maxTs = _maxTs;

    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Filter scheduled tasks'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: status,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: '', child: Text('All')),
                    DropdownMenuItem(
                      value: 'scheduled',
                      child: Text('Scheduled'),
                    ),
                    DropdownMenuItem(value: 'active', child: Text('Active')),
                    DropdownMenuItem(
                      value: 'complete',
                      child: Text('Complete'),
                    ),
                    DropdownMenuItem(
                      value: 'cancelled',
                      child: Text('Cancelled'),
                    ),
                    DropdownMenuItem(value: 'failed', child: Text('Failed')),
                  ],
                  onChanged: (v) => setDialog(() => status = v ?? ''),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: actionCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Action name',
                    hintText: 'purge_history',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: resourceCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Resource ID',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Before date: ${maxTs == null ? 'Any' : formatAdminTimestamp(maxTs)}',
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: () async {
                        final picked = await pickDateTimeMs(dialogCtx);
                        if (picked != null) setDialog(() => maxTs = picked);
                      },
                      child: const Text('Choose date'),
                    ),
                    if (maxTs != null)
                      TextButton(
                        onPressed: () => setDialog(() => maxTs = null),
                        child: const Text('Clear'),
                      ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                actionCtrl.clear();
                resourceCtrl.clear();
                setDialog(() {
                  status = '';
                  maxTs = null;
                });
              },
              child: const Text('Reset'),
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
    final a = actionCtrl.text.trim();
    final r = resourceCtrl.text.trim();
    actionCtrl.dispose();
    resourceCtrl.dispose();
    if (ok != true || !mounted) return;
    setState(() {
      _status = status;
      _actionName = a;
      _resourceId = r;
      _maxTs = maxTs;
    });
    await _load();
  }

  Color _statusColor(String status) => switch (status) {
    'active' => const Color(0xFF4C8BF5),
    'complete' => const Color(0xFF4CAF50),
    'cancelled' => const Color(0xFFFFB238),
    'failed' => const Color(0xFFD7263D),
    _ => widget.palette.muted,
  };

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return AdminPage(
      palette: p,
      title: 'Scheduled tasks',
      busy: _loading,
      actions: [
        IconButton(
          tooltip: 'Filter',
          onPressed: _openFilters,
          icon: const Icon(Icons.filter_list_rounded),
        ),
        IconButton(
          tooltip: 'Refresh',
          onPressed: _load,
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
      body: _error != null
          ? ServerAdminErrorView(palette: p, error: _error!, onRetry: _load)
          : !_loading && _tasks.isEmpty
          ? AdminPlaceholder(
              palette: p,
              icon: Icons.schedule_rounded,
              title: 'No scheduled tasks',
            )
          : ListView(
              padding: const EdgeInsets.only(bottom: 32),
              children: [
                AdminSection(
                  palette: p,
                  title: 'Tasks (${_tasks.length})',
                  children: [
                    for (final task in _tasks)
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  task.action,
                                  style: TextStyle(
                                    color: p.foreground,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                AdminStatusChip(
                                  palette: p,
                                  label: task.status,
                                  color: _statusColor(task.status),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'ID: ${task.id} · ${formatAdminTimestamp(task.timestampMs)}',
                              style: TextStyle(color: p.muted, fontSize: 12),
                            ),
                            if (task.resourceId != null &&
                                task.resourceId!.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              CopyableIdText(
                                task.resourceId!,
                                style: TextStyle(color: p.muted, fontSize: 12),
                              ),
                            ],
                            if (task.error != null &&
                                task.error!.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                task.error!,
                                style: const TextStyle(
                                  color: Color(0xFFFF6B5E),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                            if (task.result != null) ...[
                              const SizedBox(height: 4),
                              TextButton(
                                onPressed: () => showJsonViewerDialog(
                                  context,
                                  palette: p,
                                  title: 'Task ${task.id} result',
                                  data: task.result,
                                ),
                                child: const Text('Inspect result JSON'),
                              ),
                            ],
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),
    );
  }
}

// ---------------------------------------------------------------------------
// Server notices
// ---------------------------------------------------------------------------

class ServerNoticesScreen extends StatefulWidget {
  const ServerNoticesScreen({
    super.key,
    required this.api,
    required this.palette,
  });

  final ServerAdminApi api;
  final AppPalette palette;

  @override
  State<ServerNoticesScreen> createState() => _ServerNoticesScreenState();
}

class _ServerNoticesScreenState extends State<ServerNoticesScreen> {
  final _recipientsCtrl = TextEditingController();
  final _bodyCtrl = TextEditingController();
  bool _sending = false;
  List<({String userId, String? eventId, String? error})>? _results;

  @override
  void dispose() {
    _recipientsCtrl.dispose();
    _bodyCtrl.dispose();
    super.dispose();
  }

  List<String> _parseRecipients() {
    final hs = widget.api.homeserverName;
    final raw = _recipientsCtrl.text
        .split(RegExp(r'[\s,;]+'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .map((s) => toFullMxid(s, hs))
        .toSet()
        .toList();
    return raw;
  }

  Future<void> _send() async {
    if (_sending) return;
    final recipients = _parseRecipients();
    final body = _bodyCtrl.text.trim();
    if (recipients.isEmpty) {
      showAdminMessage(context, 'Enter at least one recipient user ID.');
      return;
    }
    if (body.isEmpty) {
      showAdminMessage(context, 'Enter a notice message.');
      return;
    }
    final ok = await confirmAction(
      context,
      title: 'Send server notice',
      message:
          'Send this notice to ${recipients.length} '
          '${recipients.length == 1 ? 'user' : 'users'}?',
      confirm: 'Send',
    );
    if (!ok || !mounted) return;
    setState(() {
      _sending = true;
      _results = null;
    });
    final results = <({String userId, String? eventId, String? error})>[];
    for (final userId in recipients) {
      try {
        final eventId = await widget.api.sendServerNotice(userId, body);
        results.add((userId: userId, eventId: eventId, error: null));
      } catch (e) {
        results.add((userId: userId, eventId: null, error: errorMessageOf(e)));
      }
    }
    if (!mounted) return;
    setState(() {
      _sending = false;
      _results = results;
    });
    final failed = results.where((r) => r.error != null).length;
    showAdminMessage(
      context,
      failed == 0
          ? 'Sent to ${results.length} recipient(s).'
          : 'Sent to ${results.length - failed}; $failed failed.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return AdminPage(
      palette: p,
      title: 'Server notices',
      busy: _sending,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          AdminSection(
            palette: p,
            title: 'Compose notice',
            footer:
                'Requires server_notices to be enabled in homeserver.yaml. '
                'Sends use an idempotent transaction ID so retries cannot '
                'duplicate a message.',
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _recipientsCtrl,
                      maxLines: 3,
                      minLines: 1,
                      decoration: const InputDecoration(
                        labelText:
                            'Recipients (one per line or comma-separated)',
                        hintText: '@alice:example.org, @bob:example.org',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _bodyCtrl,
                      maxLines: 5,
                      minLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Message',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: _sending ? null : _send,
                      icon: const Icon(Icons.send_rounded, size: 18),
                      label: const Text('Send notice'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (_results != null)
            AdminSection(
              palette: p,
              title: 'Delivery results',
              children: [
                for (final r in _results!)
                  AdminTile(
                    palette: p,
                    icon: r.error == null
                        ? Icons.check_circle_outline_rounded
                        : Icons.error_outline_rounded,
                    title: r.userId,
                    subtitle: r.error ?? 'Event ${r.eventId}',
                    destructive: r.error != null,
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Admin client config
// ---------------------------------------------------------------------------

class AdminClientConfigScreen extends StatefulWidget {
  const AdminClientConfigScreen({
    super.key,
    required this.api,
    required this.palette,
  });

  final ServerAdminApi api;
  final AppPalette palette;

  @override
  State<AdminClientConfigScreen> createState() =>
      _AdminClientConfigScreenState();
}

class _AdminClientConfigScreenState extends State<AdminClientConfigScreen> {
  AdminClientConfig? _config;
  bool _loading = true;
  bool _saving = false;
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
      final config = await widget.api.getAdminClientConfig();
      if (!mounted) return;
      setState(() {
        _config = config;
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

  Future<void> _update(AdminClientConfig next) async {
    if (_saving) return;
    final ok = await confirmAction(
      context,
      title: 'Update admin client configuration',
      message:
          'Save changes to ${AdminClientConfig.eventType} in your account data?',
      confirm: 'Save',
    );
    if (!ok || !mounted) return;
    setState(() => _saving = true);
    try {
      await widget.api.setAdminClientConfig(next);
      final fresh = await widget.api.getAdminClientConfig();
      if (!mounted) return;
      setState(() {
        _config = fresh;
        _saving = false;
      });
      showAdminMessage(context, 'Admin client configuration saved.');
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final cfg = _config;
    return AdminPage(
      palette: p,
      title: 'Admin client config',
      busy: _loading || _saving,
      actions: [
        IconButton(
          tooltip: 'Refresh',
          onPressed: _saving ? null : _load,
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
      body: _error != null
          ? ServerAdminErrorView(palette: p, error: _error!, onRetry: _load)
          : cfg == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.only(bottom: 32),
              children: [
                AdminSection(
                  palette: p,
                  title: 'Synapse admin client options',
                  footer:
                      'Stored in your account data under '
                      '${AdminClientConfig.eventType}. Unknown keys set by '
                      'other tools are preserved.',
                  children: [
                    SwitchListTile(
                      title: const Text('Return soft-failed events'),
                      subtitle: const Text(
                        'Include soft-failed events in admin event queries',
                      ),
                      value: cfg.returnSoftFailedEvents,
                      onChanged: _saving
                          ? null
                          : (v) => _update(
                              cfg.copyWith(returnSoftFailedEvents: v),
                            ),
                    ),
                    SwitchListTile(
                      title: const Text('Return policy-server spammy events'),
                      subtitle: const Text(
                        'Include events flagged as spammy by a policy server',
                      ),
                      value: cfg.returnPolicyServerSpammyEvents,
                      onChanged: _saving
                          ? null
                          : (v) => _update(
                              cfg.copyWith(returnPolicyServerSpammyEvents: v),
                            ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}
