import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import '../../room_details.dart';
import '../spaces_admin/manage_authorised_spaces_screen.dart';
import '../spaces_admin/spaces_admin_features.dart';
import '../spaces_admin/spaces_admin_models.dart';
import 'admin_ui.dart';
import 'rooms_admin_features.dart';
import 'rooms_admin_models.dart';

/// Element X "Security & privacy": access (join rule), address and public
/// directory, encryption and history visibility. Each change is written
/// immediately and re-read from the server.
///
/// "Space members" access (`restricted` / `knock_restricted`) and its
/// authorised Spaces come from the spaces_admin module (Element X
/// ManageAuthorizedSpaces). For a Space, encryption and history visibility
/// are hidden as in Element X.
class SecurityPrivacyScreen extends StatefulWidget {
  const SecurityPrivacyScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.roomId,
  });
  final ChatBackend backend;
  final AppPalette palette;
  final String roomId;

  @override
  State<SecurityPrivacyScreen> createState() => _SecurityPrivacyScreenState();
}

class _SecurityPrivacyScreenState extends State<SecurityPrivacyScreen> {
  late final _owner = BackendSessionOwner(widget.backend);
  RoomDetails? _details;
  AuthorisedSpaces? _authorised;
  bool? _published;
  bool _loading = false;
  bool _busy = false;
  String? _error;
  int _generation = 0;

  RoomsAdminFeatures? get _admin => roomsAdminFeaturesOf(widget.backend);
  SpacesAdminFeatures? get _spaces => spacesAdminFeaturesOf(widget.backend);

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _generation++;
    _owner.release();
    super.dispose();
  }

  Future<void> _load() async {
    final generation = ++_generation;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final details = await widget.backend.getRoomDetails(widget.roomId);
      if (!mounted || !_owner.isCurrent || generation != _generation) return;
      AuthorisedSpaces? authorised;
      try {
        authorised = _spaces?.authorisedSpacesFor(
          widget.roomId,
          details.allowedRoomIds,
        );
      } catch (_) {
        authorised = null;
      }
      setState(() {
        _details = details;
        _authorised = authorised;
      });
      bool? published;
      try {
        published = await _admin?.isPublishedInDirectory(widget.roomId);
      } catch (_) {
        published = null;
      }
      if (mounted && _owner.isCurrent && generation == _generation) {
        setState(() => _published = published);
      }
    } catch (_) {
      if (mounted && _owner.isCurrent && generation == _generation) {
        setState(() {
          _details = null;
          _authorised = null;
          _error = ParallaxLocalizations.of(
            context,
          ).t('rooms_admin_could_not_load_room_settings');
        });
      }
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _write(String failure, Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } catch (_) {
      if (mounted && _owner.isCurrent) showAdminMessage(context, failure);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    if (mounted && _owner.isCurrent) await _load();
  }

  Future<void> _setJoinRule(String rule) async {
    final admin = _admin;
    if (admin == null || rule == _details?.joinRule) return;
    await _write(
      ParallaxLocalizations.of(
        context,
      ).t('rooms_admin_could_not_change_join_rule'),
      () => admin.setJoinRule(widget.roomId, rule),
    );
  }

  /// Element X: with one candidate Space it is used directly, otherwise the
  /// user picks the authorised Spaces first.
  Future<void> _selectSpaceMembers(String rule) async {
    final details = _details;
    final authorised = _authorised;
    if (details == null || authorised == null || rule == details.joinRule) {
      return;
    }
    final askToJoin = rule == 'knock_restricted';
    final current = details.joinRule;
    List<String>? ids;
    if ((current == 'restricted' || current == 'knock_restricted') &&
        details.allowedRoomIds.isNotEmpty) {
      // Switching between the two Space-member variants keeps the list.
      ids = details.allowedRoomIds;
    } else if (authorised.count == 1) {
      ids = [
        ...authorised.selectable.map((space) => space.id),
        ...authorised.unknown,
      ];
    } else {
      ids = await _pickSpaces(details, authorised);
    }
    if (ids == null || ids.isEmpty || !mounted || !_owner.isCurrent) return;
    await _writeSpaces(ids, askToJoin: askToJoin);
  }

  Future<List<String>?> _pickSpaces(
    RoomDetails details,
    AuthorisedSpaces authorised,
  ) => Navigator.of(context).push<List<String>>(
    MaterialPageRoute(
      builder: (_) => ManageAuthorisedSpacesScreen(
        backend: widget.backend,
        palette: widget.palette,
        spaces: authorised,
        initial: details.allowedRoomIds,
      ),
    ),
  );

  Future<void> _manageSpaces() async {
    final details = _details;
    final authorised = _authorised;
    if (details == null || authorised == null) return;
    final ids = await _pickSpaces(details, authorised);
    if (ids == null || ids.isEmpty || !mounted || !_owner.isCurrent) return;
    final current = details.allowedRoomIds.toSet();
    if (ids.length == current.length && current.containsAll(ids)) return;
    await _writeSpaces(ids, askToJoin: details.joinRule == 'knock_restricted');
  }

  Future<void> _writeSpaces(List<String> ids, {required bool askToJoin}) async {
    final spaces = _spaces;
    if (spaces == null) return;
    await _write(
      ParallaxLocalizations.of(
        context,
      ).t('rooms_admin_could_not_change_join_rule'),
      () =>
          spaces.setAuthorisedSpaces(widget.roomId, ids, askToJoin: askToJoin),
    );
  }

  String _spaceMembersDescription(
    RoomDetails details,
    ParallaxLocalizations l10n, {
    required bool askToJoin,
  }) {
    final authorised = _authorised;
    final ids = details.allowedRoomIds.isNotEmpty
        ? details.allowedRoomIds
        : [
            ...?authorised?.selectable.map((space) => space.id),
            ...?authorised?.unknown,
          ];
    final single = ids.length == 1
        ? (authorised?.nameOf(ids.single) ??
              l10n.t('rooms_admin_the_authorised_space'))
        : null;
    if (single == null) {
      return askToJoin
          ? l10n.t('rooms_admin_space_members_multi_ask')
          : l10n.t('rooms_admin_space_members_multi');
    }
    return askToJoin
        ? l10n.t('rooms_admin_space_members_single_ask', {'space': single})
        : l10n.t('rooms_admin_space_members_single', {'space': single});
  }

  Future<void> _setHistory(String visibility) async {
    final admin = _admin;
    if (admin == null || visibility == _details?.historyVisibility) return;
    await _write(
      ParallaxLocalizations.of(
        context,
      ).t('rooms_admin_could_not_change_history'),
      () => admin.setHistoryVisibility(widget.roomId, visibility),
    );
  }

  Future<void> _enableEncryption() async {
    final admin = _admin;
    if (admin == null) return;
    final l10n = ParallaxLocalizations.of(context);
    final confirmed = await confirmAction(
      context,
      title: l10n.t('rooms_admin_enable_encryption_title'),
      message: l10n.t('rooms_admin_enable_encryption_message'),
      confirm: l10n.t('rooms_admin_yes_enable_encryption'),
    );
    if (!confirmed || !mounted || !_owner.isCurrent) return;
    await _write(
      ParallaxLocalizations.of(
        context,
      ).t('rooms_admin_could_not_enable_encryption'),
      () => admin.enableEncryption(widget.roomId),
    );
  }

  Future<void> _editAddress(RoomDetails details) async {
    final admin = _admin;
    final server = admin?.homeserverName;
    if (admin == null || server == null) return;
    final current = details.canonicalAlias;
    final initial = current != null && serverNameOf(current) == server
        ? current.substring(1, current.lastIndexOf(':'))
        : roomAliasLocalpartFor(details.hasName ? details.name : '');
    final localpart = await showDialog<String>(
      context: context,
      builder: (_) => _AddressDialog(initial: initial, server: server),
    );
    if (localpart == null || !mounted || !_owner.isCurrent) return;
    await _write(
      ParallaxLocalizations.of(context).t('rooms_admin_could_not_set_address'),
      () => admin.setRoomAddress(widget.roomId, localpart),
    );
  }

  Future<void> _removeAddress() async {
    final admin = _admin;
    if (admin == null) return;
    final l10n = ParallaxLocalizations.of(context);
    final confirmed = await confirmAction(
      context,
      title: l10n.t('rooms_admin_remove_address_title'),
      message: l10n.t('rooms_admin_remove_address_message'),
      confirm: l10n.t('common_remove'),
      destructive: true,
    );
    if (!confirmed || !mounted || !_owner.isCurrent) return;
    await _write(
      ParallaxLocalizations.of(
        context,
      ).t('rooms_admin_could_not_remove_address'),
      () => admin.setRoomAddress(widget.roomId, null),
    );
  }

  Future<void> _setPublished(bool published) async {
    final admin = _admin;
    if (admin == null) return;
    await _write(
      ParallaxLocalizations.of(
        context,
      ).t('rooms_admin_could_not_change_directory'),
      () => admin.setPublishedInDirectory(widget.roomId, published),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    final details = _details;
    return AdminPage(
      palette: p,
      title: l10n.t('rooms_admin_security_and_privacy'),
      busy: _loading || _busy,
      body: details == null
          ? (_loading
                ? const SizedBox.shrink()
                : AdminPlaceholder(
                    palette: p,
                    icon: Icons.cloud_off_rounded,
                    title: l10n.t('rooms_admin_settings_unavailable'),
                    message: _error,
                    onRetry: _load,
                  ))
          : ListView(
              padding: const EdgeInsets.only(bottom: 28),
              children: _sections(details, !_busy && !_loading, l10n),
            ),
    );
  }

  Widget _radio<T>({
    required T value,
    required String title,
    String? subtitle,
    bool enabled = true,
  }) {
    final p = widget.palette;
    return RadioListTile<T>(
      value: value,
      enabled: enabled,
      title: Text(title, style: TextStyle(color: p.foreground)),
      subtitle: subtitle == null
          ? null
          : Text(subtitle, style: TextStyle(color: p.muted)),
    );
  }

  List<Widget> _sections(
    RoomDetails details,
    bool idle,
    ParallaxLocalizations l10n,
  ) {
    final p = widget.palette;
    final rule = details.joinRule == 'private' ? 'invite' : details.joinRule;
    final spaceMembers =
        details.joinRule == 'restricted' ||
        details.joinRule == 'knock_restricted';
    final spaceOptions = _spaces != null && (_authorised?.count ?? 0) > 0;
    final showRestricted =
        details.joinRule == 'restricted' ||
        (spaceOptions && details.supportsRestricted);
    final showKnockRestricted =
        details.joinRule == 'knock_restricted' ||
        (spaceOptions && supportsKnockRestricted(details));
    final showVisibility = details.isPublic || details.isKnockable;
    final history = details.historyVisibility;
    final worldReadableAllowed =
        details.isPublic && !details.encrypted || history == 'world_readable';
    final server = _admin?.homeserverName;
    return [
      if (details.canChangeJoinRule)
        AdminSection(
          palette: p,
          title: l10n.t('rooms_admin_access'),
          children: [
            RadioGroup<String>(
              groupValue: rule,
              onChanged: (value) {
                if (!idle || value == null) return;
                if (value == 'restricted' || value == 'knock_restricted') {
                  _selectSpaceMembers(value);
                } else {
                  _setJoinRule(value);
                }
              },
              child: Column(
                children: [
                  _radio(
                    value: 'invite',
                    title: l10n.t('rooms_admin_access_invite_only'),
                    subtitle: l10n.t('rooms_admin_access_invite_only_desc'),
                    enabled: idle,
                  ),
                  if (showRestricted)
                    _radio(
                      value: 'restricted',
                      title: l10n.t('rooms_admin_access_space_members'),
                      subtitle: _spaceMembersDescription(
                        details,
                        l10n,
                        askToJoin: false,
                      ),
                      enabled: idle && spaceOptions,
                    ),
                  _radio(
                    value: 'knock',
                    title: l10n.t('rooms_admin_access_ask_to_join'),
                    subtitle: details.supportsKnock
                        ? l10n.t('rooms_admin_access_ask_everyone_desc')
                        : l10n.t('rooms_admin_needs_newer_room_version'),
                    enabled: idle && details.supportsKnock,
                  ),
                  _radio(
                    value: 'public',
                    title: l10n.t('rooms_admin_access_anyone'),
                    subtitle: l10n.t('rooms_admin_access_public_desc'),
                    enabled: idle,
                  ),
                  if (showKnockRestricted)
                    _radio(
                      value: 'knock_restricted',
                      title: l10n.t('rooms_admin_access_ask_space_members'),
                      subtitle: _spaceMembersDescription(
                        details,
                        l10n,
                        askToJoin: true,
                      ),
                      enabled: idle && spaceOptions,
                    ),
                ],
              ),
            ),
            if (spaceMembers && spaceOptions)
              AdminTile(
                palette: p,
                icon: Icons.workspaces_outline,
                title: l10n.t('rooms_admin_manage_spaces'),
                subtitle: l10n.t('rooms_admin_authorised_spaces_count', {
                  'count': details.allowedRoomIds.length,
                }),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: idle ? _manageSpaces : null,
              ),
          ],
        ),
      if (showVisibility && details.canChangeAddress)
        AdminSection(
          palette: p,
          title: l10n.t('rooms_admin_visibility'),
          footer: l10n.t('rooms_admin_visibility_footer'),
          children: [
            AdminTile(
              palette: p,
              icon: Icons.alternate_email_rounded,
              title:
                  details.canonicalAlias ?? l10n.t('rooms_admin_add_address'),
              subtitle: details.canonicalAlias == null
                  ? l10n.t('rooms_admin_address_example_server', {
                      'server': server ?? 'example.org',
                    })
                  : l10n.t('rooms_admin_room_address'),
              trailing: details.canonicalAlias == null
                  ? const Icon(Icons.add_rounded)
                  : IconButton(
                      tooltip: l10n.t('rooms_admin_remove_address'),
                      onPressed: idle ? _removeAddress : null,
                      icon: const Icon(Icons.delete_outline_rounded),
                    ),
              onTap: idle ? () => _editAddress(details) : null,
            ),
            SwitchListTile(
              title: Text(
                l10n.t('rooms_admin_visible_in_public_directory'),
                style: TextStyle(color: p.foreground),
              ),
              subtitle: Text(
                _published == null
                    ? l10n.t('rooms_admin_could_not_check_directory')
                    : l10n.t('rooms_admin_visible_in_public_directory_desc'),
                style: TextStyle(color: p.muted),
              ),
              value: _published ?? false,
              onChanged:
                  idle &&
                      _published != null &&
                      (details.canonicalAlias != null || _published == true)
                  ? _setPublished
                  : null,
            ),
          ],
        ),
      if (!details.isSpace &&
          (details.encrypted || details.canEnableEncryption))
        AdminSection(
          palette: p,
          title: l10n.t('rooms_admin_encryption'),
          footer: l10n.t('rooms_admin_encryption_footer'),
          children: [
            SwitchListTile(
              title: Text(
                l10n.t('rooms_admin_enable_e2ee'),
                style: TextStyle(color: p.foreground),
              ),
              value: details.encrypted,
              onChanged: idle && !details.encrypted
                  ? (_) => _enableEncryption()
                  : null,
            ),
          ],
        ),
      if (details.canChangeHistory && !details.isSpace)
        AdminSection(
          palette: p,
          title: l10n.t('rooms_admin_who_can_read_history'),
          footer: l10n.t('rooms_admin_history_footer'),
          children: [
            RadioGroup<String>(
              groupValue: history,
              onChanged: (value) {
                if (idle && value != null) _setHistory(value);
              },
              child: Column(
                children: [
                  _radio(
                    value: 'shared',
                    title: l10n.t('rooms_admin_history_shared'),
                    enabled: idle,
                  ),
                  _radio(
                    value: 'invited',
                    title: l10n.t('rooms_admin_history_invited'),
                    enabled: idle,
                  ),
                  if (history == 'joined')
                    _radio(
                      value: 'joined',
                      title: l10n.t('rooms_admin_history_joined'),
                      enabled: idle,
                    ),
                  if (worldReadableAllowed)
                    _radio(
                      value: 'world_readable',
                      title: l10n.t('rooms_admin_history_world_readable'),
                      enabled: idle,
                    ),
                ],
              ),
            ),
          ],
        ),
    ];
  }
}

class _AddressDialog extends StatefulWidget {
  const _AddressDialog({required this.initial, required this.server});
  final String initial;
  final String server;

  @override
  State<_AddressDialog> createState() => _AddressDialogState();
}

class _AddressDialogState extends State<_AddressDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final value = _controller.text.trim();
    final valid = isValidAliasLocalpart(value);
    return AlertDialog(
      title: Text(l10n.t('rooms_admin_edit_address')),
      content: TextField(
        controller: _controller,
        autofocus: true,
        autocorrect: false,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          labelText: l10n.t('rooms_admin_address'),
          prefixText: '#',
          suffixText: ':${widget.server}',
          errorText: value.isEmpty || valid
              ? null
              : l10n.t('rooms_admin_invalid_address'),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.t('common_cancel')),
        ),
        FilledButton(
          onPressed: valid ? () => Navigator.pop(context, value) : null,
          child: Text(l10n.t('common_save')),
        ),
      ],
    );
  }
}
