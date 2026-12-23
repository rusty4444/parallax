// Create a Synapse user account via PUT /_synapse/admin/v2/users/<user_id>.
import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../rooms_admin/admin_ui.dart';
import 'server_admin_api.dart';
import 'server_admin_csv.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';

class UserCreateScreen extends StatefulWidget {
  const UserCreateScreen({super.key, required this.api, required this.palette});

  final ServerAdminApi api;
  final AppPalette palette;

  @override
  State<UserCreateScreen> createState() => _UserCreateScreenState();
}

class _UserCreateScreenState extends State<UserCreateScreen> {
  final _localpart = TextEditingController();
  final _displayname = TextEditingController();
  final _password = TextEditingController();
  final _customType = TextEditingController();
  final List<UserThreepid> _threepids = [];
  final List<UserExternalId> _externalIds = [];

  bool _admin = false;
  bool _obscurePassword = true;
  String _userType = '';
  bool _checkingAvailability = false;
  UsernameAvailability? _availability;
  bool _submitting = false;

  @override
  void dispose() {
    _localpart.dispose();
    _displayname.dispose();
    _password.dispose();
    _customType.dispose();
    super.dispose();
  }

  String get _fullMxid =>
      toFullMxid(_localpart.text.trim(), widget.api.homeserverName);

  Future<void> _checkAvailability() async {
    final raw = localpartOfMxid(_localpart.text.trim());
    if (raw.isEmpty || _checkingAvailability) return;
    setState(() {
      _checkingAvailability = true;
      _availability = null;
    });
    try {
      final result = await widget.api.checkUsernameAvailable(raw);
      if (!mounted) return;
      setState(() {
        _availability = result;
        _checkingAvailability = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _checkingAvailability = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _addThreepid() async {
    var medium = 'email';
    final address = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Add third-party ID'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: medium,
                isExpanded: true,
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
                controller: address,
                decoration: const InputDecoration(
                  labelText: 'Address',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogCtx, true),
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
    final addr = address.text.trim();
    address.dispose();
    if (ok == true && addr.isNotEmpty && mounted) {
      setState(() {
        _threepids.add(UserThreepid(medium: medium, address: addr));
      });
    }
  }

  Future<void> _addExternalId() async {
    final provider = TextEditingController();
    final extId = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Add external SSO ID'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: provider,
              decoration: const InputDecoration(
                labelText: 'Auth provider',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: extId,
              decoration: const InputDecoration(
                labelText: 'External ID',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogCtx, true),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    final p = provider.text.trim();
    final e = extId.text.trim();
    provider.dispose();
    extId.dispose();
    if (ok == true && p.isNotEmpty && e.isNotEmpty && mounted) {
      setState(() {
        _externalIds.add(UserExternalId(authProvider: p, externalId: e));
      });
    }
  }

  Future<void> _submit() async {
    if (_submitting) return;
    final mxid = _fullMxid;
    if (!isValidMxid(mxid)) {
      showAdminMessage(context, 'Enter a valid username or Matrix ID.');
      return;
    }
    final confirmed = await confirmAction(
      context,
      title: 'Create user',
      message:
          'Create account $mxid${_admin ? ' as a server administrator' : ''}?',
      confirm: 'Create',
    );
    if (!confirmed || !mounted) return;
    setState(() => _submitting = true);
    try {
      final resolvedType = _userType == 'custom'
          ? _customType.text.trim()
          : _userType;
      await widget.api.upsertUser(
        mxid,
        UserUpsertPayload(
          password: _password.text.isEmpty ? null : _password.text,
          displayname: _displayname.text.trim().isEmpty
              ? null
              : _displayname.text.trim(),
          admin: _admin,
          userType: resolvedType.isEmpty ? null : resolvedType,
          threepids: _threepids.isEmpty ? null : List.of(_threepids),
          externalIds: _externalIds.isEmpty ? null : List.of(_externalIds),
        ),
      );
      if (!mounted) return;
      showAdminMessage(context, 'Created $mxid.');
      Navigator.pop(context, mxid);
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    return AdminPage(
      palette: p,
      title: 'Create user',
      busy: _submitting || _checkingAvailability,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          AdminSection(
            palette: p,
            title: 'Account',
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _localpart,
                      onChanged: (_) => setState(() => _availability = null),
                      decoration: const InputDecoration(
                        labelText: 'Username (localpart)',
                        hintText: 'alice',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (_localpart.text.trim().isNotEmpty)
                          CopyableIdText(
                            _fullMxid,
                            style: TextStyle(color: p.muted, fontSize: 12.5),
                          ),
                        OutlinedButton(
                          onPressed:
                              _checkingAvailability ||
                                  _localpart.text.trim().isEmpty
                              ? null
                              : _checkAvailability,
                          child: const Text('Check availability'),
                        ),
                      ],
                    ),
                    if (_availability != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        _availability!.available
                            ? 'Username is available.'
                            : 'Unavailable: ${_availability!.error ?? _availability!.errcode ?? 'in use'}',
                        style: TextStyle(
                          color: _availability!.available
                              ? const Color(0xFF4CAF50)
                              : const Color(0xFFFF6B5E),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    TextField(
                      controller: _displayname,
                      decoration: const InputDecoration(
                        labelText: 'Display name (optional)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _password,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          tooltip: _obscurePassword
                              ? 'Show password'
                              : 'Hide password',
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () {
                            setState(() {
                              _password.text = generateSecurePassword();
                              _obscurePassword = false;
                            });
                          },
                          icon: const Icon(Icons.key_rounded, size: 16),
                          label: const Text(
                            'Generate password',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (_password.text.isNotEmpty)
                          TextButton.icon(
                            onPressed: () => copyToClipboard(
                              context,
                              _password.text,
                              label: 'Password copied.',
                            ),
                            icon: const Icon(Icons.copy_rounded, size: 16),
                            label: const Text('Copy'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _userType,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'User type',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(value: '', child: Text('Regular')),
                        DropdownMenuItem(value: 'bot', child: Text('Bot')),
                        DropdownMenuItem(
                          value: 'support',
                          child: Text('Support'),
                        ),
                        DropdownMenuItem(
                          value: 'custom',
                          child: Text('Custom…'),
                        ),
                      ],
                      onChanged: (v) => setState(() => _userType = v ?? ''),
                    ),
                    if (_userType == 'custom') ...[
                      const SizedBox(height: 10),
                      TextField(
                        controller: _customType,
                        decoration: const InputDecoration(
                          labelText: 'Custom user type',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SwitchListTile(
                title: const Text('Server administrator'),
                subtitle: const Text('Grant full Synapse admin API access'),
                value: _admin,
                onChanged: _submitting
                    ? null
                    : (v) => setState(() => _admin = v),
              ),
            ],
          ),
          AdminSection(
            palette: p,
            title: 'Third-party IDs',
            children: [
              for (var i = 0; i < _threepids.length; i++)
                AdminTile(
                  palette: p,
                  icon: Icons.alternate_email_rounded,
                  title: _threepids[i].address,
                  subtitle: _threepids[i].medium,
                  trailing: IconButton(
                    tooltip: 'Remove',
                    onPressed: () => setState(() => _threepids.removeAt(i)),
                    icon: const Icon(Icons.delete_outline_rounded),
                  ),
                ),
              AdminTile(
                palette: p,
                icon: Icons.add_rounded,
                title: 'Add third-party ID',
                onTap: _addThreepid,
              ),
            ],
          ),
          AdminSection(
            palette: p,
            title: 'External SSO IDs',
            children: [
              for (var i = 0; i < _externalIds.length; i++)
                AdminTile(
                  palette: p,
                  icon: Icons.badge_outlined,
                  title: _externalIds[i].externalId,
                  subtitle: _externalIds[i].authProvider,
                  trailing: IconButton(
                    tooltip: 'Remove',
                    onPressed: () => setState(() => _externalIds.removeAt(i)),
                    icon: const Icon(Icons.delete_outline_rounded),
                  ),
                ),
              AdminTile(
                palette: p,
                icon: Icons.add_rounded,
                title: 'Add external ID',
                onTap: _addExternalId,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: FilledButton(
              onPressed: _submitting ? null : _submit,
              child: const Text('Create user'),
            ),
          ),
        ],
      ),
    );
  }
}
