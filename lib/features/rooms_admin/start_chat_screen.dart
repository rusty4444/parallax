import 'package:flutter/material.dart';

import '../../app_theme.dart';
import '../../chat_backend.dart';
import '../../directory_screen.dart';
import '../../l10n/app_localizations.dart';
import '../../messaging_features.dart';
import '../../room_avatar.dart';
import '../../space_browser_screen.dart';
import '../spaces_admin/space_options_sheet.dart' show openCreateSpace;
import '../spaces_admin/spaces_admin_features.dart';
import 'admin_ui.dart';
import 'create_room_screen.dart';
import 'join_room_screen.dart';
import 'rooms_admin_features.dart';
import 'rooms_admin_models.dart';
import 'share_text.dart';
import 'user_search.dart';

/// Element X "Start chat": find someone to message, create a room, join one
/// by address or browse the directory. Pops the room ID to open.
class StartChatScreen extends StatefulWidget {
  const StartChatScreen({
    super.key,
    required this.backend,
    required this.palette,
  });
  final ChatBackend backend;
  final AppPalette palette;

  @override
  State<StartChatScreen> createState() => _StartChatScreenState();
}

class _StartChatScreenState extends State<StartChatScreen>
    with UserSearchMixin {
  bool _starting = false;

  @override
  ChatBackend get searchBackend => widget.backend;

  RoomsAdminFeatures? get _admin => roomsAdminFeaturesOf(widget.backend);

  @override
  void initState() {
    super.initState();
    searchOwner; // Pin the session before any account change.
  }

  @override
  void dispose() {
    disposeSearch();
    super.dispose();
  }

  void _finish(String? roomId) {
    if (mounted && searchOwner.isCurrent && roomId != null) {
      Navigator.pop(context, roomId);
    }
  }

  Future<void> _message(DirectoryUser user) async {
    if (_starting) return;
    final admin = _admin;
    final existing = admin?.existingDirectChat(user.id);
    if (existing != null) return _finish(existing);
    final name = user.name?.trim().isNotEmpty == true ? user.name! : user.id;
    final l10n = ParallaxLocalizations.of(context);
    final confirmed = await confirmAction(
      context,
      title: l10n.t('rooms_admin_start_chat'),
      message: l10n.t('rooms_admin_start_chat_confirm', {'name': name}),
      confirm: l10n.t('rooms_admin_start_chat'),
    );
    if (!confirmed || !mounted || !searchOwner.isCurrent) return;
    setState(() => _starting = true);
    try {
      String? roomId;
      if (admin != null) {
        roomId = await admin.startDirectChat(user.id);
      } else {
        await widget.backend.createDirectChat(user.id);
        roomId = widget.backend.activeRoomId;
      }
      _finish(roomId);
    } catch (_) {
      if (mounted && searchOwner.isCurrent) {
        showAdminMessage(
          context,
          ParallaxLocalizations.of(context).t('rooms_admin_start_chat_error'),
        );
      }
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  Future<void> _push(Widget screen) async {
    final roomId = await Navigator.of(
      context,
    ).push<String>(MaterialPageRoute(builder: (_) => screen));
    _finish(roomId);
  }

  /// Element X "Create space": after creating it, browse the new Space;
  /// a room opened there is returned to the inbox.
  Future<void> _newSpace() async {
    final spaceId = await openCreateSpace(
      context,
      backend: widget.backend,
      palette: widget.palette,
    );
    if (spaceId == null || !mounted || !searchOwner.isCurrent) return;
    final roomId = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => SpaceBrowserScreen(
          backend: widget.backend,
          palette: widget.palette,
          spaceId: spaceId,
        ),
      ),
    );
    if (!mounted || !searchOwner.isCurrent) return;
    Navigator.pop(context, roomId);
  }

  Future<void> _invitePeople() async {
    final userId = widget.backend.userId;
    if (userId == null) return;
    final l10n = ParallaxLocalizations.of(context);
    try {
      await shareText(
        l10n.t('rooms_admin_invite_share_text', {'link': matrixToLink(userId)}),
        subject: l10n.t('rooms_admin_invite_share_subject'),
      );
    } catch (_) {
      if (mounted && searchOwner.isCurrent) {
        showAdminMessage(
          context,
          ParallaxLocalizations.of(
            context,
          ).t('rooms_admin_could_not_open_sharing'),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final p = widget.palette;
    final term = searchController.text.trim();
    final candidates = searchCandidates;
    final recent = [
      for (final room in widget.backend.rooms)
        if (room.isDirect && !room.invited) room,
    ].take(5).toList();
    return AdminPage(
      palette: p,
      title: l10n.t('rooms_admin_start_chat'),
      busy: _starting || searching,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          UserSearchField(
            controller: searchController,
            enabled: !_starting,
            onChanged: (text) => queueSearch(text),
            onSubmitted: (text) => queueSearch(text, immediate: true),
          ),
          Expanded(
            child: term.isEmpty
                ? ListView(
                    padding: const EdgeInsets.only(bottom: 24),
                    children: [
                      AdminSection(
                        palette: p,
                        children: [
                          AdminTile(
                            palette: p,
                            icon: Icons.add_comment_outlined,
                            title: l10n.t('rooms_admin_new_room'),
                            onTap: _starting
                                ? null
                                : () => _push(
                                    CreateRoomScreen(
                                      backend: widget.backend,
                                      palette: p,
                                    ),
                                  ),
                          ),
                          if (spacesAdminFeaturesOf(widget.backend) != null)
                            AdminTile(
                              palette: p,
                              icon: Icons.workspaces_outline,
                              title: l10n.t('rooms_admin_new_space'),
                              onTap: _starting ? null : _newSpace,
                            ),
                          if (_admin != null)
                            AdminTile(
                              palette: p,
                              icon: Icons.tag_rounded,
                              title: l10n.t('rooms_admin_join_room_by_address'),
                              onTap: _starting
                                  ? null
                                  : () => _push(
                                      JoinRoomScreen(
                                        backend: widget.backend,
                                        palette: p,
                                      ),
                                    ),
                            ),
                          AdminTile(
                            palette: p,
                            icon: Icons.travel_explore_rounded,
                            title: l10n.t('rooms_admin_room_directory'),
                            onTap: _starting
                                ? null
                                : () => _push(
                                    DirectoryScreen(
                                      backend: widget.backend,
                                      palette: p,
                                    ),
                                  ),
                          ),
                          AdminTile(
                            palette: p,
                            icon: Icons.share_outlined,
                            title: l10n.t(
                              'rooms_admin_invite_people_to_parallax',
                            ),
                            onTap: _invitePeople,
                          ),
                        ],
                      ),
                      if (recent.isNotEmpty)
                        AdminSection(
                          palette: p,
                          title: l10n.t('rooms_admin_recent'),
                          children: [
                            for (final room in recent)
                              ListTile(
                                leading: RoomAvatar(
                                  room: room,
                                  backend: widget.backend,
                                  palette: p,
                                  size: 42,
                                ),
                                title: Text(
                                  room.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: p.foreground,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                onTap: () => _finish(room.id),
                              ),
                          ],
                        ),
                    ],
                  )
                : candidates.isEmpty
                ? AdminPlaceholder(
                    palette: p,
                    icon: Icons.person_search_outlined,
                    title:
                        searchError ??
                        (searching
                            ? l10n.t('rooms_admin_searching')
                            : l10n.t('rooms_admin_no_people_found')),
                    message: searching
                        ? null
                        : l10n.t('rooms_admin_try_full_matrix_id'),
                    onRetry: searchError == null
                        ? null
                        : () => queueSearch(term, immediate: true),
                  )
                : ListView.builder(
                    itemCount: candidates.length,
                    itemBuilder: (context, index) => UserResultTile(
                      backend: widget.backend,
                      palette: p,
                      user: candidates[index],
                      onTap: _starting
                          ? null
                          : () => _message(candidates[index]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
