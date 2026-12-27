import 'dart:async';

import 'package:flutter/material.dart';

import '../../attachment_picker.dart';
import '../../chat_backend.dart';
import '../../feature_settings_scope.dart';
import '../../l10n/app_localizations.dart';
import '../../media_player_owner.dart';
import '../../media_viewer.dart' show MediaViewer, shutdownMediaViewerPage;
import '../file_preview/document_page.dart';
import 'media_actions.dart';
import 'media_content.dart';
import 'phone_landscape.dart';

/// One page of the media viewer. [loader] must be a stable instance: the
/// viewer reloads when it changes.
@immutable
class MediaViewerItem {
  const MediaViewerItem({
    required this.eventId,
    required this.loader,
    this.entry,
  });
  final String eventId;
  final MediaLoader loader;

  /// Timeline/gallery metadata (sender, date, info), when known.
  final ChatEntry? entry;

  MediaInfo? get info => entry == null ? null : MediaInfo.fromEntry(entry!);

  /// Documents show their preview (text, Markdown, CSV, Word, Excel,
  /// PowerPoint, PDF) or a file card instead of a player.
  bool get isDocument {
    final entry = this.entry;
    if (entry == null || entry.kind != EntryKind.file) return false;
    final mime = info?.mimeType ?? '';
    return !(mime.startsWith('image/') ||
        mime.startsWith('video/') ||
        mime.startsWith('audio/'));
  }
}

/// Builds swipeable viewer items. Images and videos in [entries] (oldest
/// first) are paged like Element X; any other kind opens on its own.
List<MediaViewerItem> mediaViewerItems(
  ChatBackend backend,
  String roomId,
  String eventId, {
  List<ChatEntry>? entries,
  MediaLoader Function(String eventId)? loaderFor,
}) {
  MediaLoader loader(String id) =>
      loaderFor?.call(id) ?? mediaLoaderFor(backend, roomId, id);
  var source = entries;
  if (source == null) {
    try {
      source = backend.activeRoomId == roomId ? backend.messages : const [];
    } catch (_) {
      source = const []; // Minimal backends may not expose a timeline.
    }
  }
  final target = source.where((entry) => entry.id == eventId).firstOrNull;
  if (target == null || target.redacted || !isVisualMediaKind(target.kind)) {
    return [
      MediaViewerItem(eventId: eventId, loader: loader(eventId), entry: target),
    ];
  }
  return [
    for (final entry in source)
      if (!entry.redacted && isVisualMediaKind(entry.kind))
        MediaViewerItem(
          eventId: entry.id,
          loader: loader(entry.id),
          entry: entry,
        ),
  ];
}

/// Opens the original-media viewer. With [entries] (or the active room's
/// loaded timeline) the user can swipe between the room's images and videos.
/// Completes after the route has closed and every page has joined its native
/// player disposal and deleted its private temporary file.
Future<void> openMediaViewer(
  BuildContext context, {
  required ChatBackend backend,
  required String roomId,
  required String eventId,
  List<ChatEntry>? entries,
  MediaLoader Function(String eventId)? loaderFor,
}) async {
  final items = mediaViewerItems(
    backend,
    roomId,
    eventId,
    entries: entries,
    loaderFor: loaderFor,
  );
  final initial = items.indexWhere((item) => item.eventId == eventId);
  final key = GlobalKey<_MediaViewerPagerState>();
  final route = MaterialPageRoute<void>(
    fullscreenDialog: true,
    builder: (_) => MediaViewerPager(
      key: key,
      backend: backend,
      roomId: roomId,
      items: items,
      initialIndex: initial < 0 ? 0 : initial,
    ),
  );
  await Navigator.of(context).push<void>(route);
  // PopScope starts shutdown even during the reverse route animation. Retain
  // the join independently of State so late native/file work is still owned.
  final cleanup = key.currentState?._shutdown();
  await route.completed;
  await cleanup;
}

/// Swipeable viewer with Element X actions: share, save, info and delete.
class MediaViewerPager extends StatefulWidget {
  const MediaViewerPager({
    super.key,
    required this.backend,
    required this.roomId,
    required this.items,
    this.initialIndex = 0,
    this.fileFactory = createMediaTempFile,
    this.playerFactory = createNativeMediaPlayer,
    this.imageDecoder = decodeMediaImage,
  });

  final ChatBackend backend;
  final String roomId;
  final List<MediaViewerItem> items;
  final int initialIndex;
  final MediaFileFactory fileFactory;
  final MediaPlayerFactory playerFactory;
  final MediaImageDecoder imageDecoder;

  @override
  State<MediaViewerPager> createState() => _MediaViewerPagerState();
}

class _MediaViewerPagerState extends State<MediaViewerPager> {
  late final PageController _controller;
  late List<MediaViewerItem> _items = List.of(widget.items);
  late final BackendSessionOwner _owner = BackendSessionOwner(widget.backend);
  final _keys = <String, GlobalKey>{};
  final _cleanups = <Future<void>>[];
  late int _index;
  bool _zoomed = false;
  bool _ended = false;
  bool _busy = false;

  /// Whether the bars drawn over a full-screen video are showing.
  bool _chrome = true;

  /// Keeps the pages (and their players) when the layout changes on rotation.
  final _pagesKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, _items.length - 1);
    _controller = PageController(initialPage: _index);
    widget.backend.addListener(_sessionChanged);
  }

  /// Logout or account change ends every page and disables all actions.
  void _sessionChanged() {
    if (_ended || _owner.isCurrent) return;
    _shutdown();
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.backend.removeListener(_sessionChanged);
    _shutdown();
    _controller.dispose();
    _owner.release();
    super.dispose();
  }

  MediaViewerItem get _current => _items[_index];

  void _track(Future<void> cleanup) {
    _cleanups.add(cleanup.catchError((Object _) {}));
  }

  /// Stops every live page; completes when all started cleanups have joined.
  Future<void> _shutdown() {
    _ended = true;
    for (final key in _keys.values) {
      shutdownMediaViewerPage(key);
    }
    return Future.wait(List.of(_cleanups)).then((_) {});
  }

  void _close() {
    _shutdown();
    if (mounted) setState(() {});
    Navigator.of(context).maybePop();
  }

  Future<void> _run(Future<void> Function(MediaViewerItem item) action) async {
    if (_busy || _ended || !_owner.isCurrent) return;
    setState(() => _busy = true);
    try {
      await action(_current);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _delete(MediaViewerItem item) async {
    if (!await confirmDeleteMedia(context) || !mounted || !_owner.isCurrent) {
      return;
    }
    try {
      await deleteMediaEvent(widget.backend, widget.roomId, item.eventId);
    } catch (_) {
      if (mounted && _owner.isCurrent) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ParallaxLocalizations.of(context).t('media_delete_failed'),
            ),
          ),
        );
      }
      return;
    }
    if (!mounted || !_owner.isCurrent) return;
    final remaining = [
      for (final other in _items)
        if (other.eventId != item.eventId) other,
    ];
    final page = _keys.remove(item.eventId);
    if (page != null) shutdownMediaViewerPage(page);
    if (remaining.isEmpty) {
      _close();
      return;
    }
    setState(() {
      _items = remaining;
      _index = _index.clamp(0, remaining.length - 1);
      _zoomed = false;
    });
    if (_controller.hasClients) _controller.jumpToPage(_index);
  }

  Widget _page(MediaViewerItem item) {
    if (item.isDocument) {
      return SafeArea(
        top: false,
        left: false,
        right: false,
        child: DocumentPage(
          key: ValueKey('document-${item.eventId}'),
          backend: widget.backend,
          roomId: widget.roomId,
          eventId: item.eventId,
          loader: item.loader,
          info: item.info!,
          fallback: _DocumentPage(item: item),
        ),
      );
    }
    final key = _keys.putIfAbsent(item.eventId, GlobalKey.new);
    return MediaViewer(
      key: key,
      backend: widget.backend,
      roomId: widget.roomId,
      eventId: item.eventId,
      loader: item.loader,
      fileFactory: widget.fileFactory,
      playerFactory: widget.playerFactory,
      imageDecoder: widget.imageDecoder,
      embedded: true,
      immersive: _immersive,
      chromeVisible: _chrome,
      onToggleChrome: () => setState(() => _chrome = !_chrome),
      onCleanup: _track,
      onZoomChanged: (zoomed) {
        if (mounted && zoomed != _zoomed) setState(() => _zoomed = zoomed);
      },
    );
  }

  bool _immersive = false;

  @override
  Widget build(BuildContext context) {
    final l10n = ParallaxLocalizations.of(context);
    final item = _current;
    final entry = item.entry;
    final info = item.info;
    final enabled = !_busy && !_ended && _owner.isCurrent;
    final isVideo =
        entry?.kind == EntryKind.video ||
        (info?.mimeType ?? '').startsWith('video/');
    // A phone held sideways: the video gets the whole screen and the bars
    // sit on top of it until it is tapped.
    final immersive = !_ended && isVideo && isPhoneLandscape(context);
    _immersive = immersive;
    final showChrome = !immersive || _chrome;
    final leading = IconButton(
      tooltip: l10n.t('media_viewer_close_tooltip'),
      icon: const Icon(Icons.close),
      onPressed: _close,
    );
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          info?.name ?? l10n.t('media'),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (entry != null)
          Text(
            _items.length > 1
                ? l10n.t('media_viewer_sender_position', {
                    'sender': entry.senderLabel,
                    'current': _index + 1,
                    'total': _items.length,
                  })
                : entry.senderLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: immersive
                ? Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.white70)
                : Theme.of(context).textTheme.bodySmall,
          ),
      ],
    );
    final actions = <Widget>[
      IconButton(
        tooltip: l10n.t('common_share'),
        icon: const Icon(Icons.share_outlined),
        onPressed: enabled
            ? () => _run(
                (item) => shareMedia(
                  context,
                  backend: widget.backend,
                  loader: item.loader,
                ),
              )
            : null,
      ),
      IconButton(
        tooltip: l10n.t('common_save'),
        icon: const Icon(Icons.download_rounded),
        onPressed: enabled
            ? () => _run(
                (item) => saveAttachment(
                  context,
                  widget.backend,
                  widget.roomId,
                  item.eventId,
                  loader: item.loader,
                ),
              )
            : null,
      ),
      if (entry != null)
        IconButton(
          tooltip: l10n.t('media_file_info'),
          icon: const Icon(Icons.info_outline_rounded),
          onPressed: enabled ? () => showMediaInfo(context, entry) : null,
        ),
      if (entry?.mine ?? false)
        IconButton(
          tooltip: l10n.t('common_delete'),
          icon: const Icon(Icons.delete_outline_rounded),
          onPressed: enabled ? () => _run(_delete) : null,
        ),
    ];
    final pages = KeyedSubtree(
      key: _pagesKey,
      child: _ended
          ? Center(child: Text(l10n.t('media_viewer_session_ended')))
          : PageView.builder(
              controller: _controller,
              physics: _zoomed
                  ? const NeverScrollableScrollPhysics()
                  : const PageScrollPhysics(),
              itemCount: _items.length,
              onPageChanged: (index) => setState(() {
                _index = index;
                _zoomed = false;
                _chrome = true;
              }),
              itemBuilder: (_, index) => _page(_items[index]),
            ),
    );
    return PopScope<void>(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _shutdown();
      },
      child: ImmersiveSystemUi(
        active: immersive,
        child: immersive
            ? Scaffold(
                backgroundColor: Colors.black,
                body: Stack(
                  fit: StackFit.expand,
                  children: [
                    pages,
                    if (showChrome)
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: Theme(
                          data: ThemeData.dark(),
                          child: AppBar(
                            backgroundColor: Colors.black54,
                            foregroundColor: Colors.white,
                            surfaceTintColor: Colors.transparent,
                            elevation: 0,
                            scrolledUnderElevation: 0,
                            leading: leading,
                            title: title,
                            actions: actions,
                          ),
                        ),
                      ),
                  ],
                ),
              )
            : Scaffold(
                appBar: AppBar(
                  leading: leading,
                  title: title,
                  actions: actions,
                ),
                // Each page keeps its own controls clear of the system
                // navigation bar; a zoomed picture is allowed underneath it.
                body: SafeArea(bottom: false, child: pages),
              ),
      ),
    );
  }
}

/// A document that cannot be previewed: type, size and save/share hints.
class _DocumentPage extends StatelessWidget {
  const _DocumentPage({required this.item});
  final MediaViewerItem item;

  @override
  Widget build(BuildContext context) {
    final info = item.info!;
    final details = [
      fileTypeLabel(info.name, info.mimeType),
      if (info.size != null) formatFileSize(info.size!),
    ].join(' · ');
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(fileTypeIcon(info.name, info.mimeType), size: 72),
            const SizedBox(height: 18),
            Text(
              info.name,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(details),
            const SizedBox(height: 18),
            Text(
              ParallaxLocalizations.of(
                context,
              ).t('media_viewer_cannot_preview'),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
