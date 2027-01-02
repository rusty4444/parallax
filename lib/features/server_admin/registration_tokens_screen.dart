// Synapse registration tokens management (list, filter, create, edit, delete).
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../rooms_admin/admin_ui.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';

class RegistrationTokensScreen extends StatefulWidget {
  const RegistrationTokensScreen({
    super.key,
    required this.api,
    required this.palette,
  });

  final ServerAdminApi api;
  final AppPalette palette;

  @override
  State<RegistrationTokensScreen> createState() =>
      _RegistrationTokensScreenState();
}

class _RegistrationTokensScreenState extends State<RegistrationTokensScreen> {
  List<RegistrationToken> _tokens = const [];
  bool? _validFilter = true; // true = valid, false = invalid, null = all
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
      final tokens = await widget.api.listRegistrationTokens(
        valid: _validFilter,
      );
      if (!mounted) return;
      setState(() {
        _tokens = tokens;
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

  Future<void> _createToken() async {
    if (_busy) return;
    final tokenCtrl = TextEditingController();
    final lengthCtrl = TextEditingController();
    final usesCtrl = TextEditingController();
    int? expiryMs;

    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Create registration token'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: tokenCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Token (blank to auto-generate)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: lengthCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Generated length (max 64)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: usesCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Uses allowed (blank for unlimited)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Expiry: ${expiryMs == null ? 'Never' : formatAdminTimestamp(expiryMs)}',
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: () async {
                        final picked = await pickDateTimeMs(
                          dialogCtx,
                          initial: DateTime.now().add(const Duration(days: 7)),
                        );
                        if (picked != null) setDialog(() => expiryMs = picked);
                      },
                      child: const Text('Set expiry'),
                    ),
                    if (expiryMs != null)
                      TextButton(
                        onPressed: () => setDialog(() => expiryMs = null),
                        child: const Text('Clear'),
                      ),
                  ],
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
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
    final rawToken = tokenCtrl.text.trim();
    final rawLen = int.tryParse(lengthCtrl.text.trim());
    final rawUses = int.tryParse(usesCtrl.text.trim());
    tokenCtrl.dispose();
    lengthCtrl.dispose();
    usesCtrl.dispose();
    if (ok != true || !mounted) return;

    setState(() => _busy = true);
    try {
      final created = await widget.api.createRegistrationToken(
        token: rawToken.isEmpty ? null : rawToken,
        length: rawToken.isEmpty ? rawLen : null,
        usesAllowed: rawUses,
        expiryTimeMs: expiryMs,
      );
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Created token ${created.token}.');
      await _load();
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _editToken(RegistrationToken existing) async {
    if (_busy) return;
    final usesCtrl = TextEditingController(
      text: existing.usesAllowed?.toString() ?? '',
    );
    int? expiryMs = existing.expiryTimeMs;
    var clearExpiry = false;

    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: Text('Edit ${existing.token}'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Completed: ${existing.completed} · Pending: ${existing.pending}',
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: usesCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Uses allowed (blank for unlimited)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Expiry: ${expiryMs == null ? 'Never' : formatAdminTimestamp(expiryMs)}',
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: () async {
                        final picked = await pickDateTimeMs(
                          dialogCtx,
                          initial: expiryMs == null
                              ? DateTime.now().add(const Duration(days: 7))
                              : DateTime.fromMillisecondsSinceEpoch(expiryMs!),
                        );
                        if (picked != null) {
                          setDialog(() {
                            expiryMs = picked;
                            clearExpiry = false;
                          });
                        }
                      },
                      child: const Text('Change expiry'),
                    ),
                    if (expiryMs != null)
                      TextButton(
                        onPressed: () => setDialog(() {
                          expiryMs = null;
                          clearExpiry = true;
                        }),
                        child: const Text('Remove expiry'),
                      ),
                  ],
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
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    final usesText = usesCtrl.text.trim();
    usesCtrl.dispose();
    if (ok != true || !mounted) return;
    final usesAllowed = usesText.isEmpty ? null : int.tryParse(usesText);
    if (usesText.isNotEmpty && usesAllowed == null) {
      showAdminMessage(context, 'Enter a valid number for uses allowed.');
      return;
    }

    setState(() => _busy = true);
    try {
      await widget.api.updateRegistrationToken(
        existing.token,
        usesAllowed: usesAllowed,
        clearUsesAllowed: usesText.isEmpty && existing.usesAllowed != null,
        expiryTimeMs: expiryMs,
        clearExpiryTime: clearExpiry && existing.expiryTimeMs != null,
      );
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Token updated.');
      await _load();
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _deleteToken(RegistrationToken token) async {
    if (_busy) return;
    final ok = await confirmAction(
      context,
      title: 'Delete registration token',
      message:
          'Permanently delete token "${token.token}"? This cannot be undone.',
      confirm: 'Delete',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.deleteRegistrationToken(token.token);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Token deleted.');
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
    return AdminPage(
      palette: p,
      title: 'Registration tokens',
      busy: _loading || _busy,
      actions: [
        IconButton(
          tooltip: 'Create token',
          onPressed: _busy ? null : _createToken,
          icon: const Icon(Icons.add_rounded),
        ),
        IconButton(
          tooltip: 'Refresh',
          onPressed: _busy ? null : _load,
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
            child: Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                ChoiceChip(
                  label: const Text('Valid'),
                  selected: _validFilter == true,
                  onSelected: (_) {
                    setState(() => _validFilter = true);
                    _load();
                  },
                ),
                ChoiceChip(
                  label: const Text('All'),
                  selected: _validFilter == null,
                  onSelected: (_) {
                    setState(() => _validFilter = null);
                    _load();
                  },
                ),
                ChoiceChip(
                  label: const Text('Invalid'),
                  selected: _validFilter == false,
                  onSelected: (_) {
                    setState(() => _validFilter = false);
                    _load();
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: _error != null
                ? ServerAdminErrorView(
                    palette: p,
                    error: _error!,
                    onRetry: _load,
                  )
                : !_loading && _tokens.isEmpty
                ? AdminPlaceholder(
                    palette: p,
                    icon: Icons.vpn_key_outlined,
                    title: 'No registration tokens',
                    message: 'Tap + to create an invite token.',
                  )
                : ListView(
                    padding: const EdgeInsets.only(bottom: 32),
                    children: [
                      AdminSection(
                        palette: p,
                        title: 'Tokens (${_tokens.length})',
                        children: [
                          for (final t in _tokens)
                            ListTile(
                              title: CopyableIdText(
                                t.token,
                                style: TextStyle(
                                  color: p.foreground,
                                  fontFamily: 'monospace',
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                'Used: ${t.completed}/${t.usesAllowed?.toString() ?? '∞'}'
                                '${t.pending > 0 ? ' (${t.pending} pending)' : ''}\n'
                                'Expires: ${t.expiryTimeMs == null ? 'Never' : formatAdminTimestamp(t.expiryTimeMs)}',
                                style: TextStyle(color: p.muted, fontSize: 12),
                              ),
                              isThreeLine: true,
                              trailing: PopupMenuButton<String>(
                                enabled: !_busy,
                                onSelected: (v) {
                                  if (v == 'copy') {
                                    copyToClipboard(
                                      context,
                                      t.token,
                                      label: 'Token copied.',
                                    );
                                  } else if (v == 'edit') {
                                    _editToken(t);
                                  } else if (v == 'delete') {
                                    _deleteToken(t);
                                  }
                                },
                                itemBuilder: (_) => const [
                                  PopupMenuItem(
                                    value: 'copy',
                                    child: Text('Copy token'),
                                  ),
                                  PopupMenuItem(
                                    value: 'edit',
                                    child: Text('Edit'),
                                  ),
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Text('Delete'),
                                  ),
                                ],
                              ),
                              onTap: () => _editToken(t),
                            ),
                        ],
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
