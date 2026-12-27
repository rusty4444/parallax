import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'app_theme.dart';
import 'attachment_picker.dart';
import 'chat_backend.dart';
import 'feature_settings_scope.dart';
import 'features/reactions/reaction_hooks.dart';
import 'features/reactions/emoji_picker_sheet.dart';
import 'features/reactions/quick_reaction_settings.dart';
import 'features/rich_timeline/message_actions.dart';
import 'features/rich_timeline/rich_timeline_hooks.dart';
import 'features/scheduled/undo_send.dart';
import 'hooks/registry.dart';
import 'features/rooms_admin/rooms_admin_features.dart';
import 'l10n/app_localizations.dart';
import 'media_viewer.dart';
import 'message_draft_store.dart';
import 'message_receipts_sheet.dart';
import 'messaging_features.dart';
import 'rich_message_composer.dart';
import 'thread_screen.dart';
import 'photo_picker.dart';
import 'room_avatar.dart';
import 'room_background_store.dart';
import 'room_details_screen.dart';
import 'room_draft_owner.dart';
import 'timeline/timeline_view.dart';
import 'widgets.dart';
import 'features/composer/edit_markdown.dart';
import 'haptics.dart';
import 'timeline/double_tap_react.dart';
import 'timeline/message_lift.dart';
import 'features/appearance/bubble_colours.dart';
import 'features/appearance/bubble_colours_screen.dart';
import 'features/appearance/chat_theme.dart';
import 'features/appearance/room_theme_sync.dart';
import 'features/chat_lock/chat_lock_gate.dart';
import 'pending_failure.dart';
import 'package:flutter/services.dart';

class RoomScreen extends StatelessWidget {
  const RoomScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.roomId,
    this.backgroundStore,
    this.draftStore,
    this.bubbleColourStore,
    this.embedded = false,
  });
  final ChatBackend backend;
  final AppPalette palette;
  final String roomId;
  final RoomBackgroundStore? backgroundStore;
  final MessageDraftStore? draftStore;

  /// Per-room bubble colours (defaults to the shared store).
  final RoomBubbleColourStore? bubbleColourStore;

  /// True when shown in the tablet/foldable detail pane rather than as a
  /// pushed route: there is no route to pop, so the back arrow is hidden.
  final bool embedded;

  @override
  Widget build(BuildContext context) {
    var roomName = ParallaxLocalizations.of(context).t('room_default_name');
    for (final room in backend.rooms) {
      if (room.id == roomId) {
        roomName = room.name;
        break;
      }
    }
    return ChatLockGate(
      roomId: roomId,
      roomName: roomName,
      palette: palette,
      child: _OwnedRoomScreen(
        key: ValueKey((
          backend,
          BackendSessionOwner.keyFor(backend),
          backend.userId,
          roomId,
        )),
        backend: backend,
        palette: palette,
        roomId: roomId,
        backgroundStore: backgroundStore,
        draftStore: draftStore,
        bubbleColourStore: bubbleColourStore,
        embedded: embedded,
      ),
    );
  }
}

/// Changing the room/backend replaces the entire owner, including pending
/// reads, edit buffers and timers, even when a caller reuses the public widget.
class _OwnedRoomScreen extends StatefulWidget {
  const _OwnedRoomScreen({
    super.key,
    required this.backend,
    required this.palette,
    required this.roomId,
    this.backgroundStore,
    this.draftStore,
    this.bubbleColourStore,
    this.embedded = false,
  });
  final ChatBackend backend;
  final AppPalette palette;
  final String roomId;
  final RoomBackgroundStore? backgroundStore;
  final MessageDraftStore? draftStore;

  /// Per-room bubble colours (defaults to the shared store).
  final RoomBubbleColourStore? bubbleColourStore;

  /// Shown in the detail pane, not as a route (see [RoomScreen.embedded]).
  final bool embedded;

  @override
  State<_OwnedRoomScreen> createState() => _RoomScreenState();
}

class _RoomTimelineScope {
  _RoomTimelineOwner? current;
}

/// The newest mounted route for one room owns its shared backend timeline.
/// Replacing a room route can mount the new state before the old state is
/// disposed; the old state must not close the replacement's timeline.
class _RoomTimelineOwner {
  _RoomTimelineOwner._(this._key, this._scope);

  factory _RoomTimelineOwner.claim(BackendSessionOwner session, String roomId) {
    final key = (session.backend, session.accountKey, session.userId, roomId);
    final scope = _scopes.putIfAbsent(key, _RoomTimelineScope.new);
    final owner = _RoomTimelineOwner._(key, scope);
    scope.current = owner;
    return owner;
  }

  static final _scopes =
      <(ChatBackend, String?, String?, String), _RoomTimelineScope>{};
  final (ChatBackend, String?, String?, String) _key;
  final _RoomTimelineScope _scope;

  bool get isCurrent => identical(_scope.current, this);

  void release() {
    if (!isCurrent) return;
    _scope.current = null;
    _scopes.remove(_key);
  }
}

class _RoomScreenState extends State<_OwnedRoomScreen>
    with WidgetsBindingObserver {
  final _draft = TextEditingController();
  late final _owner = BackendSessionOwner(widget.backend);
  late final _timelineOwner = _RoomTimelineOwner.claim(_owner, widget.roomId);
  MessageDraftStore? _draftStore;
  RoomDraftOwner? _draftOwner;
  Future<void>? _draftLoading;
  Timer? _draftTimer;
  bool _draftLoaded = false;
  bool _draftReadFailed = false;
  bool _draftDirty = false;
  bool _settingDraft = false;
  bool _draftStarted = false;
  bool _sending = false;
  int _draftRevision = 0;
  int _normalRevision = 0;
  int _composerContext = 0;
  String _normalDraft = '';
  String _lastDraftText = '';
  final _pendingActions = <String>{};

  MessagingFeatures? get _features => widget.backend is MessagingFeatures
      ? widget.backend as MessagingFeatures
      : null;
  Timer? _typingStopTimer;
  DateTime? _lastTypingSent;
  bool _typing = false;
  ChatEntry? _replyingTo;
  ChatEntry? _editing;
  int _composerFocusRequest = 0;
  final _legacyComposerFocus = FocusNode(debugLabel: 'RoomComposer');
  late final _backgroundStore = widget.backgroundStore ?? RoomBackgroundStore();
  late final _bubbleStore =
      widget.bubbleColourStore ?? RoomBubbleColourStore.shared;
  late BubbleColours _bubbleColours =
      _bubbleStore.cached(widget.roomId) ?? BubbleColours.none;
  late final RoomThemeSync _themeSync = RoomThemeSync(
    widget.backend,
    colours: _bubbleStore,
    backgrounds: _backgroundStore,
  );
  File? _background;

  /// This room's background is kept on this device only (not synced).
  bool _backgroundDeviceOnly = false;

  /// The chat theme someone set for everyone in this room, and its picture.
  late final ChatThemeSync _chatThemes = ChatThemeSync.of(widget.backend);
  ChatTheme? _chatTheme;
  File? _chatThemeBackground;
  bool _chatThemeBusy = false;
  int _backgroundVersion = 0;
  ImageProvider? _shownBackgroundImage;
  bool _backgroundBusy = false;
  bool _opening = true;
  bool _loadingOlder = false;
  double _emptyPullDistance = 0;
  bool _emptyPullTriggered = false;
  bool _emptyPullArmed = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _draft.addListener(_draftChanged);
    _loadBackground();
    _bubbleStore.addListener(_bubbleColoursChanged);
    widget.backend.addListener(_syncedThemeChanged);
    unawaited(
      _bubbleStore.load(widget.roomId).then((_) {
        _bubbleColoursChanged();
        return _reconcileTheme();
      }),
    );
    unawaited(_loadBackgroundDeviceOnly());
    _chatThemes.attach();
    _chatThemes.store.addListener(_chatThemeChanged);
    unawaited(_loadChatTheme());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _owner.isCurrent && _timelineOwner.isCurrent) {
        unawaited(_open());
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_draftStarted || _features == null) return;
    _draftStarted = true;
    _draftStore =
        widget.draftStore ??
        FeatureSettingsScope.maybeOf(context)?.draftStore ??
        MessageDraftStore();
    final account = _owner.accountKey;
    if (account != null && account.isNotEmpty) {
      _draftOwner = RoomDraftOwner.claim(account, widget.roomId);
    }
    unawaited(_loadDraft());
  }

  Future<void> _loadDraft() => _draftLoading ??= _readDraft().whenComplete(() {
    _draftLoading = null;
  });

  Future<void> _readDraft() async {
    final account = _owner.accountKey;
    final store = _draftStore;
    final draftOwner = _draftOwner;
    if (!mounted ||
        !_owner.isCurrent ||
        account == null ||
        account.isEmpty ||
        store == null ||
        draftOwner == null ||
        !draftOwner.isCurrent) {
      return;
    }
    final revision = _draftRevision;
    try {
      final saved = await draftOwner.read(store) ?? '';
      if (!_owner.isCurrent || !draftOwner.isCurrent) return;
      _draftLoaded = true;
      _draftReadFailed = false;
      // Hydration (including a retry) never replaces a user-edited normal
      // buffer. Keep the saved buffer available to detached flush/edit owners
      // without accessing the controller after route disposal.
      final restoreNormal = _normalRevision == 0;
      if (restoreNormal) _normalDraft = saved;
      if (!mounted) return;
      if (restoreNormal && revision == _draftRevision && _editing == null) {
        if (_draft.text != saved) _draftRevision++;
        _setDraft(saved);
      } else if (_editing == null) {
        _draftDirty = true;
        _scheduleDraft();
      }
      setState(() {});
    } catch (_) {
      if (_owner.isCurrent && draftOwner.isCurrent) {
        _draftReadFailed = true;
        if (mounted) setState(() {});
      }
    }
  }

  void _setDraft(String text) {
    _settingDraft = true;
    _lastDraftText = text;
    _draft.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    _settingDraft = false;
  }

  void _draftChanged() {
    if (_settingDraft || !_owner.isCurrent || _lastDraftText == _draft.text) {
      return;
    }
    _lastDraftText = _draft.text;
    _draftRevision++;
    if (_editing != null) return;
    _normalRevision++;
    _draftOwner?.revise();
    _normalDraft = _draft.text;
    _draftDirty = true;
    _scheduleDraft();
  }

  void _scheduleDraft() {
    _draftTimer?.cancel();
    if (!_draftLoaded || _draftReadFailed) return;
    _draftTimer = Timer(const Duration(milliseconds: 350), () {
      unawaited(_flushDraft());
    });
  }

  Future<void> _flushClosingDraft() async {
    // State.dispose cannot await hydration. Capture the ordinary buffer now,
    // and retain both owners through the read and its fenced storage write.
    // A replacement route/session can revoke this work even for identical text.
    final text = _normalDraft;
    final edited = _normalRevision != 0;
    final owner = _owner;
    final draftOwner = _draftOwner;
    owner.retain();
    draftOwner?.retain();
    try {
      final loading = _draftLoading;
      if (loading != null) await loading;
      await _flushDraft(snapshot: edited ? text : null);
    } finally {
      draftOwner?.release();
      owner.release();
    }
  }

  Future<void> _flushDraft({bool accepted = false, String? snapshot}) async {
    _draftTimer?.cancel();
    final account = _owner.accountKey;
    final store = _draftStore;
    final draftOwner = _draftOwner;
    if (!_owner.isCurrent ||
        !_draftLoaded ||
        _draftReadFailed ||
        !_draftDirty ||
        account == null ||
        store == null ||
        draftOwner == null ||
        !draftOwner.isCurrent) {
      return;
    }
    // Acceptance may remove the durable snapshot, but must not replace the
    // live buffer before the composer's acknowledgement. A context change
    // during this write can then re-persist even an identical visible body.
    final text = accepted ? '' : snapshot ?? _normalDraft;
    final revision = draftOwner.revision;
    _draftDirty = false;
    final owner = _owner;
    owner.retain();
    try {
      await draftOwner.write(
        store,
        text,
        revision: revision,
        sessionIsCurrent: () => owner.isCurrent,
      );
    } catch (_) {
      final current =
          owner.isCurrent &&
          draftOwner.isCurrent &&
          draftOwner.revision == revision;
      if (current) _draftDirty = true;
      if (mounted && current) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('room_draft_save_failed'),
            ),
          ),
        );
      }
    } finally {
      owner.release();
    }
  }

  void _cancelComposerContext() {
    if (!mounted || !_owner.isCurrent) return;
    setState(() {
      _advanceComposerContext();
      if (_editing != null) _setDraft(_normalDraft);
      _replyingTo = null;
      _editing = null;
    });
  }

  void _advanceComposerContext() {
    _composerContext++;
    _draftOwner?.revise();
    _draftDirty = true;
    _scheduleDraft();
  }

  Object? _sendContext() =>
      mounted && _owner.isCurrent && (_draftOwner?.isCurrent ?? true)
      ? _composerContext
      : null;

  void _acknowledgeComposer(int contextRevision, bool textCleared) {
    if (!textCleared ||
        !mounted ||
        !_owner.isCurrent ||
        contextRevision != _composerContext) {
      return;
    }
    setState(() {
      // Run after the composer's clear, while edits remain isolated from the
      // ordinary draft. Equal text must not become a second clear.
      if (_editing != null) _setDraft(_normalDraft);
      _editing = null;
      _replyingTo = null;
      _composerContext++;
    });
    _stopTyping();
  }

  void _bubbleColoursChanged() {
    final colours = _bubbleStore.cached(widget.roomId);
    if (!mounted || colours == null || colours == _bubbleColours) return;
    setState(() => _bubbleColours = colours);
  }

  void _syncedThemeChanged() {
    if (_themeSync.remoteChanged(widget.roomId)) unawaited(_reconcileTheme());
  }

  /// Brings this room's bubble colours and background in line with the
  /// account (another device may have changed them), and uploads changes
  /// this device made offline. Colours reach the screen through the bubble
  /// colour store; a new background file is shown here.
  Future<void> _reconcileTheme() async {
    if (!mounted || !_owner.isCurrent) return;
    _themeSync.remoteChanged(widget.roomId);
    try {
      await _themeSync.reconcileColours(widget.roomId);
    } catch (_) {
      // Offline: this device's colours stay; retried on the next change.
    }
    if (!mounted || !_owner.isCurrent) return;
    try {
      if (await _themeSync.reconcileBackground(widget.roomId)) {
        await _showStoredBackground();
      }
    } catch (_) {
      // Offline or the picture can't be read: keep this device's background.
    }
  }

  Future<void> _showStoredBackground() async {
    if (!mounted || !_owner.isCurrent) return;
    final file = await _backgroundStore.fileFor(widget.roomId);
    if (!mounted || !_owner.isCurrent) return;
    setState(() {
      _background = file;
      _backgroundVersion++;
    });
  }

  Future<void> _loadBackgroundDeviceOnly() async {
    try {
      final deviceOnly = await _themeSync.backgroundDeviceOnly(widget.roomId);
      if (mounted && _owner.isCurrent && deviceOnly != _backgroundDeviceOnly) {
        setState(() => _backgroundDeviceOnly = deviceOnly);
      }
    } catch (_) {
      // Unreadable: the background syncs, as by default.
    }
  }

  Future<void> _toggleBackgroundDeviceOnly() async {
    if (!mounted || !_owner.isCurrent || _backgroundBusy) return;
    final deviceOnly = !_backgroundDeviceOnly;
    setState(() {
      _backgroundBusy = true;
      _backgroundDeviceOnly = deviceOnly;
    });
    try {
      if (await _themeSync.setBackgroundDeviceOnly(widget.roomId, deviceOnly)) {
        await _showStoredBackground();
      }
    } catch (_) {
      if (mounted && _owner.isCurrent) _showBackgroundError();
      await _loadBackgroundDeviceOnly();
    } finally {
      if (mounted && _owner.isCurrent) setState(() => _backgroundBusy = false);
    }
  }

  Future<void> _loadChatTheme() async {
    try {
      await _chatThemes.store.load(widget.roomId);
      _chatThemeChanged();
      await _chatThemes.refresh(widget.roomId);
    } catch (_) {
      // Offline: the theme already known here stays.
    }
  }

  void _chatThemeChanged() => unawaited(_showChatTheme());

  Future<void> _showChatTheme() async {
    if (!mounted || !_owner.isCurrent) return;
    final theme = _chatThemes.store.cached(widget.roomId);
    File? picture;
    try {
      picture = await _chatThemes.store.pictureFile(widget.roomId);
    } catch (_) {}
    if (!mounted || !_owner.isCurrent) return;
    final newPicture =
        picture?.path != _chatThemeBackground?.path ||
        theme?.backgroundUrl != _chatTheme?.backgroundUrl;
    if (!mounted || !_owner.isCurrent) return;
    setState(() {
      _chatTheme = theme;
      _chatThemeBackground = picture;
      if (newPicture) _backgroundVersion++;
    });
  }

  /// Share this device's look with everyone in the chat, or remove the
  /// chat's theme. Sharing moves your own colours/background for this chat
  /// into the chat theme, so later changes by others show here too.
  Future<void> _openChatThemeSheet() async {
    if (!mounted || !_owner.isCurrent || _chatThemeBusy) return;
    final ownColours = !_bubbleColours.isEmpty;
    final ownBackground = _background != null;
    final theme = _chatTheme;
    final canRemove = theme != null && !theme.isEmpty;
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      // Scrolls on short screens and at large text sizes.
      isScrollControlled: true,
      builder: (sheetContext) {
        final l10n = ParallaxLocalizations.of(sheetContext);
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: Text(
                    l10n.t('room_chat_theme_title'),
                    style: Theme.of(sheetContext).textTheme.titleMedium,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: Text(l10n.t('room_chat_theme_desc')),
                ),
                if (ownColours)
                  ListTile(
                    key: const ValueKey('chat-theme-share-colours'),
                    leading: const Icon(Icons.format_color_fill_rounded),
                    title: Text(l10n.t('room_chat_theme_share_colours')),
                    onTap: () =>
                        Navigator.pop(sheetContext, ChatThemeChange.colours),
                  ),
                if (ownBackground)
                  ListTile(
                    key: const ValueKey('chat-theme-share-background'),
                    leading: const Icon(Icons.wallpaper_outlined),
                    title: Text(l10n.t('room_chat_theme_share_background')),
                    onTap: () =>
                        Navigator.pop(sheetContext, ChatThemeChange.background),
                  ),
                if (ownColours && ownBackground)
                  ListTile(
                    key: const ValueKey('chat-theme-share-both'),
                    leading: const Icon(Icons.palette_outlined),
                    title: Text(l10n.t('room_chat_theme_share_both')),
                    onTap: () =>
                        Navigator.pop(sheetContext, ChatThemeChange.theme),
                  ),
                if (canRemove)
                  ListTile(
                    key: const ValueKey('chat-theme-remove'),
                    leading: const Icon(Icons.format_color_reset_rounded),
                    title: Text(l10n.t('room_chat_theme_remove')),
                    onTap: () =>
                        Navigator.pop(sheetContext, ChatThemeChange.reset),
                  ),
                if (!ownColours && !ownBackground && !canRemove)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                    child: Text(l10n.t('room_chat_theme_empty_hint')),
                  ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
    if (choice == null || !mounted || !_owner.isCurrent) return;
    await _shareChatTheme(choice);
  }

  Future<void> _shareChatTheme(String choice) async {
    final shareColours =
        choice == ChatThemeChange.colours || choice == ChatThemeChange.theme;
    final shareBackground =
        choice == ChatThemeChange.background || choice == ChatThemeChange.theme;
    setState(() => _chatThemeBusy = true);
    try {
      final colours = shareColours ? _bubbleColours : null;
      final background = shareBackground
          ? await _background?.readAsBytes()
          : null;
      if (shareBackground && background == null) return;
      await _chatThemes.share(
        widget.roomId,
        colours: colours,
        background: background,
        reset: choice == ChatThemeChange.reset,
      );
      if (!mounted || !_owner.isCurrent) return;
      // Now the chat theme: drop this account's own copy for the chat.
      if (colours != null) {
        await _bubbleStore.save(widget.roomId, BubbleColours.none);
        unawaited(
          _themeSync.coloursChanged(widget.roomId).catchError((Object _) {}),
        );
      }
      if (background != null) {
        await _backgroundStore.clear(widget.roomId);
        if (mounted && _owner.isCurrent) setState(() => _background = null);
        unawaited(
          _themeSync.backgroundChanged(widget.roomId).catchError((Object _) {}),
        );
      }
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('room_chat_theme_set_failed'),
            ),
          ),
        );
      }
    } finally {
      if (mounted && _owner.isCurrent) setState(() => _chatThemeBusy = false);
    }
  }

  Future<void> _openBubbleColours(String roomName) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => BubbleColoursScreen(
            roomId: widget.roomId,
            roomName: roomName,
            palette: widget.palette,
            store: _bubbleStore,
            themeSync: _themeSync,
          ),
        ),
      );

  Future<void> _loadBackground() async {
    try {
      final file = await _backgroundStore.fileFor(widget.roomId);
      if (mounted && _owner.isCurrent) setState(() => _background = file);
    } catch (_) {
      if (mounted && _owner.isCurrent) _showBackgroundError();
    }
  }

  void _showBackgroundError() => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        ParallaxLocalizations.of(context).t('room_background_update_failed'),
      ),
    ),
  );

  Future<void> _chooseBackground() async {
    if (!mounted || !_owner.isCurrent || _backgroundBusy) return;
    try {
      final selection = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        requestFullMetadata: false,
      );
      if (selection == null || !mounted || !_owner.isCurrent) return;
      setState(() => _backgroundBusy = true);
      final file = await _backgroundStore.replace(widget.roomId, selection);
      if (mounted && _owner.isCurrent) {
        setState(() {
          _background = file;
          _backgroundVersion++;
        });
      }
      // Uploaded in the background; offline, it goes when the app is next
      // online.
      unawaited(
        _themeSync.backgroundChanged(widget.roomId).catchError((Object _) {}),
      );
    } catch (_) {
      if (mounted && _owner.isCurrent) _showBackgroundError();
    } finally {
      if (mounted && _owner.isCurrent) setState(() => _backgroundBusy = false);
    }
  }

  Future<void> _clearBackground() async {
    if (!mounted || !_owner.isCurrent || _backgroundBusy) return;
    setState(() => _backgroundBusy = true);
    try {
      await _backgroundStore.clear(widget.roomId);
      if (mounted && _owner.isCurrent) {
        setState(() {
          _background = null;
          _backgroundVersion++;
        });
        final preferences = FeatureSettingsScope.maybeOf(context)?.preferences;
        if (_chatThemeBackground != null &&
            (preferences?.showChatThemes ?? true)) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                ParallaxLocalizations.of(
                  context,
                ).t('room_background_fallback_to_chat_theme'),
              ),
            ),
          );
        }
      }
      unawaited(
        _themeSync.backgroundChanged(widget.roomId).catchError((Object _) {}),
      );
    } catch (_) {
      if (mounted && _owner.isCurrent) _showBackgroundError();
    } finally {
      if (mounted && _owner.isCurrent) setState(() => _backgroundBusy = false);
    }
  }

  Future<void> _open() async {
    if (!_timelineOwner.isCurrent) return;
    try {
      await widget.backend.openRoom(widget.roomId);
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        setState(
          () =>
              _error = ParallaxLocalizations.of(context).t('room_load_failed'),
        );
      }
    } finally {
      if (mounted && _owner.isCurrent) setState(() => _opening = false);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      unawaited(_flushDraft());
    } else if (_owner.isCurrent) {
      // Messages that arrived while Parallax was in the background.
      widget.backend.markActiveRoomRead();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _bubbleStore.removeListener(_bubbleColoursChanged);
    _chatThemes.store.removeListener(_chatThemeChanged);
    widget.backend.removeListener(_syncedThemeChanged);
    _draftTimer?.cancel();
    unawaited(_flushClosingDraft());
    _draftOwner?.release();
    _typingStopTimer?.cancel();
    _stopTyping();
    if (_owner.isCurrent && _timelineOwner.isCurrent) {
      widget.backend.closeRoom(widget.roomId);
    }
    _timelineOwner.release();
    _owner.release();
    _draft.removeListener(_draftChanged);
    _draft.dispose();
    _legacyComposerFocus.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    // Legacy button/submission callbacks have no acknowledgement consumer.
    // The send boundary still rejects nonacceptance; consume only at this UI.
    try {
      await _sendContent(_draft.text, null);
    } catch (_) {
      // Owned send failures already show a snackbar in _sendContent.
    }
  }

  /// The message font chosen in the composer (null for the default).
  String? _messageFont() => context
      .getInheritedWidgetOfExactType<FeatureSettingsScope>()
      ?.preferences
      .messageFont;

  Future<void> _sendContent(String text, MediaSelection? media) async {
    final body = text.trim();
    if (!mounted ||
        !_owner.isCurrent ||
        !(_draftOwner?.isCurrent ?? true) ||
        _sending ||
        widget.backend.isRoomSending(widget.roomId) ||
        (body.isEmpty && media == null)) {
      // A completed Future<void> means acceptance to RichMessageComposer.
      // Busy, stale and empty submissions must never acknowledge its buffer.
      throw StateError(
        'Message not accepted: the room is busy or unavailable.',
      );
    }
    if (_editing != null && media != null) {
      throw StateError('Attachments cannot replace a text edit.');
    }
    final owner = _owner;
    owner.retain();
    final draftOwner = _draftOwner;
    draftOwner?.retain();
    final sharedRevision = draftOwner?.revision;
    final features = _features;
    final roomId = widget.roomId;
    final backend = widget.backend;
    final revision = _draftRevision;
    final composerContext = _composerContext;
    final reply = _replyingTo;
    final edit = _editing;
    // The composer's font button writes this preference; read it now, with
    // the draft, so the message goes out in the font shown while typing.
    final font = media == null ? _messageFont() : null;
    _draftTimer?.cancel();
    setState(() => _sending = true);
    try {
      // Join an in-flight read before queueing: a late hydration must never
      // restore an already accepted outgoing message as a fresh draft.
      if (features != null && _draftLoading != null) await _draftLoading;
      if (!owner.isCurrent) throw StateError('This session has ended.');
      if (backend.isRoomSending(roomId) || !(draftOwner?.isCurrent ?? true)) {
        throw StateError(
          'Message not accepted: the room is busy or unavailable.',
        );
      }
      if (features != null) {
        if (media == null) {
          await features.queueMessage(
            roomId,
            body,
            replyToId: reply?.id,
            editEventId: edit?.id,
            font: font,
          );
        } else {
          await features.queueMedia(
            roomId,
            media,
            caption: body.isEmpty ? null : body,
            replyToId: reply?.id,
          );
        }
      } else {
        await backend.sendText(
          roomId,
          body,
          replyToId: reply?.id,
          editEventId: edit?.id,
          font: font,
        );
      }
      if (owner.isCurrent &&
          revision == _draftRevision &&
          composerContext == _composerContext &&
          (draftOwner == null ||
              (draftOwner.isCurrent &&
                  draftOwner.revision == sharedRevision))) {
        // Queue acceptance, not delivery, owns this text now. Clear storage
        // even when the route closed while enqueue was suspended.
        if (edit == null) {
          _draftDirty = true;
          await _flushDraft(accepted: true);
        }
        // Rich input acknowledges and restores buffers only after its own
        // revision-aware clear. The legacy input has no composer ack phase.
        if (features == null &&
            mounted &&
            owner.isCurrent &&
            composerContext == _composerContext &&
            _draftRevision == revision) {
          setState(() {
            _setDraft(edit == null ? '' : _normalDraft);
            _replyingTo = null;
            _editing = null;
          });
          _stopTyping();
        }
      }
    } catch (_) {
      if (mounted &&
          owner.isCurrent &&
          composerContext == _composerContext &&
          revision == _draftRevision) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('room_send_failed'),
            ),
          ),
        );
        _scheduleDraft();
      }
      // Reject acknowledgement so the rich composer retains staged media.
      rethrow;
    } finally {
      if (mounted && _owner.isCurrent) setState(() => _sending = false);
      owner.release();
      draftOwner?.release();
    }
  }

  /// This room's projection, looked up once per room list (the list keeps
  /// its identity until a room changes; the screen rebuilds far more often).
  ChatRoom? get _currentRoom {
    final rooms = widget.backend.rooms;
    final cached = _roomLookup;
    if (cached != null &&
        identical(cached.rooms, rooms) &&
        cached.id == widget.roomId) {
      return cached.room;
    }
    final room = [
      for (final r in rooms)
        if (r.id == widget.roomId) r,
    ].firstOrNull;
    _roomLookup = (rooms: rooms, id: widget.roomId, room: room);
    return room;
  }

  ({List<ChatRoom> rooms, String id, ChatRoom? room})? _roomLookup;

  RoomHookContext _roomContext(ChatRoom? room) => RoomHookContext(
    backend: widget.backend,
    roomId: widget.roomId,
    palette: widget.palette,
    room: room,
  );

  EntryHookContext _entryContext(ChatEntry entry) => EntryHookContext(
    backend: widget.backend,
    roomId: widget.roomId,
    palette: widget.palette,
    entry: entry,
    room: _currentRoom,
    entries: widget.backend.activeRoomId == widget.roomId
        ? widget.backend.messages
        : const [],
  );

  /// Double tap: react with the chosen quick reaction (Settings → Chats →
  /// Double-tap reaction; ❤️ by default).
  Future<void> _heart(ChatEntry entry) async {
    await _react(entry, quickReactionOf(context));
  }

  Future<void> _react(ChatEntry entry, String emoji) async {
    if (!mounted || !_owner.isCurrent) return;
    if (!reactionsAllowed(_roomContext(_currentRoom))) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ParallaxLocalizations.of(context).t('room_react_not_allowed'),
          ),
        ),
      );
      return;
    }
    Haptics.selection();
    try {
      await widget.backend.react(widget.roomId, entry.id, emoji: emoji);
      unawaited(EmojiRecents.instance.record(emoji, reaction: true));
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('room_react_failed'),
            ),
          ),
        );
      }
    }
  }

  void _onDraftChanged(String text) {
    if (!mounted || !_owner.isCurrent || _settingDraft) return;
    _typingStopTimer?.cancel();
    if (text.trim().isEmpty) {
      _stopTyping();
      return;
    }
    final now = DateTime.now();
    if (!_typing ||
        _lastTypingSent == null ||
        now.difference(_lastTypingSent!) > const Duration(seconds: 3)) {
      _typing = true;
      _lastTypingSent = now;
      unawaited(
        widget.backend.setTyping(widget.roomId, true).catchError((Object _) {}),
      );
    }
    _typingStopTimer = Timer(const Duration(seconds: 4), _stopTyping);
  }

  void _stopTyping() {
    _typingStopTimer?.cancel();
    if (!_typing) return;
    _typing = false;
    if (!_owner.isCurrent) return;
    _lastTypingSent = null;
    unawaited(
      widget.backend.setTyping(widget.roomId, false).catchError((Object _) {}),
    );
  }

  void _replyToEntry(ChatEntry entry) {
    if (!mounted || !_owner.isCurrent || entry.redacted) return;
    Haptics.selection();
    setState(() {
      _advanceComposerContext();
      if (_editing != null) _setDraft(_normalDraft);
      _replyingTo = entry;
      _editing = null;
      if (_features != null) _composerFocusRequest++;
    });
    if (_features == null) _scheduleLegacyComposerFocus();
  }

  void _scheduleLegacyComposerFocus() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _owner.isCurrent) _legacyComposerFocus.requestFocus();
    });
  }

  /// Full emoji picker → reaction. Shared by the action sheet's "more
  /// reactions" and the desktop hover bar's react button.
  Future<void> _pickReaction(ChatEntry entry) async {
    final emoji = await pickEmoji(
      context,
      palette: widget.palette,
      forReaction: true,
    );
    if (emoji != null && mounted && _owner.isCurrent) {
      await _react(entry, emoji);
    }
  }

  Future<void> _openThread(ChatEntry entry) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => ThreadScreen(
        backend: widget.backend,
        roomId: widget.roomId,
        root: entry,
      ),
    ),
  );

  void _editEntry(ChatEntry entry) {
    unawaited(_flushDraft());
    setState(() {
      _advanceComposerContext();
      _editing = entry;
      _replyingTo = null;
      // Element X formatting survives editing (HTML → composer markdown).
      _setDraft(composerTextForEdit(entry));
    });
  }

  /// Desktop hover quick actions, in Discord's order: react, reply, thread,
  /// edit (own text), pin (when permitted), more. Every button reuses the
  /// action sheet's own path, so the two menus can never drift apart.
  /// Resolved on hover, not per timeline build.
  List<MessageActionItem> _hoverActions(ChatEntry entry) {
    if (!mounted ||
        !_owner.isCurrent ||
        entry.redacted ||
        entry.kind == EntryKind.state) {
      return const [];
    }
    final remote = hasServerEventId(entry);
    final pin = messageActionsFor(context, _entryContext(entry))
        .where(
          (item) => item.id == 'reactions.pin' || item.id == 'reactions.unpin',
        )
        .firstOrNull;
    final canEdit =
        entry.mine &&
        const {
          EntryKind.text,
          EntryKind.emote,
          EntryKind.notice,
        }.contains(entry.kind);
    final l10n = ParallaxLocalizations.of(context);
    return [
      if (reactionsAllowed(_roomContext(_currentRoom)))
        MessageActionItem(
          id: 'hover.react',
          icon: Icons.add_reaction_outlined,
          label: l10n.t('room_action_add_reaction'),
          onSelected: (_) => _pickReaction(entry),
        ),
      MessageActionItem(
        id: 'hover.reply',
        icon: Icons.reply_rounded,
        label: l10n.t('common_reply'),
        onSelected: (_) async => _replyToEntry(entry),
      ),
      if (_features != null && remote)
        MessageActionItem(
          id: 'hover.thread',
          icon: Icons.forum_outlined,
          label: l10n.t('room_action_open_thread'),
          onSelected: (_) => _openThread(entry),
        ),
      if (canEdit)
        MessageActionItem(
          id: 'hover.edit',
          icon: Icons.edit_outlined,
          label: l10n.t('room_action_edit_message'),
          onSelected: (_) async => _editEntry(entry),
        ),
      ?pin,
      MessageActionItem(
        id: 'hover.more',
        icon: Icons.more_horiz_rounded,
        label: l10n.t('room_action_more_actions'),
        onSelected: (_) => _showActions(entry),
      ),
    ];
  }

  Future<void> _showActions(ChatEntry entry) async {
    if (!mounted || !_owner.isCurrent || entry.redacted) return;
    Haptics.longPress();
    final unsent = !entry.id.startsWith(r'$');
    final hookActions = messageActionsFor(context, _entryContext(entry));
    final forwardAction = hookActions
        .where((item) => item.id == 'reactions.forward')
        .firstOrNull;
    final copyTextAction = hookActions
        .where((item) => item.id == 'rich-timeline-copy-text')
        .firstOrNull;
    final remainingHookActions = [
      for (final item in hookActions)
        if (item.id != 'reactions.forward' &&
            item.id != 'rich-timeline-copy-text')
          item,
    ];
    final canEdit =
        entry.mine &&
        const {
          EntryKind.text,
          EntryKind.emote,
          EntryKind.notice,
        }.contains(entry.kind);
    final verifySender =
        !entry.mine &&
        widget.backend.rooms.any(
          (room) => room.id == widget.roomId && room.encrypted,
        );
    final hasMoreActions =
        verifySender ||
        _features != null ||
        entry.isImage ||
        entry.isAttachment ||
        entry.mine ||
        remainingHookActions.isNotEmpty;
    var expanded = false;
    // A long press or right-click lifts the message above the sheet.
    final choice = await showMessageActionSheet<String>(
      isScrollControlled: true,
      context: context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) {
          ListTile hookTile(MessageActionItem item) => ListTile(
            leading: Icon(
              item.icon,
              color: item.destructive ? Colors.redAccent : null,
            ),
            title: Text(
              item.label,
              style: item.destructive
                  ? const TextStyle(color: Colors.redAccent)
                  : null,
            ),
            onTap: () => Navigator.pop(sheetContext, 'hook:${item.id}'),
          );

          final sheetL10n = ParallaxLocalizations.of(sheetContext);
          return SafeArea(
            child: AnimatedSize(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: ListView(
                shrinkWrap: true,
                children: [
                  if (reactionsAllowed(_roomContext(_currentRoom)))
                    _QuickReactions(
                      palette: widget.palette,
                      onPick: (emoji) => Navigator.pop(sheetContext, emoji),
                      onMore: emojiPickerAvailable
                          ? () => Navigator.pop(sheetContext, _moreReactions)
                          : null,
                    ),
                  ListTile(
                    leading: const Icon(Icons.reply_rounded),
                    title: Text(sheetL10n.t('common_reply')),
                    onTap: () => Navigator.pop(sheetContext, 'reply'),
                  ),
                  if (forwardAction != null) hookTile(forwardAction),
                  if (canEdit)
                    ListTile(
                      leading: const Icon(Icons.edit_outlined),
                      title: Text(sheetL10n.t('room_action_edit_message')),
                      onTap: () => Navigator.pop(sheetContext, 'edit'),
                    ),
                  if (copyTextAction != null) hookTile(copyTextAction),
                  if (!expanded && hasMoreActions)
                    ListTile(
                      key: const ValueKey('message-actions-more'),
                      leading: const Icon(Icons.expand_more_rounded),
                      title: Text(sheetL10n.t('room_action_more')),
                      onTap: () => setSheetState(() => expanded = true),
                    )
                  else if (expanded) ...[
                    if (verifySender)
                      ListTile(
                        leading: const Icon(Icons.verified_user_outlined),
                        title: Text(sheetL10n.t('room_action_verify_sender')),
                        onTap: () => Navigator.pop(sheetContext, 'verify'),
                      ),
                    if (_features != null) ...[
                      ListTile(
                        leading: const Icon(Icons.forum_outlined),
                        title: Text(sheetL10n.t('room_action_open_thread')),
                        onTap: () => Navigator.pop(sheetContext, 'thread'),
                      ),
                      ListTile(
                        leading: const Icon(Icons.done_all_rounded),
                        title: Text(sheetL10n.t('room_action_read_receipts')),
                        onTap: () => Navigator.pop(sheetContext, 'receipts'),
                      ),
                    ],
                    if (entry.isImage || entry.isAttachment)
                      ListTile(
                        leading: const Icon(Icons.open_in_full_rounded),
                        title: Text(sheetL10n.t('room_action_open_media')),
                        onTap: () => Navigator.pop(sheetContext, 'media'),
                      ),
                    if (entry.isAttachment)
                      ListTile(
                        leading: const Icon(Icons.download_rounded),
                        title: Text(sheetL10n.t('room_action_save_attachment')),
                        onTap: () => Navigator.pop(sheetContext, 'save'),
                      ),
                    if (entry.mine)
                      ListTile(
                        leading: const Icon(Icons.delete_outline),
                        title: Text(
                          unsent
                              ? sheetL10n.t('room_action_discard_unsent')
                              : sheetL10n.t('room_action_delete_message'),
                        ),
                        onTap: () => Navigator.pop(sheetContext, 'delete'),
                      ),
                    for (final item in remainingHookActions) hookTile(item),
                    ListTile(
                      key: const ValueKey('message-actions-less'),
                      leading: const Icon(Icons.expand_less_rounded),
                      title: Text(sheetL10n.t('room_action_less')),
                      onTap: () => setSheetState(() => expanded = false),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
    if (!mounted || !_owner.isCurrent || choice == null) return;
    if (choice.startsWith('hook:')) {
      final id = choice.substring(5);
      final item = hookActions.where((action) => action.id == id).firstOrNull;
      if (item == null) return;
      try {
        await item.onSelected(context);
      } catch (_) {
        if (mounted && _owner.isCurrent) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                ParallaxLocalizations.of(context).t('room_action_hook_failed', {
                  'action': item.label.toLowerCase(),
                }),
              ),
            ),
          );
        }
      }
      return;
    }
    if (choice == _moreReactions) {
      await _pickReaction(entry);
      return;
    }
    if (choice == 'thread') {
      await _openThread(entry);
    } else if (choice == 'receipts') {
      await showMessageReceipts(
        context,
        backend: widget.backend,
        roomId: widget.roomId,
        eventId: entry.id,
        palette: widget.palette,
      );
    } else if (choice == 'media') {
      await openMediaViewer(
        context,
        backend: widget.backend,
        roomId: widget.roomId,
        eventId: entry.id,
      );
    } else if (choice == 'save') {
      await saveAttachment(context, widget.backend, widget.roomId, entry.id);
    } else if (choice == 'verify') {
      try {
        await widget.backend.startVerification(entry.sender);
      } catch (_) {
        if (mounted && _owner.isCurrent) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                ParallaxLocalizations.of(
                  context,
                ).t('room_start_verification_failed'),
              ),
            ),
          );
        }
      }
    } else if (choice == 'reply') {
      _replyToEntry(entry);
    } else if (choice == 'edit') {
      _editEntry(entry);
    } else if (choice == 'delete') {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) {
          final dialogL10n = ParallaxLocalizations.of(dialogContext);
          return AlertDialog(
            title: Text(
              unsent
                  ? dialogL10n.t('room_discard_unsent_title')
                  : dialogL10n.t('room_delete_message_title'),
            ),
            content: Text(
              unsent
                  ? dialogL10n.t('room_discard_unsent_body')
                  : dialogL10n.t('room_delete_message_body'),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(dialogL10n.t('common_cancel')),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: Text(
                  unsent
                      ? dialogL10n.t('room_discard_action')
                      : dialogL10n.t('common_delete'),
                ),
              ),
            ],
          );
        },
      );
      if (confirmed != true || !mounted || !_owner.isCurrent) return;
      try {
        await widget.backend.redactMessage(widget.roomId, entry.id);
      } catch (_) {
        if (mounted && _owner.isCurrent) {
          final l10n = ParallaxLocalizations.of(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                unsent
                    ? l10n.t('room_discard_unsent_failed')
                    : l10n.t('room_delete_message_failed'),
              ),
            ),
          );
        }
      }
    } else {
      await _react(entry, choice);
    }
  }

  Future<void> _loadOlder() async {
    if (_loadingOlder ||
        widget.backend.loadingHistory ||
        !widget.backend.canLoadOlder) {
      return;
    }
    _loadingOlder = true;
    try {
      await widget.backend.loadOlder(widget.roomId);
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('room_load_older_failed'),
            ),
          ),
        );
      }
    } finally {
      _loadingOlder = false;
    }
  }

  Future<void> _pendingAction(PendingSend pending, String action) async {
    final features = _features;
    if (!mounted ||
        !_owner.isCurrent ||
        features == null ||
        !_pendingActions.add(pending.id)) {
      return;
    }
    setState(() {});
    try {
      // The backend owns the stable transaction ID and retry payload. Never
      // rebuild an outgoing message from its display-only PendingSend summary.
      if (action == 'retry') {
        await features.retryPending(pending.id);
      } else if (action == 'discard') {
        await features.discardPending(pending.id);
      } else {
        features.cancelPending(pending.id);
      }
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('room_pending_update_failed'),
            ),
          ),
        );
      }
    } finally {
      if (mounted && _owner.isCurrent) {
        setState(() => _pendingActions.remove(pending.id));
      }
    }
  }

  /// The full error behind "Not sent", for reporting.
  void _showSendError(PendingSend pending) {
    final error = (pending.error ?? '').trim();
    unawaited(
      showDialog<void>(
        context: context,
        builder: (dialogContext) {
          final l10n = ParallaxLocalizations.of(dialogContext);
          return AlertDialog(
            title: Text(l10n.t('room_why_not_sent_title')),
            content: SelectableText(
              error.isEmpty
                  ? l10n.t('room_no_error_recorded')
                  : error.length > 600
                  ? '${error.substring(0, 600)}…'
                  : error,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  unawaited(Clipboard.setData(ClipboardData(text: error)));
                  Navigator.pop(dialogContext);
                },
                child: Text(l10n.t('common_copy')),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(l10n.t('common_close')),
              ),
            ],
          );
        },
      ),
    );
  }

  /// Undo send: withdraws a held send and puts its text back in the composer.
  Future<void> _undoPending(PendingSend pending) async {
    final undo = undoSendFeaturesOf(widget.backend);
    if (!mounted ||
        !_owner.isCurrent ||
        undo == null ||
        !_pendingActions.add(pending.id)) {
      return;
    }
    setState(() {});
    void say(String text) => ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(text)));
    try {
      final restored = await undo.undoSend(pending.id);
      if (!mounted || !_owner.isCurrent) return;
      if (restored == null) {
        say(ParallaxLocalizations.of(context).t('room_undo_too_late'));
      } else {
        _restoreUndone(restored, say);
      }
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        say(ParallaxLocalizations.of(context).t('room_undo_failed'));
      }
    } finally {
      if (mounted && _owner.isCurrent) {
        setState(() => _pendingActions.remove(pending.id));
      }
    }
  }

  void _restoreUndone(UndoneSend restored, void Function(String) say) {
    final text = restored.text.trim();
    if (restored.attachmentName != null) {
      final l10n = ParallaxLocalizations.of(context);
      say(
        text.isEmpty
            ? l10n.t('room_undo_attachment_removed')
            : l10n.t('room_undo_attachment_removed_caption'),
      );
    }
    if (text.isEmpty) return;
    setState(() {
      if (_editing != null) {
        // Leave the edit buffer alone; restore into the ordinary draft.
        _normalDraft = _normalDraft.trim().isEmpty
            ? text
            : '$text\n$_normalDraft';
        _normalRevision++;
        _draftOwner?.revise();
        _draftDirty = true;
        _scheduleDraft();
        return;
      }
      // Like typing: the draft listener records and persists the text.
      final current = _draft.text;
      final merged = current.trim().isEmpty ? text : '$text\n$current';
      _draft.value = TextEditingValue(
        text: merged,
        selection: TextSelection.collapsed(offset: merged.length),
      );
      final replyId = restored.replyToId;
      if (replyId != null && _replyingTo == null) {
        final target = widget.backend.messages
            .where((entry) => entry.id == replyId && !entry.redacted)
            .firstOrNull;
        if (target != null) {
          _advanceComposerContext();
          _replyingTo = target;
        }
      }
    });
  }

  /// Read-only footer for a broadcast channel the user may not post in.
  Widget _channelReadOnlyBar(AppPalette p) => Container(
    key: const ValueKey('channel-read-only'),
    decoration: BoxDecoration(
      color: p.surface,
      border: Border(top: BorderSide(color: p.stroke)),
    ),
    padding: EdgeInsets.fromLTRB(
      18,
      14,
      18,
      14 + MediaQuery.paddingOf(context).bottom * 0.5,
    ),
    child: Row(
      children: [
        Icon(Icons.campaign_outlined, color: p.secondary, size: 20),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            ParallaxLocalizations.of(context).t('room_channel_read_only'),
            style: TextStyle(color: p.muted, fontSize: 13),
          ),
        ),
      ],
    ),
  );

  Widget _pendingPanel(AppPalette palette) {
    final pending = _features!.pendingSends
        .where((item) => item.roomId == widget.roomId)
        .toList();
    if (pending.isEmpty) return const SizedBox.shrink();
    final undo = undoSendFeaturesOf(widget.backend);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 160),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: pending.length,
        itemBuilder: (context, index) {
          final item = pending[index];
          final busy = _pendingActions.contains(item.id);
          final active =
              item.state == DeliveryState.queued ||
              item.state == DeliveryState.sending;
          // Undo send: still inside its grace period.
          final heldUntil = item.state == DeliveryState.queued
              ? undo?.undoDeadline(item.id)
              : null;
          final statusStyle = TextStyle(color: palette.muted, fontSize: 12);
          return Padding(
            key: ValueKey('pending-${item.id}'),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.fileName ?? item.body,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: palette.foreground),
                ),
                if (item.progress != null)
                  LinearProgressIndicator(value: item.progress!.clamp(0, 1)),
                Row(
                  children: [
                    Expanded(
                      child: heldUntil != null
                          // Undo send: "Sending in 4 s · Undo".
                          ? Row(
                              children: [
                                Flexible(
                                  child: HeldSendCountdown(
                                    deadline: heldUntil,
                                    builder: (context, seconds) => Text(
                                      ParallaxLocalizations.of(context).t(
                                        'room_sending_in_seconds',
                                        {'seconds': seconds},
                                      ),
                                      style: statusStyle,
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: busy || _sending
                                      ? null
                                      : () => _undoPending(item),
                                  child: Text(
                                    ParallaxLocalizations.of(
                                      context,
                                    ).t('room_undo_action'),
                                  ),
                                ),
                              ],
                            )
                          : item.state == DeliveryState.failed
                          // Says why; tap for the full error.
                          ? GestureDetector(
                              key: ValueKey('pending-reason-${item.id}'),
                              onTap: () => _showSendError(item),
                              child: Text(
                                ParallaxLocalizations.of(context).t(
                                  'room_not_sent_reason',
                                  {'reason': pendingFailureReason(item.error)},
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: statusStyle.copyWith(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                            )
                          : Text(switch (item.state) {
                              DeliveryState.queued => ParallaxLocalizations.of(
                                context,
                              ).t('room_delivery_queued'),
                              DeliveryState.sending => ParallaxLocalizations.of(
                                context,
                              ).t('room_delivery_sending'),
                              DeliveryState.failed => ParallaxLocalizations.of(
                                context,
                              ).t('room_delivery_failed'),
                              DeliveryState.sent => ParallaxLocalizations.of(
                                context,
                              ).t('room_delivery_sent'),
                            }, style: statusStyle),
                    ),
                    if (item.state == DeliveryState.failed)
                      TextButton(
                        onPressed: busy
                            ? null
                            : () => _pendingAction(item, 'retry'),
                        child: Text(
                          ParallaxLocalizations.of(context).t('common_retry'),
                        ),
                      ),
                    if (heldUntil == null)
                      TextButton(
                        onPressed: busy
                            ? null
                            : () => _pendingAction(
                                item,
                                active ? 'cancel' : 'discard',
                              ),
                        child: Text(
                          active
                              ? ParallaxLocalizations.of(
                                  context,
                                ).t('common_cancel')
                              : ParallaxLocalizations.of(
                                  context,
                                ).t('room_discard_action'),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static int _backgroundDecodeSize(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final longest = size.width > size.height ? size.width : size.height;
    return (longest * MediaQuery.devicePixelRatioOf(context)).ceil();
  }

  /// The background as drawn. Every background change writes the same file
  /// path, and the image cache keys decoded pictures by path and size, so
  /// the key carries [_backgroundVersion]: otherwise a new or re-chosen
  /// picture shows the cached old one. The previous picture is dropped from
  /// the cache once replaced.
  ImageProvider _backgroundImage(File file, BuildContext context) {
    final size = _backgroundDecodeSize(context);
    final image = ResizeImage(
      VersionedFileImage(file, _backgroundVersion),
      width: size,
      height: size,
      policy: ResizeImagePolicy.fit,
    );
    final previous = _shownBackgroundImage;
    _shownBackgroundImage = image;
    if (previous != null && previous != image) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        unawaited(previous.evict());
      });
    }
    return image;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final l10n = ParallaxLocalizations.of(context);
    final preferences = FeatureSettingsScope.maybeOf(context)?.preferences;
    final compact = preferences?.compact ?? false;
    final composerContext = _composerContext;
    return AnimatedBuilder(
      animation: widget.backend,
      builder: (context, _) {
        final room = _currentRoom;
        final entries = widget.backend.activeRoomId == widget.roomId
            ? widget.backend.messages
            : const <ChatEntry>[];
        final roomCtx = _roomContext(room);
        // Broadcast channels: members who may not post get a read-only bar
        // instead of the composer (the server still makes the final call).
        final channelReadOnly =
            (room?.isBroadcastChannel ?? false) &&
            !(roomsAdminFeaturesOf(
                  widget.backend,
                )?.canSendMessages(widget.roomId) ??
                true);
        // Your own colours/background for the room win over the chat theme
        // someone set for everyone (unless chat themes are turned off).
        final showChatTheme = preferences?.showChatThemes ?? true;
        final sharedTheme = showChatTheme ? _chatTheme : null;
        final bubbleColours = _bubbleColours.isEmpty
            ? sharedTheme?.colours ?? BubbleColours.none
            : _bubbleColours;
        final background =
            _background ?? (showChatTheme ? _chatThemeBackground : null);
        // Per-room bubble colours (header menu → Bubble colours).
        return BubbleColoursScope(
          colours: bubbleColours,
          child: Scaffold(
            body: GlowBackdrop(
              palette: p,
              imageLayer: background == null
                  ? null
                  : Stack(
                      fit: StackFit.expand,
                      children: [
                        Image(
                          // Decoded no larger than the screen's longer side
                          // (still enough to cover it): the stored picture
                          // is the gallery original, and a 12 MP photo is
                          // ~48 MB decoded, pushing avatars and thumbnails
                          // out of the image cache.
                          image: _backgroundImage(background, context),
                          key: ValueKey(_backgroundVersion),
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) =>
                              ColoredBox(color: p.background),
                        ),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                p.background.withValues(alpha: 0.94),
                                p.background.withValues(alpha: 0.73),
                                p.background.withValues(alpha: 0.58),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
              child: SafeArea(
                // Full-screen room route on a narrow desktop window: clear
                // the shell's caption strip (Windows caption buttons, macOS
                // traffic lights). Embedded detail panes already get this
                // clearance from the inbox.
                minimum:
                    (!widget.embedded &&
                        !kIsWeb &&
                        (defaultTargetPlatform == TargetPlatform.windows ||
                            defaultTargetPlatform == TargetPlatform.macOS))
                    ? const EdgeInsets.only(top: kDesktopTitleBarHeight)
                    : EdgeInsets.zero,
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: p.surface.withValues(
                          alpha: background == null ? 0.9 : 0.4,
                        ),
                        border: Border(bottom: BorderSide(color: p.stroke)),
                      ),
                      padding: EdgeInsets.fromLTRB(
                        8,
                        8,
                        // Embedded on Windows: keep the room actions to the
                        // left of the shell's top-right caption buttons.
                        (widget.embedded &&
                                !kIsWeb &&
                                defaultTargetPlatform == TargetPlatform.windows)
                            ? 16 + 3 * kDesktopCaptionButtonWidth
                            : 16,
                        8,
                      ),
                      child: Row(
                        children: [
                          if (!widget.embedded)
                            IconButton(
                              tooltip: l10n.t('room_back_to_rooms'),
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.arrow_back_rounded),
                            ),
                          if (room == null)
                            InitialAvatar(
                              name: widget.roomId,
                              palette: p,
                              size: 42,
                            )
                          else
                            RoomAvatar(
                              room: room,
                              backend: widget.backend,
                              palette: p,
                              size: 42,
                            ),
                          const SizedBox(width: 11),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  room?.name ?? widget.roomId,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 17,
                                    color: p.foreground,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      room?.encrypted == true
                                          ? Icons.lock_outline
                                          : Icons.lock_open_outlined,
                                      size: 13,
                                      color: p.secondary,
                                    ),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        room?.encrypted == true
                                            ? l10n.t('inbox_encrypted_room')
                                            : l10n.t(
                                                'room_encryption_not_enabled',
                                              ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: p.muted,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          ...roomHeaderActionsFor(context, roomCtx),
                          IconButton(
                            tooltip: l10n.t('room_details_tooltip'),
                            icon: Icon(
                              Icons.info_outline_rounded,
                              color: p.secondary,
                            ),
                            onPressed: _opening || _error != null
                                ? null
                                : () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => RoomDetailsScreen(
                                          backend: widget.backend,
                                          palette: widget.palette,
                                          roomId: widget.roomId,
                                        ),
                                      ),
                                    );
                                  },
                          ),
                          PopupMenuButton<String>(
                            tooltip: l10n.t('room_background_tooltip'),
                            enabled: !_backgroundBusy,
                            icon: Icon(
                              Icons.wallpaper_outlined,
                              color: p.secondary,
                            ),
                            onSelected: (value) {
                              if (value == 'bubbles') {
                                unawaited(
                                  _openBubbleColours(
                                    room?.name ?? l10n.t('room_this_room'),
                                  ),
                                );
                              } else if (value == 'choose') {
                                _chooseBackground();
                              } else if (value == 'device-only') {
                                unawaited(_toggleBackgroundDeviceOnly());
                              } else if (value == 'chat-theme') {
                                unawaited(_openChatThemeSheet());
                              } else {
                                _clearBackground();
                              }
                            },
                            itemBuilder: (_) => [
                              PopupMenuItem(
                                value: 'bubbles',
                                child: Text(l10n.t('room_menu_bubble_colours')),
                              ),
                              PopupMenuItem(
                                value: 'choose',
                                child: Text(
                                  l10n.t('room_menu_choose_background'),
                                ),
                              ),
                              if (_background != null)
                                PopupMenuItem(
                                  value: 'clear',
                                  child: Text(
                                    l10n.t('room_menu_remove_background'),
                                  ),
                                ),
                              if (_chatThemes.canShare)
                                PopupMenuItem(
                                  key: const ValueKey('room-chat-theme'),
                                  value: 'chat-theme',
                                  enabled: !_chatThemeBusy,
                                  child: Text(l10n.t('room_menu_chat_theme')),
                                ),
                              if (_themeSync.available)
                                PopupMenuItem(
                                  key: const ValueKey(
                                    'room-background-device-only',
                                  ),
                                  value: 'device-only',
                                  child: Row(
                                    children: [
                                      // Taps go to the menu item.
                                      IgnorePointer(
                                        child: Checkbox(
                                          value: _backgroundDeviceOnly,
                                          onChanged: (_) {},
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          visualDensity: VisualDensity.compact,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Flexible(
                                        child: Text(
                                          l10n.t(
                                            'room_menu_background_device_only',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    ...roomBannersFor(context, roomCtx),
                    Expanded(
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          _opening
                              ? Center(
                                  child: CircularProgressIndicator(
                                    color: p.accent,
                                  ),
                                )
                              : _error != null
                              ? Center(
                                  child: Text(
                                    _error!,
                                    style: TextStyle(color: p.foreground),
                                  ),
                                )
                              : entries.isEmpty
                              ? GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onVerticalDragStart:
                                      widget.backend.canLoadOlder
                                      ? (_) {
                                          _emptyPullDistance = 0;
                                          _emptyPullTriggered = false;
                                          _emptyPullArmed =
                                              widget.backend.canLoadOlder &&
                                              !widget.backend.loadingHistory &&
                                              !_loadingOlder;
                                        }
                                      : null,
                                  onVerticalDragUpdate:
                                      widget.backend.canLoadOlder
                                      ? (details) {
                                          final dy = details.delta.dy;
                                          if (dy < 0 ||
                                              !_emptyPullArmed ||
                                              !widget.backend.canLoadOlder ||
                                              widget.backend.loadingHistory) {
                                            if (dy < 0) {
                                              _emptyPullDistance = 0;
                                            }
                                            return;
                                          }
                                          if (_emptyPullTriggered) return;
                                          _emptyPullDistance += dy;
                                          if (_emptyPullDistance >=
                                              pullToLoadOlderThreshold) {
                                            _emptyPullTriggered = true;
                                            _emptyPullDistance = 0;
                                            unawaited(_loadOlder());
                                          }
                                        }
                                      : null,
                                  onVerticalDragEnd: widget.backend.canLoadOlder
                                      ? (_) {
                                          _emptyPullDistance = 0;
                                          _emptyPullTriggered = false;
                                          _emptyPullArmed = false;
                                        }
                                      : null,
                                  onVerticalDragCancel:
                                      widget.backend.canLoadOlder
                                      ? () {
                                          _emptyPullDistance = 0;
                                          _emptyPullTriggered = false;
                                          _emptyPullArmed = false;
                                        }
                                      : null,
                                  child: Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        BrandMark(palette: p, size: 53),
                                        const SizedBox(height: 18),
                                        Text(
                                          l10n.t('room_empty_title'),
                                          style: TextStyle(
                                            color: p.foreground,
                                            fontSize: 21,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          l10n.t('room_empty_sub'),
                                          style: TextStyle(color: p.muted),
                                        ),
                                        if (widget.backend.canLoadOlder) ...[
                                          const SizedBox(height: 14),
                                          TextButton(
                                            onPressed:
                                                widget.backend.loadingHistory
                                                ? null
                                                : _loadOlder,
                                            child: Text(
                                              widget.backend.loadingHistory
                                                  ? l10n.t('common_loading')
                                                  : l10n.t(
                                                      'room_load_earlier_messages',
                                                    ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                )
                              : TimelineView(
                                  backend: widget.backend,
                                  roomId: widget.roomId,
                                  palette: p,
                                  entries: entries,
                                  compact: compact,
                                  room: room,
                                  onHeart: _heart,
                                  onAction: _showActions,
                                  onReaction: _react,
                                  onReply: _replyToEntry,
                                  hoverActionsBuilder: _hoverActions,
                                  onLoadOlder: _loadOlder,
                                ),
                          // Chat effects and other full-screen overlays.
                          ...roomOverlaysFor(context, roomCtx),
                        ],
                      ),
                    ),
                    if (_features != null) _pendingPanel(p),
                    if (_draftReadFailed)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(l10n.t('room_draft_unavailable')),
                            ),
                            TextButton(
                              onPressed: _loadDraft,
                              child: Text(l10n.t('room_retry_draft')),
                            ),
                          ],
                        ),
                      ),
                    if (widget.backend.typingUsers.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(18, 5, 18, 5),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            l10n.t('room_typing_users', {
                              'users': widget.backend.typingUsers
                                  .take(2)
                                  .join(', '),
                            }),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: p.secondary, fontSize: 12),
                          ),
                        ),
                      ),
                    if (channelReadOnly)
                      _channelReadOnlyBar(p)
                    else if (_features != null) ...[
                      RichMessageComposer(
                        extraAttachments: [
                          ComposerAttachmentAction(
                            id: 'media.photo-gallery',
                            icon: Icons.photo_library_outlined,
                            label: l10n.t('room_photo_gallery'),
                            onSelected: (context) => pickAndSendImages(
                              context,
                              widget.backend,
                              widget.roomId,
                            ),
                          ),
                          ...composerAttachmentsFor(context, roomCtx),
                        ],
                        extraTrailingActions: composerTrailingFor(
                          context,
                          roomCtx,
                        ),
                        mentionSource: richTimelineMentionSource(roomCtx),
                        hookContext: roomCtx,
                        replyToId: _replyingTo?.id,
                        editing: _editing != null,
                        contextLabel: _editing != null
                            ? l10n.t('room_editing_preview', {
                                'body': _editing!.body,
                              })
                            : _replyingTo != null
                            ? l10n.t('room_replying_preview', {
                                'sender': _replyingTo!.senderLabel,
                                'body': _replyingTo!.body,
                              })
                            : null,
                        controller: _draft,
                        sendContext: _sendContext,
                        onAcknowledged: (textCleared) =>
                            _acknowledgeComposer(composerContext, textCleared),
                        sending:
                            _sending ||
                            widget.backend.isRoomSending(widget.roomId) ||
                            !_owner.isCurrent,
                        onChanged: _onDraftChanged,
                        onSend: _sendContent,
                        onCancel: _replyingTo != null || _editing != null
                            ? _cancelComposerContext
                            : null,
                        focusRequest: _composerFocusRequest,
                      ),
                    ] else
                      Container(
                        decoration: BoxDecoration(
                          color: p.surface,
                          border: Border(top: BorderSide(color: p.stroke)),
                        ),
                        padding: EdgeInsets.fromLTRB(
                          14,
                          12,
                          14,
                          12 + MediaQuery.paddingOf(context).bottom * 0.25,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            IconButton(
                              tooltip: l10n.t('room_attach_file'),
                              onPressed:
                                  widget.backend.isRoomSending(widget.roomId)
                                  ? null
                                  : () => pickAndSendAttachment(
                                      context,
                                      widget.backend,
                                      widget.roomId,
                                    ),
                              icon: Icon(
                                Icons.attach_file_rounded,
                                color: p.secondary,
                              ),
                            ),
                            IconButton(
                              tooltip: l10n.t('room_attach_photos'),
                              onPressed:
                                  widget.backend.isRoomSending(widget.roomId)
                                  ? null
                                  : () => pickAndSendImages(
                                      context,
                                      widget.backend,
                                      widget.roomId,
                                    ),
                              icon: Icon(
                                Icons.add_photo_alternate_outlined,
                                color: p.secondary,
                              ),
                            ),
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (_replyingTo != null || _editing != null)
                                    Container(
                                      padding: const EdgeInsets.fromLTRB(
                                        12,
                                        6,
                                        4,
                                        6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: p.surface,
                                        borderRadius:
                                            const BorderRadius.vertical(
                                              top: Radius.circular(18),
                                            ),
                                        border: Border(
                                          top: BorderSide(color: p.stroke),
                                          left: BorderSide(color: p.stroke),
                                          right: BorderSide(color: p.stroke),
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            _editing == null
                                                ? Icons.reply_rounded
                                                : Icons.edit_outlined,
                                            size: 18,
                                            color: p.secondary,
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              _editing == null
                                                  ? l10n.t(
                                                      'room_replying_preview',
                                                      {
                                                        'sender': _replyingTo!
                                                            .senderLabel,
                                                        'body':
                                                            _replyingTo!.body,
                                                      },
                                                    )
                                                  : l10n.t(
                                                      'room_editing_preview',
                                                      {'body': _editing!.body},
                                                    ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                color: p.foreground,
                                                fontSize: 13,
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            tooltip: l10n.t(
                                              'room_cancel_reply_or_edit',
                                            ),
                                            visualDensity:
                                                VisualDensity.compact,
                                            constraints:
                                                const BoxConstraints.tightFor(
                                                  width: 32,
                                                  height: 32,
                                                ),
                                            padding: EdgeInsets.zero,
                                            onPressed: _cancelComposerContext,
                                            icon: const Icon(
                                              Icons.close_rounded,
                                              size: 18,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  TextField(
                                    controller: _draft,
                                    focusNode: _legacyComposerFocus,
                                    onChanged: _onDraftChanged,
                                    minLines: 1,
                                    maxLines: 5,
                                    textCapitalization:
                                        TextCapitalization.sentences,
                                    keyboardType: TextInputType.multiline,
                                    onSubmitted: (_) => _send(),
                                    decoration: InputDecoration(
                                      hintText: l10n.t('room_write_message'),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 13,
                                          ),
                                      border:
                                          _replyingTo != null ||
                                              _editing != null
                                          ? OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.vertical(
                                                    bottom: Radius.circular(18),
                                                  ),
                                              borderSide: BorderSide(
                                                color: p.stroke,
                                              ),
                                            )
                                          : null,
                                      enabledBorder:
                                          _replyingTo != null ||
                                              _editing != null
                                          ? OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.vertical(
                                                    bottom: Radius.circular(18),
                                                  ),
                                              borderSide: BorderSide(
                                                color: p.stroke,
                                              ),
                                            )
                                          : null,
                                      focusedBorder:
                                          _replyingTo != null ||
                                              _editing != null
                                          ? OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.vertical(
                                                    bottom: Radius.circular(18),
                                                  ),
                                              borderSide: BorderSide(
                                                color: p.accent,
                                                width: 1.4,
                                              ),
                                            )
                                          : null,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 9),
                            IconButton.filled(
                              tooltip: l10n.t('room_send_message'),
                              style: IconButton.styleFrom(
                                backgroundColor: p.accent,
                                foregroundColor: p.accentOn,
                                minimumSize: const Size(48, 48),
                              ),
                              onPressed: widget.backend.sending ? null : _send,
                              icon: widget.backend.sending
                                  ? SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: p.accentOn,
                                      ),
                                    )
                                  : const Icon(Icons.arrow_upward_rounded),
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
    );
  }
}

const _moreReactions = '__more_reactions__';

/// Six quick reactions, ordered by the user's setting (most used by default,
/// or recent, or a manual list). The full picker remains available through
/// the + button.
class _QuickReactions extends StatefulWidget {
  const _QuickReactions({
    required this.palette,
    required this.onPick,
    this.onMore,
  });
  final AppPalette palette;
  final ValueChanged<String> onPick;
  final VoidCallback? onMore;

  @override
  State<_QuickReactions> createState() => _QuickReactionsState();
}

class _QuickReactionsState extends State<_QuickReactions> {
  List<String> _emojis = defaultQuickEmojis.take(6).toList();

  @override
  void initState() {
    super.initState();
    unawaited(_loadEmojis());
  }

  Future<void> _loadEmojis() async {
    final emojis = await resolveQuickReactions();
    if (!mounted) return;
    setState(() => _emojis = emojis.take(6).toList());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (final emoji in _emojis)
            IconButton(
              tooltip: l10n.t('room_react_emoji_tooltip', {'emoji': emoji}),
              onPressed: () => widget.onPick(emoji),
              icon: Text(emoji, style: const TextStyle(fontSize: 24)),
            ),
          if (widget.onMore != null)
            IconButton(
              tooltip: l10n.t('room_more_reactions_tooltip'),
              onPressed: widget.onMore,
              icon: Icon(
                Icons.add_reaction_outlined,
                color: widget.palette.secondary,
              ),
            ),
        ],
      ),
    );
  }
}
