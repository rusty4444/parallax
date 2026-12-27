import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;

import '../app_theme.dart';
import '../chat_backend.dart';
import '../features/threads/timeline_navigation.dart';
import '../features/rich_timeline/mention_suggestions.dart';
import '../features/rich_timeline/message_actions.dart';
import '../features/rich_timeline/rich_timeline_features.dart';
import '../features/rich_timeline/timeline_rows.dart';
import '../features/rich_timeline/timeline_widgets.dart';
import '../gallery_bubble.dart';
import '../hooks/hook_types.dart';
import '../l10n/app_localizations.dart';
import '../message_receipts_sheet.dart';
import 'message_bubble.dart';
import 'swipe_reply.dart';

/// Distance from the newest message before the jump-to-bottom button shows.
const jumpToBottomThreshold = 320.0;

/// Downward drag distance while the history control is visible before loading
/// earlier messages.
const pullToLoadOlderThreshold = 24.0;

/// The scrolling room timeline (newest at the bottom), with day separators,
/// Element X-style sender grouping, collapsible room changes, read receipts
/// and a jump-to-bottom button.
class TimelineView extends StatefulWidget {
  const TimelineView({
    super.key,
    required this.backend,
    required this.roomId,
    required this.palette,
    required this.entries,
    required this.compact,
    required this.onHeart,
    required this.onAction,
    required this.onReaction,
    required this.onLoadOlder,
    this.room,
    this.onReply,
    this.hoverActionsBuilder,
  });

  final ChatBackend backend;
  final String roomId;
  final AppPalette palette;

  /// Loaded entries, oldest first.
  final List<ChatEntry> entries;
  final bool compact;
  final ValueChanged<ChatEntry> onHeart;
  final ValueChanged<ChatEntry> onAction;
  final void Function(ChatEntry entry, String emoji) onReaction;
  final VoidCallback onLoadOlder;
  final ChatRoom? room;
  final ValueChanged<ChatEntry>? onReply;

  /// Desktop hover quick actions for one entry (react, reply, thread, edit,
  /// pin, more). Resolved on hover by the timeline owner; null disables the
  /// floating bar.
  final List<MessageActionItem> Function(ChatEntry entry)? hoverActionsBuilder;

  @override
  State<TimelineView> createState() => _TimelineViewState();
}

/// Key of one list slot, distinct from the keys of the widgets inside it
/// (a bubble keyed by its event ID is not its slot).
class _ItemKey extends ValueKey<String> {
  const _ItemKey(super.value);
}

/// A flattened list item: a row, or one member of an expanded group.
class _Item {
  const _Item.row(this.row) : child = null;
  const _Item.child(this.row, ChatEntry this.child);
  final TimelineRow row;
  final ChatEntry? child;

  String get key => child == null ? row.key : 'child-${child!.id}';
}

class _TimelineViewState extends State<TimelineView> {
  final _scroll = ScrollController();
  final _listKey = GlobalKey();
  final _loadOlderKey = GlobalKey();
  final _jumpKey = GlobalKey();

  /// The jump (focused event + generation) already scrolled to.
  String? _scrolledJump;
  int _scrolledJumpGen = -1;
  bool _jumpScheduled = false;
  final _groupIds = <String, String>{};
  final _expanded = <String>{};
  bool _away = false;
  double _pullDistance = 0;
  bool _pullTriggered = false;
  bool _pullArmed = false;

  /// Newest entry when the user scrolled away from the bottom.
  String? _awayNewestId;

  /// Receipts, rows and the ID lookup for the last messages/room seen.
  ({
    Object key,
    Map<String, List<ReceiptReader>> receipts,
    List<TimelineRow> rows,
    Map<String, ChatEntry> byId,
  })?
  _derived;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(TimelineView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.roomId != widget.roomId ||
        oldWidget.backend != widget.backend) {
      _groupIds.clear();
      _expanded.clear();
      _derived = null;
      _away = false;
      _awayNewestId = null;
      _pullDistance = 0;
      _pullTriggered = false;
      _pullArmed = false;
      _scrolledJump = null;
      _scrolledJumpGen = -1;
    }
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scroll.hasClients) return;
    final away = _scroll.offset > jumpToBottomThreshold;
    if (away == _away) return;
    setState(() {
      _away = away;
      _awayNewestId = away ? widget.entries.lastOrNull?.id : null;
    });
  }

  int get _newSinceAway {
    final anchor = _awayNewestId;
    if (!_away || anchor == null) return 0;
    final index = widget.entries.lastIndexWhere((entry) => entry.id == anchor);
    if (index < 0) return 0;
    return widget.entries
        .skip(index + 1)
        .where((entry) => !entry.mine && entry.kind != EntryKind.state)
        .length;
  }

  void _jumpToBottom() {
    if (!_scroll.hasClients) return;
    _scroll.animateTo(
      0,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  bool get _loadOlderIsVisible {
    final control = _loadOlderKey.currentContext?.findRenderObject();
    final list = _listKey.currentContext?.findRenderObject();
    if (control is! RenderBox ||
        list is! RenderBox ||
        !control.attached ||
        !list.attached ||
        !control.hasSize ||
        !list.hasSize) {
      return false;
    }
    final controlBounds = control.localToGlobal(Offset.zero) & control.size;
    final listBounds = list.localToGlobal(Offset.zero) & list.size;
    return controlBounds.overlaps(listBounds);
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification.depth != 0 || notification.metrics.axis != Axis.vertical) {
      return false;
    }
    if (notification is ScrollStartNotification) {
      _pullDistance = 0;
      _pullTriggered = false;
      _pullArmed =
          notification.dragDetails != null &&
          widget.backend.canLoadOlder &&
          !widget.backend.loadingHistory &&
          _loadOlderIsVisible;
      return false;
    }
    if (notification is ScrollEndNotification) {
      _pullDistance = 0;
      _pullTriggered = false;
      _pullArmed = false;
      return false;
    }
    final dragDetails = switch (notification) {
      ScrollUpdateNotification(:final dragDetails) => dragDetails,
      OverscrollNotification(:final dragDetails) => dragDetails,
      _ => null,
    };
    final dy = dragDetails?.delta.dy;
    if (dy == null) return false;
    if (!_loadOlderIsVisible) {
      _pullArmed = false;
      _pullDistance = 0;
      return false;
    }
    if (dy < 0 ||
        !_pullArmed ||
        !widget.backend.canLoadOlder ||
        widget.backend.loadingHistory) {
      if (dy < 0) _pullDistance = 0;
      return false;
    }
    if (_pullTriggered) return false;
    _pullDistance += dy;
    if (_pullDistance >= pullToLoadOlderThreshold) {
      _pullTriggered = true;
      _pullDistance = 0;
      widget.onLoadOlder();
    }
    return false;
  }

  Future<void> _scrollToJump(String target, int generation) async {
    if (!mounted) return;
    final ctx = _jumpKey.currentContext;
    if (ctx != null) {
      await Scrollable.ensureVisible(
        ctx,
        alignment: 0.2,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
      );
    }
    if (!mounted) return;
    setState(() {
      _scrolledJump = target;
      _scrolledJumpGen = generation;
      _jumpScheduled = false;
    });
  }

  void _openReceipts(String eventId) => showMessageReceipts(
    context,
    backend: widget.backend,
    roomId: widget.roomId,
    eventId: eventId,
    palette: widget.palette,
  );

  List<_Item> _items(List<TimelineRow> rows) {
    final items = <_Item>[];
    for (final row in rows) {
      items.add(_Item.row(row));
      if (row is CollapsedRow && _expanded.contains(row.groupId)) {
        for (final entry in row.entries) {
          items.add(_Item.child(row, entry));
        }
      }
    }
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final backend = widget.backend;
    final palette = widget.palette;
    final entries = widget.entries;
    bindTimelineRoute(
      context,
      backend: backend,
      roomId: widget.roomId,
      palette: palette,
    );
    final features = richTimelineFeaturesOf(backend);
    final isDirect = widget.room?.isDirect ?? false;
    // The room screen rebuilds on every backend notification (up to once a
    // frame while a room is busy). Receipts, rows and lookups only change
    // with the messages or the room (receipts arrive in the room's sync,
    // which projects it again), so they are worked out once per change.
    final key = (entries, widget.room, features, isDirect);
    var derived = _derived;
    if (derived == null || derived.key != key) {
      derived = _derived = (
        key: key,
        receipts:
            features?.latestReceipts(
              widget.roomId,
              eventIds: {for (final entry in entries) entry.id},
            ) ??
            const <String, List<ReceiptReader>>{},
        rows: buildTimelineRows(
          entries,
          isDirect: isDirect,
          groupIds: _groupIds,
        ),
        byId: {for (final entry in entries) entry.id: entry},
      );
    }
    final receipts = derived.receipts;
    final rows = derived.rows;
    final byId = derived.byId;
    // A jump loads the whole live timeline and scrolls up to the target.
    // Expand any collapsed group holding it so it can be scrolled to.
    final navigation = timelineNavigationOf(backend);
    final jumpTarget = navigation?.focusedEventIn(widget.roomId);
    final jumpGen = navigation?.jumpGenerationIn(widget.roomId) ?? 0;
    final jumpPending =
        jumpTarget != null &&
        byId.containsKey(jumpTarget) &&
        (jumpTarget != _scrolledJump || jumpGen != _scrolledJumpGen);
    if (jumpPending) {
      for (final row in rows) {
        if (row is CollapsedRow &&
            row.entries.any((entry) => entry.id == jumpTarget)) {
          _expanded.add(row.groupId);
        }
      }
    }
    final items = _items(rows);
    // The newest item is index 0 (reverse list), so every new message shifts
    // every index. Give each item a key unique in this build and map it to
    // its index, so Flutter moves the existing bubbles instead of discarding
    // and rebuilding all of them (re-parsing their text, reloading their
    // images). A key seen again (a day repeated when server times go
    // backwards) gets an occurrence suffix: duplicates would let two old
    // children claim one slot.
    final itemKeys = List<String>.filled(items.length, '');
    final indexOfKey = <String, int>{};
    for (var i = 0; i < items.length; i++) {
      final base = items[i].key;
      var key = base;
      for (var n = 2; indexOfKey.containsKey(key); n++) {
        key = '$base#$n';
      }
      itemKeys[i] = key;
      indexOfKey[key] = items.length - i - 1;
    }
    var jumpItemIndex = -1;
    if (jumpPending) {
      for (var i = 0; i < items.length; i++) {
        final item = items[i];
        final row = item.row;
        final contains =
            item.child?.id == jumpTarget ||
            (row is EntryRow && row.entry.id == jumpTarget) ||
            (row is GalleryRow &&
                row.entries.any((entry) => entry.id == jumpTarget)) ||
            (row is CollapsedRow &&
                row.entries.any((entry) => entry.id == jumpTarget));
        if (contains) {
          jumpItemIndex = i;
          break;
        }
      }
      if (jumpItemIndex >= 0 && !_jumpScheduled) {
        _jumpScheduled = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          unawaited(_scrollToJump(jumpTarget, jumpGen));
        });
      }
    }
    final lastOwn = entries
        .where(
          (entry) =>
              entry.mine &&
              entry.kind != EntryKind.state &&
              !entry.redacted &&
              hasServerEventId(entry),
        )
        .lastOrNull;

    List<ReceiptReader> readersFor(Iterable<ChatEntry> group) {
      final seen = <String>{};
      return [
        for (final entry in group)
          for (final reader in receipts[entry.id] ?? const <ReceiptReader>[])
            if (seen.add(reader.userId)) reader,
      ];
    }

    Widget receiptRow(Iterable<ChatEntry> group) {
      final readers = readersFor(group);
      if (readers.isEmpty) return const SizedBox.shrink();
      return ReadReceiptsRow(
        readers: readers,
        backend: backend,
        palette: palette,
        onTap: () => _openReceipts(
          group
              .lastWhere(
                (entry) => receipts[entry.id]?.isNotEmpty ?? false,
                orElse: () => group.last,
              )
              .id,
        ),
      );
    }

    Widget bubble(
      ChatEntry entry, {
      required bool group,
      required bool showSender,
    }) => SwipeReply(
      key: ValueKey('swipe-reply-${entry.id}'),
      palette: palette,
      mine: entry.mine,
      onReply: entry.redacted || widget.onReply == null
          ? null
          : () => widget.onReply!(entry),
      child: MessageBubble(
        key: ValueKey(entry.id),
        entry: entry,
        backend: backend,
        roomId: widget.roomId,
        palette: palette,
        group: group,
        showSender: showSender,
        // Pictures beside others' messages in every room, DMs included.
        showAvatars: true,
        room: widget.room,
        entries: entries,
        receipts: receipts[entry.id] ?? const [],
        sent: entry.id == lastOwn?.id && (receipts[entry.id]?.isEmpty ?? true),
        onReceipts: () => _openReceipts(entry.id),
        onHeart: () => widget.onHeart(entry),
        onAction: () => widget.onAction(entry),
        onReaction: (emoji) => widget.onReaction(entry, emoji),
        hoverActionsBuilder: widget.hoverActionsBuilder == null
            ? null
            : () => widget.hoverActionsBuilder!(entry),
        replyPreview: entry.replyToId == null ? null : byId[entry.replyToId],
      ),
    );

    Widget buildItem(_Item item) {
      final row = item.row;
      final child = item.child;
      if (child != null) {
        if (child.kind == EntryKind.state) {
          return Column(
            key: ValueKey(item.key),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              StateEventLine(
                entry: child,
                palette: palette,
                backend: backend,
                roomId: widget.roomId,
              ),
              receiptRow([child]),
            ],
          );
        }
        return bubble(child, group: true, showSender: false);
      }
      return switch (row) {
        DaySeparatorRow(:final day) => DaySeparator(
          key: ValueKey(row.key),
          day: day,
          palette: palette,
        ),
        GalleryRow(:final entries, :final showSender) => Column(
          key: ValueKey(row.key),
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GalleryBubble(
              entries: entries,
              backend: backend,
              roomId: widget.roomId,
              palette: palette,
              onHeart: widget.onHeart,
              onAction: widget.onAction,
              onReaction: widget.onReaction,
              onReply: widget.onReply,
              hoverActionsBuilder: widget.hoverActionsBuilder,
              showSender: showSender,
            ),
            receiptRow(entries),
          ],
        ),
        CollapsedRow() => Column(
          key: ValueKey(row.key),
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CollapsedRowHeader(
              row: row,
              expanded: _expanded.contains(row.groupId),
              palette: palette,
              onToggle: () => setState(() {
                if (!_expanded.remove(row.groupId)) {
                  _expanded.add(row.groupId);
                }
              }),
            ),
            if (!_expanded.contains(row.groupId)) receiptRow(row.entries),
          ],
        ),
        EntryRow(:final entry) when entry.kind == EntryKind.state => Column(
          key: ValueKey(row.key),
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            StateEventLine(
              entry: entry,
              palette: palette,
              backend: backend,
              roomId: widget.roomId,
            ),
            receiptRow([entry]),
          ],
        ),
        EntryRow(:final entry, :final continuesGroup, :final showSender) =>
          bubble(entry, group: continuesGroup, showSender: showSender),
      };
    }

    final list = NotificationListener<ScrollNotification>(
      onNotification: _onScrollNotification,
      child: ListView.builder(
        key: _listKey,
        controller: _scroll,
        reverse: true,
        // While jumping, build the whole loaded timeline so the target can
        // be scrolled to even when it is far from the current position.
        scrollCacheExtent: jumpPending
            ? const ScrollCacheExtent.pixels(1000000)
            : null,
        physics: backend.canLoadOlder
            ? const AlwaysScrollableScrollPhysics()
            : null,
        padding: EdgeInsets.fromLTRB(
          16,
          widget.compact ? 8 : 20,
          16,
          widget.compact ? 8 : 18,
        ),
        itemCount: items.length + (backend.canLoadOlder ? 1 : 0),
        findChildIndexCallback: (key) =>
            key is _ItemKey ? indexOfKey[key.value] : null,
        itemBuilder: (context, index) {
          if (index == items.length) {
            final l10n = ParallaxLocalizations.of(context);
            return Center(
              child: TextButton(
                key: _loadOlderKey,
                onPressed: backend.loadingHistory ? null : widget.onLoadOlder,
                child: Text(
                  l10n.t(
                    backend.loadingHistory
                        ? 'common_loading'
                        : 'timeline_load_earlier_messages',
                  ),
                ),
              ),
            );
          }
          final i = items.length - index - 1;
          final slot = KeyedSubtree(
            key: _ItemKey(itemKeys[i]),
            child: buildItem(items[i]),
          );
          if (i == jumpItemIndex) {
            return KeyedSubtree(key: _jumpKey, child: slot);
          }
          return slot;
        },
      ),
    );
    return Stack(
      children: [
        Positioned.fill(child: list),
        if (_away)
          Positioned(
            right: 14,
            bottom: 14,
            child: JumpToBottomButton(
              palette: palette,
              newMessages: _newSinceAway,
              onPressed: _jumpToBottom,
            ),
          ),
      ],
    );
  }
}
