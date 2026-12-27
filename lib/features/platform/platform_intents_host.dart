// Signed-in host for Android intents and notification actions. Mounted by
// wrapWithPlatformIntents above the signed-in Navigator: it handles one
// intent (share, link or chat shortcut) at a time on that navigator and wires
// "Mark as read" for push.
import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../hooks/hook_types.dart';
import '../../l10n/app_localizations.dart';
import '../../push_notifications.dart';
import 'matrix_link_opener.dart';
import 'platform_features.dart';
import 'platform_intents.dart';
import 'share_screen.dart';
import '../../rich_message_composer.dart';

class PlatformIntentsHost extends StatefulWidget {
  const PlatformIntentsHost({
    super.key,
    required this.app,
    required this.child,
    this.source,
    this.readSharedFile,
  });
  final AppHookContext app;
  final Widget child;

  /// Defaults to MainActivity's channel.
  final PlatformIntentSource? source;
  final SharedFileReader? readSharedFile;

  /// How long a chat shortcut waits for the room list after a cold start.
  static const roomListWait = Duration(seconds: 10);

  @override
  State<PlatformIntentsHost> createState() => _PlatformIntentsHostState();
}

class _PlatformIntentsHostState extends State<PlatformIntentsHost> {
  late final PlatformIntentSource _source =
      widget.source ?? MethodChannelPlatformIntents.instance;
  late final BackendSessionOwner _owner = BackendSessionOwner(
    widget.app.backend,
  );
  StreamSubscription<PlatformIntent>? _subscription;
  final _queue = Queue<PlatformIntent>();

  /// The share whose route is open; its route future never completes if the
  /// signed-in navigator is torn down, so dispose discards it too.
  ShareIntent? _activeShare;

  /// Completes a chat shortcut's wait for the room list.
  Completer<bool>? _roomWait;
  bool _draining = false;
  bool _disposed = false;
  PushNotifications? _notifications;
  Future<void> Function(PushNavigationRequest)? _markReadHandler;

  @override
  void initState() {
    super.initState();
    _subscription = _source.intents.listen(_enqueue);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final notifications = FeatureSettingsScope.maybeOf(context)?.notifications;
    if (!identical(notifications, _notifications)) {
      _detachPush();
      _notifications = notifications;
      if (notifications != null) {
        final handler = _markRead;
        _markReadHandler = handler;
        notifications.markReadHandler = handler;
      }
    }
  }

  void _detachPush() {
    final notifications = _notifications;
    if (notifications != null &&
        identical(notifications.markReadHandler, _markReadHandler)) {
      notifications.markReadHandler = null;
    }
    _notifications = null;
    _markReadHandler = null;
  }

  @override
  void dispose() {
    _disposed = true;
    _detachPush();
    unawaited(_subscription?.cancel());
    final roomWait = _roomWait;
    if (roomWait != null && !roomWait.isCompleted) roomWait.complete(false);
    final abandoned = [
      ...?_activeShare?.files,
      for (final intent in _queue)
        if (intent is ShareIntent)
          ...intent.files
        else if (intent is DropIntent)
          ...intent.files,
    ];
    _activeShare = null;
    _queue.clear();
    unawaited(_source.discard(abandoned));
    _owner.release();
    super.dispose();
  }

  bool get _current => mounted && !_disposed && _owner.isCurrent;

  void _enqueue(PlatformIntent intent) {
    if (!_current) {
      if (intent is ShareIntent) unawaited(_source.discard(intent.files));
      if (intent is DropIntent) unawaited(_source.discard(intent.files));
      return;
    }
    _queue.add(intent);
    unawaited(_drain());
  }

  Future<void> _drain() async {
    if (_draining) return;
    _draining = true;
    try {
      while (_queue.isNotEmpty && _current) {
        final intent = _queue.removeFirst();
        try {
          await _handle(intent);
        } catch (_) {
          if (intent is ShareIntent) await _source.discard(intent.files);
        }
      }
    } finally {
      _draining = false;
    }
  }

  Future<NavigatorState?> _navigator() async {
    for (var attempt = 0; attempt < 30; attempt++) {
      if (!_current) return null;
      final navigator = widget.app.navigatorKey.currentState;
      if (navigator != null && navigator.mounted) return navigator;
      SchedulerBinding.instance.scheduleFrame();
      await SchedulerBinding.instance.endOfFrame;
    }
    return null;
  }

  void _snackKey(NavigatorState navigator, String key) {
    final context = navigator.overlay?.context ?? navigator.context;
    final message = ParallaxLocalizations.of(context).t(key);
    ScaffoldMessenger.maybeOf(
      context,
    )?.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _handle(PlatformIntent intent) async {
    final navigator = await _navigator();
    if (navigator == null || !_current) {
      if (intent is ShareIntent) await _source.discard(intent.files);
      return;
    }
    final app = widget.app;
    switch (intent) {
      case LinkIntent(:final uri):
        final linkContext = navigator.overlay?.context ?? navigator.context;
        if (!linkContext.mounted) return;
        final opened = await openMatrixLink(
          linkContext,
          app.backend,
          app.palette,
          uri,
        );
        if (!opened && _current) {
          _snackKey(navigator, 'platform_cant_open_link');
        }
      case DropIntent(:final files):
        if (files.isEmpty) {
          _snackKey(navigator, 'platform_files_unreadable');
          return;
        }
        final paths = files.map((file) => file.path).toList();
        if (await stageDroppedFiles(paths)) return;
        // No composer (login/inbox): hand the files to the share picker.
        await _share(navigator, ShareIntent(files: files));
      case ShareIntent():
        await _share(navigator, intent);
      case OpenRoomIntent(:final roomId):
        await _openRoom(navigator, roomId);
    }
  }

  /// Whether [roomId] is a joined room. Right after a cold start the room
  /// list may still be loading, so this waits for it (bounded).
  Future<bool> _joined(String roomId) async {
    final backend = widget.app.backend;
    bool joined() =>
        backend.rooms.any((room) => room.id == roomId && !room.invited);
    if (joined()) return true;
    if (backend.roomSyncState != RoomSyncState.loading) return false;
    final done = Completer<bool>();
    _roomWait = done;
    void check() {
      if (done.isCompleted) return;
      if (!_current) {
        done.complete(false);
      } else if (joined()) {
        done.complete(true);
      } else if (backend.roomSyncState != RoomSyncState.loading) {
        done.complete(false);
      }
    }

    backend.addListener(check);
    final deadline = Timer(PlatformIntentsHost.roomListWait, () {
      if (!done.isCompleted) done.complete(false);
    });
    try {
      return await done.future;
    } finally {
      deadline.cancel();
      backend.removeListener(check);
      if (identical(_roomWait, done)) _roomWait = null;
    }
  }

  /// A chat shortcut is a fresh entry into that chat, like a notification:
  /// Back then returns to the inbox, not to whatever was open before.
  Future<void> _openRoom(NavigatorState navigator, String roomId) async {
    final app = widget.app;
    final found = await _joined(roomId);
    if (!_current || !navigator.mounted) return;
    if (!found) {
      _snackKey(navigator, 'platform_chat_unavailable');
      return;
    }
    navigator.popUntil((route) => route.isFirst);
    openRoomRoute(
      navigator.overlay?.context ?? navigator.context,
      app.backend,
      app.palette,
      roomId,
    );
  }

  Future<void> _share(NavigatorState navigator, ShareIntent share) async {
    final app = widget.app;
    _activeShare = share;
    try {
      if (share.isEmpty) {
        _snackKey(
          navigator,
          share.tooLarge > 0
              ? 'platform_share_too_large'
              : 'platform_share_unreadable',
        );
        return;
      }
      final read = widget.readSharedFile;
      final roomId = await navigator.push<String>(
        MaterialPageRoute<String>(
          builder: (_) => read == null
              ? ShareTargetScreen(
                  backend: app.backend,
                  palette: app.palette,
                  share: share,
                  targetRoomId: share.targetRoomId,
                )
              : ShareTargetScreen(
                  backend: app.backend,
                  palette: app.palette,
                  share: share,
                  read: read,
                  targetRoomId: share.targetRoomId,
                ),
        ),
      );
      if (roomId == null || !_current || !navigator.mounted) return;
      openRoomRoute(
        navigator.overlay?.context ?? navigator.context,
        app.backend,
        app.palette,
        roomId,
      );
    } finally {
      if (identical(_activeShare, share)) _activeShare = null;
      // Queued media holds its own (encrypted) copy; the cache copy goes now.
      await _source.discard(share.files);
    }
  }

  Future<void> _markRead(PushNavigationRequest request) async {
    final backend = widget.app.backend;
    final eventId = request.eventId;
    if (!_current ||
        !request.isCurrent ||
        eventId == null ||
        backend.userId != request.userId) {
      return;
    }
    final features = platformFeaturesOf(backend);
    if (features == null) return;
    final publicReceipt =
        FeatureSettingsScope.maybeOf(context)?.preferences.sendReadReceipts ??
        true;
    final navigator = widget.app.navigatorKey.currentState;
    try {
      await features.markRead(
        request.roomId,
        eventId,
        publicReceipt: publicReceipt,
      );
      if (!_current || !request.isCurrent || navigator == null) return;
      _snackKey(navigator, 'platform_marked_as_read');
    } catch (_) {
      if (!_current || !request.isCurrent || navigator == null) return;
      _snackKey(navigator, 'platform_mark_read_error');
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
