// Mention suggestions in a lazy-loaded room: sync only delivers members who
// spoke recently, so a bridged group offered just some of its people. The
// real SDK room is used with a mock HTTP transport; this proves the request
// and the in-memory result, not live homeserver behaviour.
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:matrix/matrix.dart' as matrix;
import 'package:parallax/features/rich_timeline/rich_timeline_features.dart';
import 'package:parallax/room_events.dart';

const me = '@me:example.org';
const roomId = '!group:example.org';

class _Database extends Fake implements matrix.DatabaseApi {
  @override
  Future<List<matrix.User>> getUsers(matrix.Room room) async => const [];

  @override
  Future<void> storeEventUpdate(
    String roomId,
    matrix.StrippedStateEvent event,
    matrix.EventUpdateType type,
    matrix.Client client,
  ) async {}
}

class _Client extends matrix.Client {
  _Client(http.Client transport)
    : super('mention-members', database: _Database(), httpClient: transport) {
    homeserver = Uri.parse('https://matrix.example.org');
    accessToken = 'token';
  }
  @override
  String get userID => me;
  @override
  Future<void> dispose({bool closeDatabase = true}) async {}
}

class _Access implements MatrixSdkAccess {
  _Access(this.client);
  final matrix.Client client;
  @override
  matrix.Client? get sdkClient => client;
  @override
  bool isSessionCurrent(matrix.Client client) => identical(client, this.client);
}

Map<String, Object?> _member(String userId, String name) => {
  'type': 'm.room.member',
  'state_key': userId,
  'sender': userId,
  'event_id': '\$member-${userId.hashCode}',
  'origin_server_ts': 1,
  'room_id': roomId,
  'content': {'membership': 'join', 'displayname': name},
};

void main() {
  late int memberRequests;
  late bool fail;
  late _Client client;
  late matrix.Room room;
  late MatrixRichTimeline features;

  setUp(() {
    memberRequests = 0;
    fail = false;
    client = _Client(
      MockClient((request) async {
        if (request.url.path.endsWith('/rooms/$roomId/members') ||
            request.url.path.endsWith(
              '/rooms/${Uri.encodeComponent(roomId)}/members',
            )) {
          memberRequests++;
          if (fail) {
            return http.Response(
              jsonEncode({'errcode': 'M_UNKNOWN', 'error': 'down'}),
              500,
            );
          }
          return http.Response(
            jsonEncode({
              'chunk': [
                _member(me, 'Me'),
                _member('@meta_1:example.org', 'Alex Example'),
                _member('@meta_2:example.org', 'Blair Example'),
                _member('@meta_3:example.org', 'Casey Example'),
                _member('@meta_4:example.org', 'Devon Example'),
              ],
            }),
            200,
          );
        }
        return http.Response(
          jsonEncode({'errcode': 'M_NOT_FOUND', 'error': 'nope'}),
          404,
        );
      }),
    );
    room = matrix.Room(
      id: roomId,
      client: client,
      membership: matrix.Membership.join,
      summary: matrix.RoomSummary.fromJson({
        'm.joined_member_count': 5,
        'm.invited_member_count': 0,
      }),
    );
    // Lazy loading: only one other member has spoken recently. The room is
    // unencrypted, like a bridged group.
    room.setState(
      matrix.Event.fromJson(
        _member('@meta_1:example.org', 'Alex Example'),
        room,
      ),
    );
    client.rooms.add(room);
    features = MatrixRichTimeline(_Access(client));
  });

  List<String> names(String query) => [
    for (final member in features.searchMembers(roomId, query, limit: 50))
      member.label,
  ];

  test('an unencrypted group offers everyone once its members load', () async {
    expect(names(''), ['Alex Example']);
    await features.membersLoaded(roomId);
    expect(memberRequests, 1);
    expect(names(''), [
      'Alex Example',
      'Blair Example',
      'Casey Example',
      'Devon Example',
    ]);
    expect(names('dev'), ['Devon Example']);
  });

  test('opening the room (receipts) starts the load before any @', () async {
    features.latestReceipts(roomId, eventIds: const {});
    await features.membersLoaded(roomId);
    expect(memberRequests, 1);
    expect(names('cas'), ['Casey Example']);
  });

  test('the member list is fetched once, however often it is asked', () async {
    names('');
    names('a');
    features.latestReceipts(roomId, eventIds: const {});
    await features.membersLoaded(roomId);
    names('b');
    await features.membersLoaded(roomId);
    expect(memberRequests, 1);
  });

  test('a failed fetch is retried the next time members are needed', () async {
    fail = true;
    names('');
    await features.membersLoaded(roomId);
    expect(names(''), ['Alex Example']);
    fail = false;
    names('');
    await features.membersLoaded(roomId);
    expect(memberRequests, 2);
    expect(names('bl'), ['Blair Example']);
  });
}
