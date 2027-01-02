// Synapse user detail screen with six tabs: Profile, Security & Actions,
// Devices & Whois, Rooms, Media, and Advanced (pushers, rate limits,
// experimental features, account data).
import 'dart:async';

import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../rooms_admin/admin_ui.dart';
import 'server_admin_api.dart';
import 'server_admin_csv.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';

class UserDetailScreen extends StatefulWidget {
  const UserDetailScreen({
    super.key,
    required this.backend,
    required this.api,
    required this.palette,
    required this.userId,
    this.managedMatcher = SystemManagedMatcher.empty,
    this.setSecureWindow,
    this.onOpenRoom,
  });

  final ChatBackend backend;
  final ServerAdminApi api;
  final AppPalette palette;
  final String userId;
  final SystemManagedMatcher managedMatcher;
  final Future<void> Function(bool enabled)? setSecureWindow;
  final void Function(BuildContext context, String roomId)? onOpenRoom;

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen> {
  AdminUser? _user;
  bool _loading = true;
  bool _busy = false;
  Object? _error;

  int? _sentInviteCount;
  int? _cumulativeRoomCount;

  // Profile form state
  final _displayname = TextEditingController();
  final _avatarUrl = TextEditingController();
  final _customUserType = TextEditingController();
  String _userType = '';
  bool _admin = false;
  bool _locked = false;
  bool _suspended = false;
  bool _shadowBanned = false;

  // Sub-sections data
  List<AdminDevice>? _devices;
  Object? _devicesError;
  final Set<String> _selectedDevices = {};
  UserWhois? _whois;
  Object? _whoisError;

  List<String>? _joinedRooms;
  List<UserRoomMembership>? _memberships;
  Object? _roomsError;

  final List<UserMediaItem> _media = [];
  String? _mediaNextToken;
  int _mediaTotal = 0;
  bool _mediaLoaded = false;
  bool _mediaLoadingMore = false;
  Object? _mediaError;

  List<AdminPusher>? _pushers;
  Object? _pushersError;
  UserRateLimit? _rateLimit;
  final _rateMps = TextEditingController();
  final _rateBurst = TextEditingController();
  Map<String, bool>? _expFeatures;
  Object? _expFeaturesError;
  UserAccountData? _accountData;
  Object? _accountDataError;

  // Background redaction polling
  Timer? _redactPollTimer;
  RedactStatus? _redactStatus;

  bool get _isSelf =>
      widget.api.currentUserId != null &&
      widget.userId == widget.api.currentUserId;

  bool get _isSystemManaged => widget.managedMatcher.matches(widget.userId);

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _redactPollTimer?.cancel();
    _displayname.dispose();
    _avatarUrl.dispose();
    _customUserType.dispose();
    _rateMps.dispose();
    _rateBurst.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final user = await widget.api.getUser(widget.userId);
      if (!mounted) return;
      _applyUserToForm(user);
      setState(() {
        _user = user;
        _loading = false;
      });
      // Load secondary tabs concurrently (failures are isolated per panel).
      await Future.wait([
        _loadCounts(),
        _loadDevicesAndWhois(),
        _loadRooms(),
        _loadMedia(reset: true),
        _loadAdvanced(),
      ]);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  void _applyUserToForm(AdminUser user) {
    _displayname.text = user.displayname ?? '';
    _avatarUrl.text = user.avatarUrl ?? '';
    _admin = user.admin;
    _locked = user.locked;
    _suspended = user.suspended;
    _shadowBanned = user.shadowBanned;
    final t = user.userType ?? '';
    if (t.isEmpty || t == 'bot' || t == 'support') {
      _userType = t;
      _customUserType.text = '';
    } else {
      _userType = 'custom';
      _customUserType.text = t;
    }
  }

  Future<void> _loadCounts() async {
    try {
      final invites = await widget.api.getSentInviteCount(widget.userId);
      if (!mounted) return;
      setState(() => _sentInviteCount = invites);
    } catch (_) {}
    try {
      final rooms = await widget.api.getCumulativeJoinedRoomCount(
        widget.userId,
      );
      if (!mounted) return;
      setState(() => _cumulativeRoomCount = rooms);
    } catch (_) {}
  }

  Future<void> _loadDevicesAndWhois() async {
    try {
      final devices = await widget.api.listUserDevices(widget.userId);
      if (!mounted) return;
      setState(() {
        _devices = devices;
        _devicesError = null;
        _selectedDevices.removeWhere(
          (id) => !devices.any((d) => d.deviceId == id),
        );
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _devicesError = e);
    }
    try {
      final whois = await widget.api.getUserWhois(widget.userId);
      if (!mounted) return;
      setState(() {
        _whois = whois;
        _whoisError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _whoisError = e);
    }
  }

  Future<void> _loadRooms() async {
    try {
      final joined = await widget.api.getUserJoinedRooms(widget.userId);
      List<UserRoomMembership> memberships = const [];
      try {
        memberships = await widget.api.getUserMemberships(widget.userId);
      } catch (_) {}
      if (!mounted) return;
      setState(() {
        _joinedRooms = joined;
        _memberships = memberships;
        _roomsError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _roomsError = e);
    }
  }

  Future<void> _loadMedia({required bool reset}) async {
    if (!reset && (_mediaLoadingMore || _mediaNextToken == null)) return;
    if (!reset) setState(() => _mediaLoadingMore = true);
    try {
      final from = reset ? 0 : int.tryParse(_mediaNextToken ?? '');
      final page = await widget.api.listUserMedia(
        widget.userId,
        from: from,
        limit: 50,
      );
      if (!mounted) return;
      setState(() {
        if (reset) _media.clear();
        _media.addAll(page.media);
        _mediaNextToken = page.nextToken;
        _mediaTotal = page.total;
        _mediaLoaded = true;
        _mediaLoadingMore = false;
        _mediaError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _mediaError = e;
        _mediaLoaded = true;
        _mediaLoadingMore = false;
      });
    }
  }

  Future<void> _loadAdvanced() async {
    try {
      final pushers = await widget.api.getUserPushers(widget.userId);
      if (!mounted) return;
      setState(() {
        _pushers = pushers;
        _pushersError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _pushersError = e);
    }
    try {
      final rl = await widget.api.getUserRateLimit(widget.userId);
      if (!mounted) return;
      setState(() {
        _rateLimit = rl;
        _rateMps.text = rl.messagesPerSecond?.toString() ?? '';
        _rateBurst.text = rl.burstCount?.toString() ?? '';
      });
    } catch (_) {}
    try {
      final feats = await widget.api.getExperimentalFeatures(widget.userId);
      if (!mounted) return;
      setState(() {
        _expFeatures = feats;
        _expFeaturesError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _expFeaturesError = e);
    }
    try {
      final acc = await widget.api.getUserAccountData(widget.userId);
      if (!mounted) return;
      setState(() {
        _accountData = acc;
        _accountDataError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _accountDataError = e);
    }
  }

  Future<void> _runMutation(
    Future<void> Function() action, {
    String? successMessage,
    bool reloadUser = true,
  }) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
      if (!mounted) return;
      if (successMessage != null) showAdminMessage(context, successMessage);
      if (reloadUser) {
        final refreshed = await widget.api.getUser(widget.userId);
        if (!mounted) return;
        _applyUserToForm(refreshed);
        setState(() {
          _user = refreshed;
          _busy = false;
        });
      } else {
        setState(() => _busy = false);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  // --- Profile mutations ---------------------------------------------------

  Future<void> _saveProfile() async {
    final user = _user;
    if (user == null || _busy) return;
    final confirmed = await confirmAction(
      context,
      title: 'Save profile changes',
      message: 'Apply changes to ${user.name}?',
      confirm: 'Save',
    );
    if (!confirmed || !mounted) return;

    final resolvedType = _userType == 'custom'
        ? _customUserType.text.trim()
        : _userType;

    await _runMutation(() async {
      // Handle dedicated suspend & shadow-ban endpoints first when changed
      // (only if permitted: not self and not system-managed, except unlocking
      // an already locked/suspended account).
      if (!_isSelf && !_isSystemManaged) {
        if (_suspended != user.suspended) {
          await widget.api.setUserSuspended(widget.userId, suspend: _suspended);
        }
        if (_shadowBanned != user.shadowBanned) {
          if (_shadowBanned) {
            await widget.api.shadowBanUser(widget.userId);
          } else {
            await widget.api.unshadowBanUser(widget.userId);
          }
        }
      }
      final allowUnlockManaged = _isSystemManaged && user.locked && !_locked;
      await widget.api.upsertUser(
        widget.userId,
        UserUpsertPayload(
          displayname: _displayname.text.trim(),
          avatarUrl: _avatarUrl.text.trim(),
          admin: (_isSelf || _isSystemManaged) ? null : _admin,
          locked: _isSelf
              ? null
              : (_isSystemManaged
                    ? (allowUnlockManaged ? false : null)
                    : _locked),
          userType: (_isSystemManaged || resolvedType.isEmpty)
              ? null
              : resolvedType,
          clearUserType:
              !_isSystemManaged &&
              resolvedType.isEmpty &&
              user.userType != null,
        ),
      );
    }, successMessage: 'Profile updated.');
  }

  Future<void> _reactivateUser() async {
    final user = _user;
    if (user == null || !user.deactivated || _busy) return;
    final passCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Reactivate account'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Reactivating ${user.name} requires setting a new password. '
              '${user.erased ? 'Previously erased messages and media will not return.' : ''}',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: passCtrl,
              decoration: const InputDecoration(
                labelText: 'New password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => passCtrl.text = generateSecurePassword(),
              icon: const Icon(Icons.key_rounded, size: 16),
              label: const Text('Generate'),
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
            child: const Text('Reactivate'),
          ),
        ],
      ),
    );
    final newPassword = passCtrl.text;
    passCtrl.dispose();
    if (ok != true || newPassword.isEmpty || !mounted) return;
    await _runMutation(
      () => widget.api.upsertUser(
        widget.userId,
        UserUpsertPayload(deactivated: false, password: newPassword),
      ),
      successMessage: 'Account reactivated.',
    );
  }

  // --- Security & action mutations -----------------------------------------

  Future<void> _resetPassword() async {
    if (_busy || _isSystemManaged) return;
    final passCtrl = TextEditingController();
    var logoutDevices = true;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Reset password'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: passCtrl,
                  decoration: const InputDecoration(
                    labelText: 'New password',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => setDialog(
                        () => passCtrl.text = generateSecurePassword(),
                      ),
                      icon: const Icon(Icons.key_rounded, size: 16),
                      label: const Text('Generate'),
                    ),
                    if (passCtrl.text.isNotEmpty)
                      TextButton(
                        onPressed: () => copyToClipboard(
                          dialogCtx,
                          passCtrl.text,
                          label: 'Password copied.',
                        ),
                        child: const Text('Copy'),
                      ),
                  ],
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: logoutDevices,
                  onChanged: (v) => setDialog(() => logoutDevices = v ?? true),
                  title: const Text('Log out all devices'),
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
              child: const Text('Reset password'),
            ),
          ],
        ),
      ),
    );
    final newPass = passCtrl.text;
    passCtrl.dispose();
    if (ok != true || newPass.isEmpty || !mounted) return;
    await _runMutation(
      () => widget.api.resetPassword(
        widget.userId,
        newPass,
        logoutDevices: logoutDevices,
      ),
      successMessage: 'Password reset.',
      reloadUser: false,
    );
  }

  Future<void> _addThreepid() async {
    final user = _user;
    if (user == null || _busy || _isSystemManaged) return;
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
    if (ok != true || addr.isEmpty || !mounted) return;
    final next = [
      ...user.threepids,
      UserThreepid(medium: medium, address: addr),
    ];
    await _runMutation(
      () => widget.api.upsertUser(
        widget.userId,
        UserUpsertPayload(threepids: next),
      ),
      successMessage: 'Third-party ID added.',
    );
  }

  Future<void> _removeThreepid(UserThreepid item) async {
    final user = _user;
    if (user == null || _busy || _isSystemManaged) return;
    final confirmed = await confirmAction(
      context,
      title: 'Remove third-party ID',
      message: 'Remove ${item.medium}: ${item.address} from ${user.name}?',
      confirm: 'Remove',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    final next = [
      for (final t in user.threepids)
        if (!(t.medium == item.medium && t.address == item.address)) t,
    ];
    await _runMutation(
      () => widget.api.upsertUser(
        widget.userId,
        UserUpsertPayload(threepids: next),
      ),
      successMessage: 'Third-party ID removed.',
    );
  }

  Future<void> _addExternalId() async {
    final user = _user;
    if (user == null || _busy || _isSystemManaged) return;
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
    final prov = provider.text.trim();
    final id = extId.text.trim();
    provider.dispose();
    extId.dispose();
    if (ok != true || prov.isEmpty || id.isEmpty || !mounted) return;
    final next = [
      ...user.externalIds,
      UserExternalId(authProvider: prov, externalId: id),
    ];
    await _runMutation(
      () => widget.api.upsertUser(
        widget.userId,
        UserUpsertPayload(externalIds: next),
      ),
      successMessage: 'External ID added.',
    );
  }

  Future<void> _removeExternalId(UserExternalId item) async {
    final user = _user;
    if (user == null || _busy || _isSystemManaged) return;
    final confirmed = await confirmAction(
      context,
      title: 'Remove external SSO ID',
      message:
          'Remove ${item.authProvider}: ${item.externalId} from ${user.name}?',
      confirm: 'Remove',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    final next = [
      for (final e in user.externalIds)
        if (!(e.authProvider == item.authProvider &&
            e.externalId == item.externalId))
          e,
    ];
    await _runMutation(
      () => widget.api.upsertUser(
        widget.userId,
        UserUpsertPayload(externalIds: next),
      ),
      successMessage: 'External ID removed.',
    );
  }

  Future<void> _sendServerNotice() async {
    if (_busy) return;
    final body = await askServerNoticeBody(
      context,
      recipientSummary: widget.userId,
    );
    if (body == null || body.isEmpty || !mounted) return;
    await _runMutation(
      () => widget.api.sendServerNotice(widget.userId, body),
      successMessage: 'Server notice sent.',
      reloadUser: false,
    );
  }

  Future<void> _loginAsUser() async {
    if (_busy || _isSystemManaged) return;
    int? validUntilMs;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Log in as user'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'This mints an access token with ${widget.userId}’s full '
                  'privileges. Without an expiry, the token stays valid until '
                  'explicitly logged out.',
                ),
                const SizedBox(height: 12),
                Text(
                  'Expiry: ${validUntilMs == null ? 'None (never expires)' : formatAdminTimestamp(validUntilMs)}',
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: () async {
                        final picked = await pickDateTimeMs(
                          dialogCtx,
                          initial: DateTime.now().add(const Duration(hours: 1)),
                        );
                        if (picked != null) {
                          setDialog(() => validUntilMs = picked);
                        }
                      },
                      child: const Text('Set expiry'),
                    ),
                    if (validUntilMs != null)
                      TextButton(
                        onPressed: () => setDialog(() => validUntilMs = null),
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
              child: const Text('Generate token'),
            ),
          ],
        ),
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    try {
      final result = await widget.api.loginAsUser(
        widget.userId,
        validUntilMs: validUntilMs,
      );
      if (!mounted) return;
      setState(() => _busy = false);
      await showSecretOnceDialog(
        context,
        title: 'Access token for ${widget.userId}',
        warning:
            'Shown once. Treat this token like a password and revoke the '
            'session when finished.',
        secret: result.accessToken,
        setSecureWindow: widget.setSecureWindow,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _allowCrossSigningReplacement() async {
    if (_busy) return;
    final confirmed = await confirmAction(
      context,
      title: 'Allow cross-signing replacement',
      message:
          'Allow ${widget.userId} to replace cross-signing keys without '
          'user-interactive authentication for a short window?',
      confirm: 'Allow',
    );
    if (!confirmed || !mounted) return;
    setState(() => _busy = true);
    try {
      final until = await widget.api.allowCrossSigningReplacement(
        widget.userId,
      );
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(
        context,
        until == null
            ? 'Cross-signing replacement allowed.'
            : 'Allowed until ${formatAdminTimestamp(until)}.',
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _renewValidity() async {
    if (_busy) return;
    int? expiryMs;
    var enableEmails = true;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          title: const Text('Renew account validity'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Expiry: ${expiryMs == null ? 'Server default period' : formatAdminTimestamp(expiryMs)}',
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () async {
                  final picked = await pickDateTimeMs(
                    dialogCtx,
                    initial: DateTime.now().add(const Duration(days: 90)),
                  );
                  if (picked != null) setDialog(() => expiryMs = picked);
                },
                child: const Text('Choose expiry date'),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: enableEmails,
                onChanged: (v) => setDialog(() => enableEmails = v ?? true),
                title: const Text('Enable renewal emails'),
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
              child: const Text('Renew'),
            ),
          ],
        ),
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    try {
      final newExp = await widget.api.renewAccountValidity(
        widget.userId,
        expirationTs: expiryMs,
        enableRenewalEmails: enableEmails,
      );
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(
        context,
        newExp == null
            ? 'Account validity renewed.'
            : 'Valid until ${formatAdminTimestamp(newExp)}.',
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _redactAllEvents() async {
    if (_busy || _isSelf || _isSystemManaged) return;
    final confirmed = await confirmTypedAction(
      context,
      title: 'Redact all user events',
      message:
          'Permanently redact all events sent by ${widget.userId} across '
          'rooms on this server. This cannot be undone.',
      expectedText: localpartOfMxid(widget.userId),
      confirmLabel: 'Redact events',
    );
    if (!confirmed || !mounted) return;
    setState(() => _busy = true);
    try {
      final redactId = await widget.api.redactUserEvents(widget.userId);
      if (!mounted) return;
      setState(() {
        _busy = false;
        _redactStatus = RedactStatus(redactId: redactId, status: 'active');
      });
      showAdminMessage(context, 'Redaction started ($redactId).');
      _startRedactPolling(redactId);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  void _startRedactPolling(String redactId) {
    _redactPollTimer?.cancel();
    _redactPollTimer = Timer.periodic(const Duration(seconds: 3), (_) async {
      try {
        final status = await widget.api.getRedactStatus(redactId);
        if (!mounted) return;
        setState(() => _redactStatus = status);
        if (!status.isActive) {
          _redactPollTimer?.cancel();
          _redactPollTimer = null;
        }
      } catch (_) {
        _redactPollTimer?.cancel();
        _redactPollTimer = null;
      }
    });
  }

  Future<void> _deactivate({required bool erase}) async {
    if (_busy || _isSelf || _isSystemManaged) return;
    final ok = erase
        ? await confirmTypedAction(
            context,
            title: 'Erase user',
            message:
                'Permanently deactivate ${widget.userId} and purge all '
                'messages and media. This cannot be undone.',
            expectedText: localpartOfMxid(widget.userId),
            confirmLabel: 'Erase user',
          )
        : await confirmAction(
            context,
            title: 'Deactivate user',
            message:
                'Deactivate ${widget.userId}? All active sessions will be '
                'invalidated and the user will leave all rooms.',
            confirm: 'Deactivate',
            destructive: true,
          );
    if (!ok || !mounted) return;
    await _runMutation(
      () => widget.api.deactivateUser(widget.userId, erase: erase),
      successMessage: erase ? 'User erased.' : 'User deactivated.',
    );
  }

  // --- Devices mutations ---------------------------------------------------

  Future<void> _createDevice() async {
    if (_busy || _isSystemManaged) return;
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Create device'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Device ID',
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
            child: const Text('Create'),
          ),
        ],
      ),
    );
    final id = ctrl.text.trim();
    ctrl.dispose();
    if (ok != true || id.isEmpty || !mounted) return;
    await _runMutation(
      () async {
        await widget.api.createUserDevice(widget.userId, id);
        await _loadDevicesAndWhois();
      },
      successMessage: 'Device created.',
      reloadUser: false,
    );
  }

  Future<void> _renameDevice(AdminDevice device) async {
    if (_busy) return;
    final ctrl = TextEditingController(text: device.displayName ?? '');
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Rename device'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Display name',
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
            child: const Text('Save'),
          ),
        ],
      ),
    );
    final name = ctrl.text.trim();
    ctrl.dispose();
    if (ok != true || !mounted) return;
    await _runMutation(
      () async {
        await widget.api.updateUserDevice(widget.userId, device.deviceId, name);
        await _loadDevicesAndWhois();
      },
      successMessage: 'Device renamed.',
      reloadUser: false,
    );
  }

  Future<void> _deleteDevice(AdminDevice device) async {
    if (_busy || _isSystemManaged) return;
    final ok = await confirmAction(
      context,
      title: 'Delete device',
      message: 'Delete device ${device.deviceId}?',
      confirm: 'Delete',
      destructive: true,
    );
    if (!ok || !mounted) return;
    await _runMutation(
      () async {
        await widget.api.deleteUserDevice(widget.userId, device.deviceId);
        await _loadDevicesAndWhois();
      },
      successMessage: 'Device deleted.',
      reloadUser: false,
    );
  }

  Future<void> _deleteSelectedDevices() async {
    if (_busy || _isSystemManaged || _selectedDevices.isEmpty) return;
    final ids = _selectedDevices.toList();
    final ok = await confirmAction(
      context,
      title: 'Delete ${ids.length} devices',
      message: 'Delete ${ids.length} selected devices for ${widget.userId}?',
      confirm: 'Delete',
      destructive: true,
    );
    if (!ok || !mounted) return;
    await _runMutation(
      () async {
        await widget.api.deleteUserDevices(widget.userId, ids);
        _selectedDevices.clear();
        await _loadDevicesAndWhois();
      },
      successMessage: 'Deleted ${ids.length} devices.',
      reloadUser: false,
    );
  }

  // --- Rooms mutations -----------------------------------------------------

  Future<void> _joinRoom() async {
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
            labelText: 'Room ID or alias',
            hintText: '!room:example.org or #room:example.org',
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
    final roomIdOrAlias = ctrl.text.trim();
    ctrl.dispose();
    if (ok != true || roomIdOrAlias.isEmpty || !mounted) return;
    await _runMutation(
      () async {
        await widget.api.joinUserToRoom(roomIdOrAlias, widget.userId);
        await _loadRooms();
      },
      successMessage: 'User joined room.',
      reloadUser: false,
    );
  }

  // --- Media mutations -----------------------------------------------------

  Future<void> _quarantineAllUserMedia() async {
    if (_busy) return;
    final ok = await confirmAction(
      context,
      title: 'Quarantine all media',
      message: 'Quarantine all local media uploaded by ${widget.userId}?',
      confirm: 'Quarantine all',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      final count = await widget.api.quarantineUserMedia(widget.userId);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Quarantined $count media files.');
      await _loadMedia(reset: true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _deleteAllUserMedia() async {
    if (_busy) return;
    final ok = await confirmTypedAction(
      context,
      title: 'Delete all user media',
      message:
          'Permanently delete every local media file uploaded by '
          '${widget.userId}. This cannot be undone.',
      expectedText: localpartOfMxid(widget.userId),
      confirmLabel: 'Delete all media',
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      final result = await widget.api.deleteUserMedia(widget.userId);
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, 'Deleted ${result.total} media files.');
      await _loadMedia(reset: true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAdminMessage(context, errorMessageOf(e));
    }
  }

  Future<void> _toggleMediaQuarantine(UserMediaItem item) async {
    final server = widget.api.homeserverName;
    if (server == null || _busy) return;
    final action = item.isQuarantined ? 'Unquarantine' : 'Quarantine';
    final ok = await confirmAction(
      context,
      title: '$action media',
      message: '$action ${item.mediaId}?',
      confirm: action,
      destructive: !item.isQuarantined,
    );
    if (!ok || !mounted) return;
    await _runMutation(
      () async {
        if (item.isQuarantined) {
          await widget.api.unquarantineMedia(server, item.mediaId);
        } else {
          await widget.api.quarantineMedia(server, item.mediaId);
        }
        await _loadMedia(reset: true);
      },
      successMessage: item.isQuarantined
          ? 'Removed from quarantine.'
          : 'Media quarantined.',
      reloadUser: false,
    );
  }

  Future<void> _toggleMediaProtect(UserMediaItem item) async {
    if (_busy) return;
    final action = item.safeFromQuarantine ? 'Unprotect' : 'Protect';
    final ok = await confirmAction(
      context,
      title: '$action media',
      message: '$action ${item.mediaId}?',
      confirm: action,
    );
    if (!ok || !mounted) return;
    await _runMutation(
      () async {
        if (item.safeFromQuarantine) {
          await widget.api.unprotectMedia(item.mediaId);
        } else {
          await widget.api.protectMedia(item.mediaId);
        }
        await _loadMedia(reset: true);
      },
      successMessage: item.safeFromQuarantine
          ? 'Protection removed.'
          : 'Media protected.',
      reloadUser: false,
    );
  }

  Future<void> _deleteSingleMedia(UserMediaItem item) async {
    final server = widget.api.homeserverName;
    if (server == null || _busy) return;
    final ok = await confirmAction(
      context,
      title: 'Delete media',
      message: 'Permanently delete ${item.mediaId}?',
      confirm: 'Delete',
      destructive: true,
    );
    if (!ok || !mounted) return;
    await _runMutation(
      () async {
        await widget.api.deleteMediaById(server, item.mediaId);
        await _loadMedia(reset: true);
      },
      successMessage: 'Media deleted.',
      reloadUser: false,
    );
  }

  // --- Advanced mutations --------------------------------------------------

  Future<void> _saveRateLimit() async {
    if (_busy) return;
    final mpsText = _rateMps.text.trim();
    final burstText = _rateBurst.text.trim();
    final mps = mpsText.isEmpty ? null : int.tryParse(mpsText);
    final burst = burstText.isEmpty ? null : int.tryParse(burstText);
    if ((mpsText.isNotEmpty && mps == null) ||
        (burstText.isNotEmpty && burst == null)) {
      showAdminMessage(context, 'Enter valid whole numbers or leave blank.');
      return;
    }
    final isClear = mps == null && burst == null;
    final ok = await confirmAction(
      context,
      title: isClear ? 'Clear rate limit override' : 'Set rate limit override',
      message: isClear
          ? 'Restore default server rate limits for ${widget.userId}?'
          : 'Apply custom rate limits to ${widget.userId}?',
      confirm: isClear ? 'Reset to default' : 'Save',
    );
    if (!ok || !mounted) return;
    await _runMutation(
      () async {
        if (isClear) {
          await widget.api.deleteUserRateLimit(widget.userId);
        } else {
          await widget.api.setUserRateLimit(
            widget.userId,
            UserRateLimit(messagesPerSecond: mps, burstCount: burst),
          );
        }
        await _loadAdvanced();
      },
      successMessage: isClear
          ? 'Rate limit override cleared.'
          : 'Rate limit override saved.',
      reloadUser: false,
    );
  }

  Future<void> _toggleFeature(String key, bool value) async {
    final current = _expFeatures;
    if (current == null || _busy) return;
    final ok = await confirmAction(
      context,
      title: 'Update experimental feature',
      message: '${value ? 'Enable' : 'Disable'} $key for ${widget.userId}?',
      confirm: 'Save',
    );
    if (!ok || !mounted) return;
    final next = {...current, key: value};
    await _runMutation(
      () async {
        await widget.api.setExperimentalFeatures(widget.userId, next);
        await _loadAdvanced();
      },
      successMessage: 'Updated $key.',
      reloadUser: false,
    );
  }

  // --- Tab builders --------------------------------------------------------

  Widget _buildProfileTab(AppPalette p, AdminUser user) {
    final badge = userRoleBadgeFor(
      userId: user.name,
      currentUserId: widget.api.currentUserId,
      homeserverName: widget.api.homeserverName,
      isAdmin: user.admin,
      userType: user.userType,
      isSystemManaged: _isSystemManaged,
    );
    return ListView(
      padding: const EdgeInsets.only(bottom: 32),
      children: [
        AdminSection(
          palette: p,
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UserBadgeAvatar(
                    backend: widget.backend,
                    palette: p,
                    userId: user.name,
                    displayName: user.displayLabel,
                    badge: badge,
                    avatarUrl: user.avatarUrl,
                    size: 52,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.displayLabel,
                          style: TextStyle(
                            color: p.foreground,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        CopyableIdText(
                          user.name,
                          style: TextStyle(color: p.muted, fontSize: 12.5),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            AdminStatusChip(palette: p, label: badge.tooltip),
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
          ],
        ),
        if (_isSelf)
          AdminSection(
            palette: p,
            children: [
              AdminTile(
                palette: p,
                icon: Icons.shield_outlined,
                title: 'Your own administrator account',
                subtitle:
                    'Removing admin status, locking, suspending, shadow-banning, '
                    'deactivating and erasing are disabled to prevent lock-out.',
              ),
            ],
          ),
        if (_isSystemManaged)
          AdminSection(
            palette: p,
            children: [
              AdminTile(
                palette: p,
                icon: Icons.security_rounded,
                title: 'System-managed account',
                subtitle:
                    'Matched by asManagedUsers. Only display name, avatar and '
                    're-enabling a locked/deactivated account are permitted.',
              ),
            ],
          ),
        AdminSection(
          palette: p,
          title: 'Profile',
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _displayname,
                    decoration: const InputDecoration(
                      labelText: 'Display name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _avatarUrl,
                    decoration: const InputDecoration(
                      labelText: 'Avatar mxc:// URI',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  if (!_isSystemManaged) ...[
                    const SizedBox(height: 10),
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
                      onChanged: _busy
                          ? null
                          : (v) => setState(() => _userType = v ?? ''),
                    ),
                    if (_userType == 'custom') ...[
                      const SizedBox(height: 10),
                      TextField(
                        controller: _customUserType,
                        decoration: const InputDecoration(
                          labelText: 'Custom user type',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ],
                ],
              ),
            ),
            SwitchListTile(
              title: const Text('Server administrator'),
              subtitle: _isSelf
                  ? const Text('Cannot remove admin from your own account')
                  : _isSystemManaged
                  ? const Text('Disabled for system-managed accounts')
                  : null,
              value: _admin,
              onChanged: (_busy || _isSelf || _isSystemManaged)
                  ? null
                  : (v) => setState(() => _admin = v),
            ),
            SwitchListTile(
              title: const Text('Locked'),
              subtitle: _isSelf
                  ? const Text('Cannot lock your own account')
                  : (_isSystemManaged && !user.locked)
                  ? const Text('Disabled for system-managed accounts')
                  : null,
              value: _locked,
              onChanged:
                  (_busy || _isSelf || (_isSystemManaged && !user.locked))
                  ? null
                  : (v) => setState(() => _locked = v),
            ),
            SwitchListTile(
              title: const Text('Suspended'),
              subtitle: _isSelf
                  ? const Text('Cannot suspend your own account')
                  : _isSystemManaged
                  ? const Text('Disabled for system-managed accounts')
                  : null,
              value: _suspended,
              onChanged: (_busy || _isSelf || _isSystemManaged)
                  ? null
                  : (v) => setState(() => _suspended = v),
            ),
            SwitchListTile(
              title: const Text('Shadow-banned'),
              subtitle: _isSelf
                  ? const Text('Cannot shadow-ban your own account')
                  : _isSystemManaged
                  ? const Text('Disabled for system-managed accounts')
                  : null,
              value: _shadowBanned,
              onChanged: (_busy || _isSelf || _isSystemManaged)
                  ? null
                  : (v) => setState(() => _shadowBanned = v),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: FilledButton(
                onPressed: _busy ? null : _saveProfile,
                child: const Text('Save changes'),
              ),
            ),
            if (user.deactivated)
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                child: OutlinedButton(
                  onPressed: _busy ? null : _reactivateUser,
                  child: const Text('Reactivate account'),
                ),
              ),
          ],
        ),
        AdminSection(
          palette: p,
          title: 'Metadata and counts',
          children: [
            AdminTile(
              palette: p,
              title: 'Created',
              subtitle: formatAdminTimestamp(user.creationTsMs),
            ),
            AdminTile(
              palette: p,
              title: 'Last seen',
              subtitle: formatAdminTimestamp(user.lastSeenTsMs),
            ),
            if (user.appserviceId != null)
              AdminTile(
                palette: p,
                title: 'Appservice ID',
                subtitle: user.appserviceId,
              ),
            if (user.consentVersion != null || user.consentTsMs != null)
              AdminTile(
                palette: p,
                title: 'Consent',
                subtitle:
                    'Version: ${user.consentVersion ?? '—'} · ${formatAdminTimestamp(user.consentTsMs)}',
              ),
            AdminTile(
              palette: p,
              title: 'Sent invites',
              subtitle: _sentInviteCount?.toString() ?? '—',
            ),
            AdminTile(
              palette: p,
              title: 'Cumulative joined rooms',
              subtitle: _cumulativeRoomCount?.toString() ?? '—',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSecurityTab(AppPalette p, AdminUser user) => ListView(
    padding: const EdgeInsets.only(bottom: 32),
    children: [
      AdminSection(
        palette: p,
        title: 'Third-party IDs',
        children: [
          if (user.threepids.isEmpty)
            AdminTile(palette: p, title: 'No third-party IDs'),
          for (final item in user.threepids)
            AdminTile(
              palette: p,
              icon: Icons.alternate_email_rounded,
              title: item.address,
              subtitle:
                  '${item.medium} · Added ${formatAdminTimestamp(item.addedAt)}',
              trailing: _isSystemManaged
                  ? null
                  : IconButton(
                      tooltip: 'Remove',
                      onPressed: _busy ? null : () => _removeThreepid(item),
                      icon: const Icon(Icons.delete_outline_rounded),
                    ),
            ),
          if (!_isSystemManaged)
            AdminTile(
              palette: p,
              icon: Icons.add_rounded,
              title: 'Add third-party ID',
              onTap: _busy ? null : _addThreepid,
            ),
        ],
      ),
      AdminSection(
        palette: p,
        title: 'External SSO IDs',
        children: [
          if (user.externalIds.isEmpty)
            AdminTile(palette: p, title: 'No external SSO IDs'),
          for (final item in user.externalIds)
            AdminTile(
              palette: p,
              icon: Icons.badge_outlined,
              title: item.externalId,
              subtitle: item.authProvider,
              trailing: _isSystemManaged
                  ? null
                  : IconButton(
                      tooltip: 'Remove',
                      onPressed: _busy ? null : () => _removeExternalId(item),
                      icon: const Icon(Icons.delete_outline_rounded),
                    ),
            ),
          if (!_isSystemManaged)
            AdminTile(
              palette: p,
              icon: Icons.add_rounded,
              title: 'Add external SSO ID',
              onTap: _busy ? null : _addExternalId,
            ),
        ],
      ),
      AdminSection(
        palette: p,
        title: 'Actions',
        children: [
          AdminTile(
            palette: p,
            icon: Icons.campaign_outlined,
            title: 'Send server notice',
            onTap: _busy ? null : _sendServerNotice,
          ),
          AdminTile(
            palette: p,
            icon: Icons.password_rounded,
            title: 'Reset password',
            subtitle: _isSystemManaged
                ? 'Disabled for system-managed accounts'
                : 'Set a new password and optionally log out devices',
            onTap: (_busy || _isSystemManaged) ? null : _resetPassword,
          ),
          AdminTile(
            palette: p,
            icon: Icons.login_rounded,
            title: 'Log in as user',
            subtitle: _isSystemManaged
                ? 'Disabled for system-managed accounts'
                : 'Mint an access token for this account',
            onTap: (_busy || _isSystemManaged || user.deactivated)
                ? null
                : _loginAsUser,
          ),
          AdminTile(
            palette: p,
            icon: Icons.verified_user_outlined,
            title: 'Allow cross-signing replacement',
            subtitle: 'Allow key replacement without UIA',
            onTap: _busy ? null : _allowCrossSigningReplacement,
          ),
          AdminTile(
            palette: p,
            icon: Icons.event_available_outlined,
            title: 'Renew account validity',
            onTap: _busy ? null : _renewValidity,
          ),
        ],
      ),
      if (_redactStatus != null)
        AdminSection(
          palette: p,
          title: 'Redaction status',
          children: [
            AdminTile(
              palette: p,
              icon: Icons.cleaning_services_outlined,
              title: 'Status: ${_redactStatus!.status}',
              subtitle:
                  'ID: ${_redactStatus!.redactId}'
                  '${_redactStatus!.failedRedactions.isNotEmpty ? ' · ${_redactStatus!.failedRedactions.length} failed' : ''}',
            ),
          ],
        ),
      AdminSection(
        palette: p,
        title: 'Danger zone',
        children: [
          AdminTile(
            palette: p,
            icon: Icons.cleaning_services_outlined,
            title: 'Redact all events',
            subtitle: _isSelf
                ? 'Disabled for your own account'
                : _isSystemManaged
                ? 'Disabled for system-managed accounts'
                : 'Irreversibly redact all messages sent by this user',
            destructive: true,
            onTap: (_busy || _isSelf || _isSystemManaged)
                ? null
                : _redactAllEvents,
          ),
          AdminTile(
            palette: p,
            icon: Icons.person_off_outlined,
            title: 'Deactivate account',
            subtitle: _isSelf
                ? 'Disabled for your own account'
                : _isSystemManaged
                ? 'Disabled for system-managed accounts'
                : 'Invalidate sessions and leave rooms (reversible)',
            destructive: true,
            onTap: (_busy || _isSelf || _isSystemManaged)
                ? null
                : () => _deactivate(erase: false),
          ),
          AdminTile(
            palette: p,
            icon: Icons.delete_forever_outlined,
            title: 'Erase account',
            subtitle: _isSelf
                ? 'Disabled for your own account'
                : _isSystemManaged
                ? 'Disabled for system-managed accounts'
                : 'Deactivate and permanently purge messages and media',
            destructive: true,
            onTap: (_busy || _isSelf || _isSystemManaged)
                ? null
                : () => _deactivate(erase: true),
          ),
        ],
      ),
    ],
  );

  Widget _buildDevicesTab(AppPalette p) => ListView(
    padding: const EdgeInsets.only(bottom: 32),
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            if (!_isSystemManaged)
              OutlinedButton.icon(
                onPressed: _busy ? null : _createDevice,
                icon: const Icon(Icons.add_rounded, size: 16),
                label: const Text('Create device'),
              ),
            if (!_isSystemManaged && _selectedDevices.isNotEmpty)
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFD7263D),
                  foregroundColor: Colors.white,
                ),
                onPressed: _busy ? null : _deleteSelectedDevices,
                icon: const Icon(Icons.delete_outline_rounded, size: 16),
                label: Text('Delete (${_selectedDevices.length})'),
              ),
          ],
        ),
      ),
      if (_devicesError != null)
        ServerAdminErrorView(
          palette: p,
          error: _devicesError!,
          onRetry: _loadDevicesAndWhois,
        )
      else
        AdminSection(
          palette: p,
          title: 'Devices (${_devices?.length ?? 0})',
          children: [
            if (_devices == null)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_devices!.isEmpty)
              AdminTile(palette: p, title: 'No devices')
            else
              for (final d in _devices!)
                ListTile(
                  leading: _isSystemManaged
                      ? const Icon(Icons.devices_rounded)
                      : Checkbox(
                          value: _selectedDevices.contains(d.deviceId),
                          onChanged: (v) => setState(() {
                            if (v == true) {
                              _selectedDevices.add(d.deviceId);
                            } else {
                              _selectedDevices.remove(d.deviceId);
                            }
                          }),
                        ),
                  title: Text(
                    d.displayName?.isNotEmpty == true
                        ? d.displayName!
                        : d.deviceId,
                  ),
                  subtitle: Text(
                    'ID: ${d.deviceId}\n'
                    'IP: ${d.lastSeenIp ?? '—'} · ${formatAdminTimestamp(d.lastSeenTsMs)}'
                    '${d.lastSeenUserAgent != null ? '\n${d.lastSeenUserAgent}' : ''}',
                    style: TextStyle(color: p.muted, fontSize: 12),
                  ),
                  isThreeLine: true,
                  trailing: PopupMenuButton<String>(
                    enabled: !_busy,
                    onSelected: (v) {
                      if (v == 'rename') _renameDevice(d);
                      if (v == 'delete') _deleteDevice(d);
                    },
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                        value: 'rename',
                        child: Text('Rename'),
                      ),
                      if (!_isSystemManaged)
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                    ],
                  ),
                ),
          ],
        ),
      if (_whoisError != null)
        ServerAdminErrorView(
          palette: p,
          error: _whoisError!,
          onRetry: _loadDevicesAndWhois,
        )
      else
        AdminSection(
          palette: p,
          title: 'Connections (Whois)',
          children: [
            if (_whois == null)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_whois!.connections.isEmpty)
              AdminTile(palette: p, title: 'No active connections')
            else
              for (final c in _whois!.connections)
                AdminTile(
                  palette: p,
                  icon: Icons.wifi_rounded,
                  title: '${c.ip} (${c.deviceId})',
                  subtitle:
                      'Last seen: ${formatAdminTimestamp(c.lastSeenMs)}'
                      '${c.userAgent != null ? '\n${c.userAgent}' : ''}',
                ),
          ],
        ),
    ],
  );

  Widget _buildRoomsTab(AppPalette p) => ListView(
    padding: const EdgeInsets.only(bottom: 32),
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: Wrap(
          spacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: _busy ? null : _joinRoom,
              icon: const Icon(Icons.group_add_outlined, size: 16),
              label: const Text('Join user to room'),
            ),
          ],
        ),
      ),
      if (_roomsError != null)
        ServerAdminErrorView(
          palette: p,
          error: _roomsError!,
          onRetry: _loadRooms,
        )
      else ...[
        AdminSection(
          palette: p,
          title: 'Joined rooms (${_joinedRooms?.length ?? 0})',
          children: [
            if (_joinedRooms == null)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_joinedRooms!.isEmpty)
              AdminTile(palette: p, title: 'Not in any rooms')
            else
              for (final roomId in _joinedRooms!)
                ListTile(
                  leading: Icon(Icons.forum_outlined, color: p.secondary),
                  title: CopyableIdText(roomId, maxLines: 2),
                  trailing: widget.onOpenRoom != null
                      ? const Icon(Icons.chevron_right_rounded)
                      : null,
                  onTap: widget.onOpenRoom == null
                      ? null
                      : () => widget.onOpenRoom!(context, roomId),
                ),
          ],
        ),
        if (_memberships != null && _memberships!.isNotEmpty)
          AdminSection(
            palette: p,
            title: 'All memberships (${_memberships!.length})',
            children: [
              for (final m in _memberships!)
                ListTile(
                  title: CopyableIdText(m.roomId, maxLines: 2),
                  subtitle: Text(
                    m.membership,
                    style: TextStyle(color: p.muted),
                  ),
                  onTap: widget.onOpenRoom == null
                      ? null
                      : () => widget.onOpenRoom!(context, m.roomId),
                ),
            ],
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
          runSpacing: 6,
          children: [
            OutlinedButton.icon(
              onPressed: _busy ? null : _quarantineAllUserMedia,
              icon: const Icon(Icons.shield_outlined, size: 16),
              label: const Text('Quarantine all'),
            ),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFD7263D),
                foregroundColor: Colors.white,
              ),
              onPressed: _busy ? null : _deleteAllUserMedia,
              icon: const Icon(Icons.delete_forever_outlined, size: 16),
              label: const Text('Delete all media'),
            ),
          ],
        ),
      ),
      if (_mediaError != null)
        ServerAdminErrorView(
          palette: p,
          error: _mediaError!,
          onRetry: () => _loadMedia(reset: true),
        )
      else if (!_mediaLoaded)
        const Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        )
      else if (_media.isEmpty)
        AdminPlaceholder(
          palette: p,
          icon: Icons.perm_media_outlined,
          title: 'No media uploaded',
        )
      else ...[
        AdminSection(
          palette: p,
          title: 'Media ($_mediaTotal)',
          children: [
            for (final item in _media)
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.uploadName?.isNotEmpty == true
                          ? item.uploadName!
                          : item.mediaId,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: p.foreground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    CopyableIdText(
                      item.mediaId,
                      style: TextStyle(color: p.muted, fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${item.mediaType} · ${formatAdminBytes(item.mediaLength)} · '
                      'Created ${formatAdminTimestamp(item.createdTsMs)}',
                      style: TextStyle(color: p.muted, fontSize: 12),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        if (item.isQuarantined)
                          AdminStatusChip(
                            palette: p,
                            label: 'Quarantined',
                            color: const Color(0xFFD7263D),
                          ),
                        if (item.safeFromQuarantine)
                          AdminStatusChip(
                            palette: p,
                            label: 'Protected',
                            color: const Color(0xFF4CAF50),
                          ),
                        OutlinedButton(
                          onPressed: (_busy || item.safeFromQuarantine)
                              ? null
                              : () => _toggleMediaQuarantine(item),
                          child: Text(
                            item.safeFromQuarantine
                                ? 'Protected'
                                : (item.isQuarantined
                                      ? 'Unquarantine'
                                      : 'Quarantine'),
                          ),
                        ),
                        OutlinedButton(
                          onPressed: (_busy || item.isQuarantined)
                              ? null
                              : () => _toggleMediaProtect(item),
                          child: Text(
                            item.isQuarantined
                                ? 'In quarantine'
                                : (item.safeFromQuarantine
                                      ? 'Unprotect'
                                      : 'Protect'),
                          ),
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFFFF6B5E),
                          ),
                          onPressed: _busy
                              ? null
                              : () => _deleteSingleMedia(item),
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
        if (_mediaNextToken != null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: OutlinedButton(
                onPressed: _mediaLoadingMore
                    ? null
                    : () => _loadMedia(reset: false),
                child: Text(_mediaLoadingMore ? 'Loading…' : 'Load more'),
              ),
            ),
          ),
      ],
    ],
  );

  static const _featureLabels = {
    'msc3881': 'Remotely toggle push notifications (MSC3881)',
    'msc3575': 'Sliding sync (MSC3575)',
  };

  Widget _buildAdvancedTab(AppPalette p) => ListView(
    padding: const EdgeInsets.only(bottom: 32),
    children: [
      AdminSection(
        palette: p,
        title: 'Rate limit override',
        footer: 'Leave both fields blank and save to restore server defaults.',
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _rateMps,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Messages per second',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _rateBurst,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Burst count',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    FilledButton(
                      onPressed: _busy ? null : _saveRateLimit,
                      child: const Text('Save rate limits'),
                    ),
                    if (_rateLimit != null && !_rateLimit!.isEmpty)
                      OutlinedButton(
                        onPressed: _busy
                            ? null
                            : () {
                                _rateMps.clear();
                                _rateBurst.clear();
                                _saveRateLimit();
                              },
                        child: const Text('Clear override'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      if (_expFeaturesError != null)
        ServerAdminErrorView(palette: p, error: _expFeaturesError!)
      else
        AdminSection(
          palette: p,
          title: 'Experimental features',
          children: [
            if (_expFeatures == null || _expFeatures!.isEmpty)
              AdminTile(palette: p, title: 'No experimental features reported')
            else
              for (final entry in _expFeatures!.entries)
                SwitchListTile(
                  title: Text(entry.key),
                  subtitle: _featureLabels[entry.key] != null
                      ? Text(_featureLabels[entry.key]!)
                      : null,
                  value: entry.value,
                  onChanged: _busy ? null : (v) => _toggleFeature(entry.key, v),
                ),
          ],
        ),
      if (_pushersError != null)
        ServerAdminErrorView(palette: p, error: _pushersError!)
      else
        AdminSection(
          palette: p,
          title: 'Pushers (${_pushers?.length ?? 0})',
          children: [
            if (_pushers == null || _pushers!.isEmpty)
              AdminTile(palette: p, title: 'No pushers configured')
            else
              for (final pusher in _pushers!)
                AdminTile(
                  palette: p,
                  icon: Icons.notifications_active_outlined,
                  title: pusher.appDisplayName?.isNotEmpty == true
                      ? pusher.appDisplayName!
                      : pusher.appId,
                  subtitle:
                      '${pusher.deviceDisplayName ?? 'Device'} · ${pusher.kind ?? ''}\n'
                      '${pusher.url ?? pusher.pushkey}',
                ),
          ],
        ),
      if (_accountDataError != null)
        ServerAdminErrorView(palette: p, error: _accountDataError!)
      else if (_accountData != null) ...[
        JsonViewerCard(
          palette: p,
          title: 'Global account data (${_accountData!.global.length})',
          data: _accountData!.global,
        ),
        JsonViewerCard(
          palette: p,
          title: 'Room account data (${_accountData!.rooms.length})',
          data: _accountData!.rooms,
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
        title: widget.userId,
        busy: true,
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (_error != null || _user == null) {
      return AdminPage(
        palette: p,
        title: widget.userId,
        body: ServerAdminErrorView(
          palette: p,
          error: _error ?? 'User not found.',
          onRetry: _loadAll,
        ),
      );
    }
    final user = _user!;
    return DefaultTabController(
      length: 6,
      child: AdminPage(
        palette: p,
        title: user.displayLabel,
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
              tabs: const [
                Tab(text: 'Profile'),
                Tab(text: 'Security'),
                Tab(text: 'Devices'),
                Tab(text: 'Rooms'),
                Tab(text: 'Media'),
                Tab(text: 'Advanced'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildProfileTab(p, user),
                  _buildSecurityTab(p, user),
                  _buildDevicesTab(p),
                  _buildRoomsTab(p),
                  _buildMediaTab(p),
                  _buildAdvancedTab(p),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
