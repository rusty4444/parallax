// Element Call only starts once it is given this account's own m.room.member.
// The SDK lazy-loads members and keeps them as User objects, not events. The
// real SDK room is used with a mock HTTP transport.
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:matrix/matrix.dart' as matrix;
import 'package:parallax/features/call/matrix_call_features.dart';
import 'package:parallax/room_events.dart';

const me = '@me:example.org';
const alex = '@alex:example.org';
const roomId = '!group:example.org';

const endpoint = {
  'type': 'livekit',
  'livekit_service_url': 'https://new.example.org/jwt',
};
const wellKnown = {
  'type': 'livekit',
  'livekit_service_url': 'https://old.example.org/jwt',
};
const insecure = {
  'type': 'livekit',
  'livekit_service_url': 'http://old.example.org/jwt',
};

class _Database extends Fake implements matrix.DatabaseApi {
  @override
  Future<matrix.User?> getUser(String userId, matrix.Room room) async => null;

  @override
  Future<({Map<String, Object?> content, DateTime savedAt})?>
  getCustomCacheObject(String cacheKey) async => null;

  @override
  Future<void> cacheCustomObject(
    String cacheKey,
    Map<String, Object?> content, {
    DateTime? savedAt,
  }) async {}

  @override
  Future<void> transaction(Future<void> Function() action) => action();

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
    : super('call-members', database: _Database(), httpClient: transport) {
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

class _Events extends Fake implements RoomEventFeatures {}

void main() {
  late _Client client;
  late matrix.Room room;
  late MatrixCallWidgetMatrix widget;
  late Set<String> missing;
  List<Object?>? transports;

  setUp(() {
    missing = {};
    transports = null;
    client = _Client(
      MockClient((request) async {
        final path = Uri.decodeComponent(request.url.path);
        if (path.endsWith('/rtc/transports') && transports != null) {
          return http.Response(jsonEncode({'rtc_transports': transports}), 200);
        }
        if (path.endsWith('/.well-known/matrix/client')) {
          return http.Response(
            jsonEncode({
              'm.homeserver': {'base_url': 'https://matrix.example.org'},
              'org.matrix.msc4143.rtc_foci': [wellKnown, insecure],
            }),
            200,
          );
        }
        for (final user in [me, alex]) {
          if (path.contains('/state/m.room.member/$user') &&
              !missing.contains(user)) {
            return http.Response(
              jsonEncode({
                'membership': 'join',
                'displayname': 'Name of $user',
              }),
              200,
              headers: {'content-type': 'application/json'},
            );
          }
        }
        return http.Response(
          jsonEncode({'errcode': 'M_NOT_FOUND', 'error': 'missing'}),
          404,
        );
      }),
    );
    room = matrix.Room(
      id: roomId,
      client: client,
      membership: matrix.Membership.join,
    );
    client.rooms.add(room);
    widget = MatrixCallWidgetMatrix(
      access: _Access(client),
      events: _Events(),
      client: client,
      roomId: roomId,
    );
  });

  matrix.Event callMember(String user) => matrix.Event(
    type: 'org.matrix.msc3401.call.member',
    content: const {'application': 'm.call'},
    senderId: user,
    stateKey: '_${user}_DEVICE',
    eventId: '\$call-$user',
    originServerTs: DateTime.fromMillisecondsSinceEpoch(5),
    room: room,
  );

  test('a member held as a User is given to the widget', () async {
    room.setState(
      matrix.User(me, membership: 'join', displayName: 'Me', room: room),
    );
    final member = (await widget.readState('m.room.member')).single;
    expect(member['state_key'], me);
    expect(member['room_id'], roomId);
    expect(member['event_id'], startsWith(r'$'));
    expect((member['content'] as Map)['membership'], 'join');
  });

  test('loads its own membership and the members of the call', () async {
    room.setState(callMember(alex));
    final members = await widget.readState('m.room.member');
    expect(members.map((m) => m['state_key']), unorderedEquals([me, alex]));
  });

  test("a missing name does not hide this account's membership", () async {
    missing.add(alex);
    room.setState(callMember(alex));
    final members = await widget.readState('m.room.member');
    expect(members.map((m) => m['state_key']), contains(me));
  });

  test('someone joining the call later is followed by their name', () async {
    final updates = <Map<String, Object?>>[];
    final subscription = widget.stateUpdates.listen(updates.add);
    addTearDown(subscription.cancel);
    room.setState(callMember(alex));
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(updates.map((u) => (u['type'], u['state_key'])), [
      ('org.matrix.msc3401.call.member', '_${alex}_DEVICE'),
      ('m.room.member', alex),
    ]);
  });

  test('call servers come from the homeserver endpoint', () async {
    transports = [endpoint, insecure, 'junk'];
    expect(await widget.rtcTransports(), [endpoint]);
  });

  test('call servers fall back to .well-known', () async {
    expect(await widget.rtcTransports(), [wellKnown]);
  });
}
