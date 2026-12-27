import '../../chat_backend.dart';
import '../../l10n/app_localizations.dart';

/// Element X room list filters (`features/home/impl/filters`), plus the
/// Low priority filter Element X exposes for `m.lowpriority` rooms.
enum RoomListFilter {
  unread('home_filter_unread'),
  people('home_filter_people'),
  rooms('rooms'),
  favourites('home_filter_favourites'),
  lowPriority('home_filter_low_priority'),
  invites('home_filter_invites');

  const RoomListFilter(this._labelKey);
  final String _labelKey;

  String get label => ParallaxLocalizations.current.t(_labelKey);

  /// Selecting this filter deselects these (Element X incompatibleFilters).
  Set<RoomListFilter> get incompatible => switch (this) {
    rooms => const {people, invites},
    people => const {rooms, invites},
    unread => const {invites},
    favourites => const {invites, lowPriority},
    lowPriority => const {invites, favourites},
    invites => const {rooms, people, unread, favourites, lowPriority},
  };
}

/// Toggles [filter], removing filters that cannot be combined with it.
Set<RoomListFilter> toggleRoomListFilter(
  Set<RoomListFilter> selected,
  RoomListFilter filter,
) {
  if (selected.contains(filter)) return {...selected}..remove(filter);
  return {...selected.where((f) => !filter.incompatible.contains(f)), filter};
}

/// Inputs that do not live on [ChatRoom] itself.
class RoomListContext {
  const RoomListContext({
    this.favourites = const {},
    this.failedRooms = const {},
    this.spaceRooms,
    this.query = '',
  });

  /// Favourites known from another source (for example MessagingFeatures).
  final Set<String> favourites;

  /// Rooms with a failed send stay reachable from Unread.
  final Set<String> failedRooms;

  /// When a Space is selected, only these room IDs are shown.
  final Set<String>? spaceRooms;
  final String query;
}

bool isRoomFavourite(ChatRoom room, RoomListContext context) =>
    room.favourite || context.favourites.contains(room.id);

bool isRoomUnread(ChatRoom room, RoomListContext context) =>
    room.unread > 0 ||
    room.highlightCount > 0 ||
    room.manuallyUnread ||
    context.failedRooms.contains(room.id);

bool _matches(ChatRoom room, RoomListFilter filter, RoomListContext context) =>
    switch (filter) {
      RoomListFilter.unread => !room.invited && isRoomUnread(room, context),
      RoomListFilter.people => !room.invited && room.isDirect,
      RoomListFilter.rooms => !room.invited && !room.isDirect,
      RoomListFilter.favourites =>
        !room.invited && isRoomFavourite(room, context),
      RoomListFilter.lowPriority => !room.invited && room.lowPriority,
      RoomListFilter.invites => room.invited,
    };

/// Filters and orders the home room list like Element X: Spaces are not
/// chats; all selected filters must match; invites first, then favourites,
/// then the backend's recency order, with low-priority rooms last.
List<ChatRoom> filterRoomList(
  List<ChatRoom> rooms,
  Set<RoomListFilter> filters,
  RoomListContext context,
) {
  final query = context.query.trim().toLowerCase();
  final order = {for (final (index, room) in rooms.indexed) room.id: index};
  final result = [
    for (final room in rooms)
      if (!room.isSpace &&
          (context.spaceRooms?.contains(room.id) ?? true) &&
          filters.every((filter) => _matches(room, filter, context)) &&
          (query.isEmpty || _roomMatchesQuery(room, query)))
        room,
  ];
  int rank(ChatRoom room) => room.invited
      ? 0
      : isRoomFavourite(room, context)
      ? 1
      : room.lowPriority
      ? 3
      : 2;
  result.sort((a, b) {
    final byRank = rank(a).compareTo(rank(b));
    return byRank != 0 ? byRank : order[a.id]!.compareTo(order[b.id]!);
  });
  return result;
}

/// Whether a room matches a lower-cased search [query] by name, address or
/// people. A DM carries the person's name as the room name; a group room also
/// matches its members' display names ([ChatRoom.heroes]) and the last
/// sender, so searching a person finds the groups they are in.
bool _roomMatchesQuery(ChatRoom room, String query) {
  if (room.name.toLowerCase().contains(query) ||
      room.id.toLowerCase().contains(query) ||
      (room.canonicalAlias?.toLowerCase().contains(query) ?? false)) {
    return true;
  }
  for (final hero in room.heroes) {
    if (hero.name.toLowerCase().contains(query)) return true;
  }
  final sender = room.previewSender;
  return sender != null && sender.toLowerCase().contains(query);
}

/// Element X empty-state copy for the current selection, or null when no
/// filter or Space is selected.
({String title, String subtitle})? roomListEmptyState(
  Set<RoomListFilter> filters, {
  bool spaceSelected = false,
}) {
  final l10n = ParallaxLocalizations.current;
  final mixedSubtitle = l10n.t('home_empty_deselect_filters');
  if (spaceSelected && filters.isEmpty) {
    return (
      title: l10n.t('home_empty_space_title'),
      subtitle: l10n.t('home_empty_space_subtitle'),
    );
  }
  if (filters.isEmpty) return null;
  if (filters.length > 1 || spaceSelected) {
    return (
      title: l10n.t('home_empty_selection_title'),
      subtitle: mixedSubtitle,
    );
  }
  return switch (filters.single) {
    RoomListFilter.unread => (
      title: l10n.t('home_empty_unread_title'),
      subtitle: mixedSubtitle,
    ),
    RoomListFilter.people => (
      title: l10n.t('home_empty_people_title'),
      subtitle: mixedSubtitle,
    ),
    RoomListFilter.rooms => (
      title: l10n.t('home_empty_rooms_title'),
      subtitle: mixedSubtitle,
    ),
    RoomListFilter.favourites => (
      title: l10n.t('home_empty_favourites_title'),
      subtitle: l10n.t('home_empty_favourites_subtitle'),
    ),
    RoomListFilter.lowPriority => (
      title: l10n.t('home_empty_low_priority_title'),
      subtitle: mixedSubtitle,
    ),
    RoomListFilter.invites => (
      title: l10n.t('home_empty_invites_title'),
      subtitle: mixedSubtitle,
    ),
  };
}
