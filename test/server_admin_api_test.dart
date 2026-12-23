// Exercises SynapseAdminApi against a MockClient transport: verifies method,
// percent-encoded path, query, JSON body, error mapping, origin/token safety,
// redirect refusal, HTTPS enforcement, timeouts, size cap, and session pinning.
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:matrix/matrix.dart' as matrix;
import 'package:parallax/features/server_admin/server_admin_models.dart';
import 'package:parallax/features/server_admin/synapse_admin_api.dart';
import 'package:parallax/room_events.dart';

const _me = '@admin:example.org';
const _targetUser = '@alice:example.org';
const _roomV10 = '!room:example.org';
const _roomV12 = '!v12+room/id';
const _alias = '#general:example.org';
const _eventId = r'$ev+1/2:example.org';

class _FakeDb extends Fake implements matrix.DatabaseApi {}

class _TestClient extends matrix.Client {
  _TestClient({Uri? server, String token = 'secret-admin-token'})
    : super('server-admin-test', database: _FakeDb()) {
    homeserver = server ?? Uri.parse('https://matrix.example.org');
    accessToken = token;
  }

  @override
  String? get userID => _me;

  @override
  String? get deviceID => 'DEV1';

  bool logged = true;
  int softLogoutChecks = 0;
  Future<void> Function()? onSoftLogoutCheck;

  @override
  bool isLogged() => logged;

  @override
  Future<void> ensureNotSoftLoggedOut([
    Duration timeout = const Duration(seconds: 30),
  ]) async {
    softLogoutChecks++;
    if (onSoftLogoutCheck != null) await onSoftLogoutCheck!();
  }

  @override
  Future<void> dispose({bool closeDatabase = true}) async {}
}

class _TestSdkAccess implements MatrixSdkAccess {
  _TestSdkAccess(this.client);

  _TestClient? client;
  bool sessionCurrent = true;

  @override
  matrix.Client? get sdkClient => client;

  @override
  bool isSessionCurrent(matrix.Client c) =>
      sessionCurrent && identical(c, client);
}

class _RecordedRequest {
  _RecordedRequest(this.request);
  final http.Request request;

  String get method => request.method;
  String get rawPath => request.url.path;
  Map<String, String> get query => request.url.queryParameters;
  Map<String, Object?>? get jsonBody => request.body.isEmpty
      ? null
      : (jsonDecode(request.body) as Map).cast<String, Object?>();
}

http.Response _json(Object body, [int status = 200]) => http.Response(
  jsonEncode(body),
  status,
  headers: {'content-type': 'application/json'},
);

void main() {
  late _TestClient client;
  late _TestSdkAccess sdk;
  late List<_RecordedRequest> log;
  late http.Response Function(http.Request req) handler;
  late SynapseAdminApi api;

  setUp(() {
    client = _TestClient();
    sdk = _TestSdkAccess(client);
    log = [];
    handler = (_) => _json({});
    final mock = MockClient((req) async {
      log.add(_RecordedRequest(req));
      return handler(req);
    });
    api = SynapseAdminApi(
      sdk,
      httpClient: mock,
      defaultTimeout: const Duration(seconds: 5),
      longTimeout: const Duration(seconds: 10),
      maxResponseBytes: 1024 * 64,
    );
  });

  group('Security and transport invariants', () {
    test(
      'sends bearer token, disables redirects, and checks soft logout',
      () async {
        handler = (_) => _json({'server_version': '1.151.0'});
        final version = await api.getServerVersion();
        expect(version.serverVersion, '1.151.0');
        expect(client.softLogoutChecks, 1);
        final req = log.single.request;
        expect(
          req.url.toString(),
          'https://matrix.example.org/_synapse/admin/v1/server_version',
        );
        expect(req.headers['Authorization'], 'Bearer secret-admin-token');
        expect(req.followRedirects, isFalse);
        expect(req.maxRedirects, 0);
      },
    );

    test('rejects non-loopback http homeserver', () async {
      client.homeserver = Uri.parse('http://matrix.example.org');
      await expectLater(
        api.getServerVersion(),
        throwsA(isA<ServerAdminException>()),
      );
      expect(log, isEmpty);
    });

    test('allows http only for loopback hosts', () async {
      for (final host in ['localhost:8008', '127.0.0.1:8008', '[::1]:8008']) {
        client.homeserver = Uri.parse('http://$host');
        handler = (_) => _json({'server_version': '1.151.0'});
        final v = await api.getServerVersion();
        expect(v.serverVersion, '1.151.0');
      }
    });

    test('does not follow 3xx redirects', () async {
      handler = (_) => http.Response(
        '',
        302,
        headers: {'location': 'https://evil.example.org/steal'},
      );
      await expectLater(
        api.getServerVersion(),
        throwsA(
          isA<ServerAdminException>().having(
            (e) => e.statusCode,
            'status',
            302,
          ),
        ),
      );
      expect(log.single.request.followRedirects, isFalse);
    });

    test('well-known request never sends Authorization header', () async {
      handler = (_) => _json({
        'cc.etke.ketesa': {
          'asManagedUsers': [r'^@bridge_.*:example\.org$'],
        },
      });
      final matcher = await api.getSystemManagedMatcher();
      expect(matcher.matches('@bridge_1:example.org'), isTrue);
      final req = log.single.request;
      expect(
        req.url.toString(),
        'https://matrix.example.org/.well-known/matrix/client',
      );
      expect(req.headers.containsKey('Authorization'), isFalse);
    });

    test('drops result when session changes mid-request', () async {
      final mock = MockClient((req) async {
        // Simulate account switch mid-flight.
        sdk.sessionCurrent = false;
        return _json({'server_version': '1.151.0'});
      });
      final pinnedApi = SynapseAdminApi(sdk, httpClient: mock);
      await expectLater(
        pinnedApi.getServerVersion(),
        throwsA(isA<StateError>()),
      );
    });

    test(
      'maps HTTP errors, non-JSON bodies, oversize responses, and timeouts',
      () async {
        // 401
        handler = (_) =>
            _json({'errcode': 'M_UNKNOWN_TOKEN', 'error': 'Bad token'}, 401);
        await expectLater(
          api.getServerVersion(),
          throwsA(
            isA<ServerAdminException>()
                .having((e) => e.isUnauthorized, 'unauth', isTrue)
                .having((e) => e.errcode, 'errcode', 'M_UNKNOWN_TOKEN'),
          ),
        );

        // 403
        handler = (_) => _json({
          'errcode': 'M_FORBIDDEN',
          'error': 'You are not a server admin',
        }, 403);
        await expectLater(
          api.getServerVersion(),
          throwsA(
            isA<ServerAdminException>()
                .having((e) => e.isUnauthorized, 'unauth', isTrue)
                .having(
                  (e) => e.displayMessage,
                  'msg',
                  'M_FORBIDDEN: You are not a server admin',
                ),
          ),
        );

        // 404
        handler = (_) => _json({
          'errcode': 'M_UNRECOGNIZED',
          'error': 'Unrecognized request',
        }, 404);
        await expectLater(
          api.getServerVersion(),
          throwsA(
            isA<ServerAdminException>().having(
              (e) => e.isUnsupported,
              'unsupported',
              isTrue,
            ),
          ),
        );

        // 429
        handler = (_) =>
            _json({'errcode': 'M_LIMIT_EXCEEDED', 'error': 'Slow down'}, 429);
        await expectLater(
          api.getServerVersion(),
          throwsA(
            isA<ServerAdminException>().having(
              (e) => e.isRateLimited,
              'rateLimited',
              isTrue,
            ),
          ),
        );

        // 500 non-JSON HTML
        handler = (_) => http.Response('<html>Bad Gateway</html>', 500);
        await expectLater(
          api.getServerVersion(),
          throwsA(
            isA<ServerAdminException>()
                .having((e) => e.statusCode, 'status', 500)
                .having((e) => e.error, 'error', contains('Bad Gateway')),
          ),
        );

        // 200 invalid JSON
        handler = (_) => http.Response('not-json', 200);
        await expectLater(
          api.getServerVersion(),
          throwsA(
            isA<ServerAdminException>().having(
              (e) => e.error,
              'error',
              contains('invalid JSON'),
            ),
          ),
        );

        // Oversize body (> 64 KiB cap configured in setUp)
        handler = (_) => http.Response('{"pad":"${'x' * 70000}"}', 200);
        await expectLater(
          api.getServerVersion(),
          throwsA(
            isA<ServerAdminException>().having(
              (e) => e.isOversize,
              'oversize',
              isTrue,
            ),
          ),
        );

        // Timeout
        final slowApi = SynapseAdminApi(
          sdk,
          httpClient: MockClient((_) async {
            await Future<void>.delayed(const Duration(milliseconds: 200));
            return _json({});
          }),
          defaultTimeout: const Duration(milliseconds: 20),
        );
        await expectLater(
          slowApi.getServerVersion(),
          throwsA(
            isA<ServerAdminException>().having(
              (e) => e.isTimeout,
              'timeout',
              isTrue,
            ),
          ),
        );
      },
    );

    test(
      'isServerAdmin caches per session and refreshes when requested',
      () async {
        handler = (_) => _json({'admin': true});
        expect(await api.isServerAdmin(), isTrue);
        expect(await api.isServerAdmin(), isTrue);
        expect(log.length, 1);

        handler = (_) => _json({'errcode': 'M_FORBIDDEN', 'error': 'No'}, 403);
        expect(await api.isServerAdmin(forceRefresh: true), isFalse);
        expect(log.length, 2);
        expect(
          log.first.rawPath,
          '/_synapse/admin/v1/users/%40admin%3Aexample.org/admin',
        );
      },
    );
  });

  group('User endpoints', () {
    test('listUsers hits v3 and falls back to v2 on 404', () async {
      handler = (req) {
        if (req.url.path.contains('/v3/')) {
          return _json({
            'errcode': 'M_UNRECOGNIZED',
            'error': 'old synapse',
          }, 404);
        }
        return _json({
          'users': [
            {'name': _targetUser, 'displayname': 'Alice', 'admin': 0},
          ],
          'next_token': '50',
          'total': 100,
        });
      };
      final page = await api.listUsers(
        const UserListQuery(
          name: 'ali',
          guests: false,
          deactivated: false,
          locked: false,
          suspended: false,
          admins: false,
          userType: 'bot',
          orderBy: 'creation_ts',
          dir: 'b',
          from: '0',
          limit: 25,
        ),
      );
      expect(page.users.single.name, _targetUser);
      expect(page.nextToken, '50');
      expect(page.total, 100);
      expect(log.length, 2);
      expect(log[0].rawPath, '/_synapse/admin/v3/users');
      expect(log[0].query['admins'], 'false');
      expect(log[0].query['suspended'], 'false');
      expect(log[0].query['user_type'], 'bot');
      expect(log[1].rawPath, '/_synapse/admin/v2/users');
      expect(log[1].query.containsKey('admins'), isFalse);
    });

    test(
      'getUser, upsertUser, whois, deactivate, suspend, resetPassword',
      () async {
        handler = (_) => _json({'name': _targetUser, 'displayname': 'Alice'});
        final u = await api.getUser(_targetUser);
        expect(u.name, _targetUser);
        expect(log.last.method, 'GET');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v2/users/%40alice%3Aexample.org',
        );

        await api.upsertUser(
          _targetUser,
          const UserUpsertPayload(
            displayname: 'Alice Updated',
            admin: true,
            clearUserType: true,
            threepids: [
              UserThreepid(medium: 'email', address: 'a@example.org'),
            ],
            externalIds: [
              UserExternalId(authProvider: 'oidc', externalId: 'sub1'),
            ],
          ),
        );
        expect(log.last.method, 'PUT');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v2/users/%40alice%3Aexample.org',
        );
        expect(log.last.jsonBody, {
          'displayname': 'Alice Updated',
          'admin': true,
          'user_type': null,
          'threepids': [
            {'medium': 'email', 'address': 'a@example.org'},
          ],
          'external_ids': [
            {'auth_provider': 'oidc', 'external_id': 'sub1'},
          ],
        });

        handler = (_) => _json({
          'user_id': _targetUser,
          'devices': {
            'DEV': {
              'sessions': [
                {
                  'connections': [
                    {
                      'ip': '203.0.113.1',
                      'last_seen': 1700000000000,
                      'user_agent': 'Parallax',
                    },
                  ],
                },
              ],
            },
          },
        });
        final whois = await api.getUserWhois(_targetUser);
        expect(whois.connections.single.ip, '203.0.113.1');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/whois/%40alice%3Aexample.org',
        );

        handler = (_) => _json({});
        await api.deactivateUser(_targetUser, erase: true);
        expect(log.last.method, 'POST');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/deactivate/%40alice%3Aexample.org',
        );
        expect(log.last.jsonBody, {'erase': true});

        await api.setUserSuspended(_targetUser, suspend: true);
        expect(log.last.method, 'PUT');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/suspend/%40alice%3Aexample.org',
        );
        expect(log.last.jsonBody, {'suspend': true});

        await api.resetPassword(_targetUser, 'new-pass', logoutDevices: false);
        expect(log.last.method, 'POST');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/reset_password/%40alice%3Aexample.org',
        );
        expect(log.last.jsonBody, {
          'new_password': 'new-pass',
          'logout_devices': false,
        });
      },
    );

    test(
      'rooms, memberships, media, account data, pushers, ratelimit, features',
      () async {
        handler = (_) => _json({
          'joined_rooms': [_roomV10],
          'total': 1,
        });
        expect(await api.getUserJoinedRooms(_targetUser), [_roomV10]);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/joined_rooms',
        );

        handler = (_) => _json({
          'memberships': {_roomV10: 'join', _roomV12: 'invite'},
          'total': 2,
        });
        final memberships = await api.getUserMemberships(_targetUser);
        expect(memberships.length, 2);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/memberships',
        );

        handler = (_) => _json({
          'media': [
            {'media_id': 'm1', 'media_type': 'image/png', 'media_length': 1024},
          ],
          'total': 1,
        });
        final media = await api.listUserMedia(
          _targetUser,
          from: 0,
          limit: 20,
          orderBy: 'created_ts',
          dir: 'b',
        );
        expect(media.media.single.mediaId, 'm1');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/media',
        );
        expect(log.last.query['limit'], '20');

        handler = (_) => _json({
          'deleted_media': ['m1'],
          'total': 1,
        });
        final deleted = await api.deleteUserMedia(_targetUser);
        expect(deleted.total, 1);
        expect(log.last.method, 'DELETE');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/media',
        );

        handler = (_) => _json({
          'account_data': {
            'global': {'m.direct': {}},
            'rooms': {
              _roomV10: {'m.tag': {}},
            },
          },
        });
        final accData = await api.getUserAccountData(_targetUser);
        expect(accData.global.containsKey('m.direct'), isTrue);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/accountdata',
        );

        handler = (_) => _json({
          'pushers': [
            {'app_id': 'app.parallax', 'pushkey': 'k1', 'kind': 'http'},
          ],
        });
        expect((await api.getUserPushers(_targetUser)).single.pushkey, 'k1');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/pushers',
        );

        handler = (_) => _json({'messages_per_second': 10, 'burst_count': 20});
        final rl = await api.getUserRateLimit(_targetUser);
        expect(rl.messagesPerSecond, 10);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/override_ratelimit',
        );

        await api.setUserRateLimit(
          _targetUser,
          const UserRateLimit(messagesPerSecond: 5, burstCount: 15),
        );
        expect(log.last.method, 'POST');
        expect(log.last.jsonBody, {
          'messages_per_second': 5,
          'burst_count': 15,
        });

        handler = (_) => _json({});
        await api.deleteUserRateLimit(_targetUser);
        expect(log.last.method, 'DELETE');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/override_ratelimit',
        );

        handler = (_) => _json({
          'features': {'msc3881': true},
        });
        expect(await api.getExperimentalFeatures(_targetUser), {
          'msc3881': true,
        });
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/experimental_features/%40alice%3Aexample.org',
        );

        await api.setExperimentalFeatures(_targetUser, const {
          'msc3881': false,
        });
        expect(log.last.method, 'PUT');
        expect(log.last.jsonBody, {
          'features': {'msc3881': false},
        });
      },
    );

    test(
      'login, shadow ban, cross-signing, counts, lookups, redact, validity',
      () async {
        handler = (_) => _json({'access_token': 'impersonation-tok'});
        final login = await api.loginAsUser(
          _targetUser,
          validUntilMs: 1800000000000,
        );
        expect(login.accessToken, 'impersonation-tok');
        expect(log.last.method, 'POST');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/login',
        );
        expect(log.last.jsonBody, {'valid_until_ms': 1800000000000});

        handler = (_) => _json({});
        await api.shadowBanUser(_targetUser);
        expect(log.last.method, 'POST');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/shadow_ban',
        );

        await api.unshadowBanUser(_targetUser);
        expect(log.last.method, 'DELETE');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/shadow_ban',
        );

        handler = (_) =>
            _json({'updatable_without_uia_before_ms': 1800000000000});
        expect(
          await api.allowCrossSigningReplacement(_targetUser),
          1800000000000,
        );
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/_allow_cross_signing_replacement_without_uia',
        );

        handler = (_) => _json({'invite_count': 7});
        expect(await api.getSentInviteCount(_targetUser, fromTs: 100), 7);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/sent_invite_count',
        );
        expect(log.last.query, {'from_ts': '100'});

        handler = (_) => _json({'cumulative_joined_room_count': 12});
        expect(
          await api.getCumulativeJoinedRoomCount(_targetUser, fromTs: 200),
          12,
        );
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/users/%40alice%3Aexample.org/cumulative_joined_room_count',
        );

        handler = (_) => _json({'available': true});
        expect((await api.checkUsernameAvailable('bob')).available, isTrue);
        expect(log.last.rawPath, '/_synapse/admin/v1/username_available');
        expect(log.last.query, {'username': 'bob'});

        handler = (_) =>
            _json({'errcode': 'M_USER_IN_USE', 'error': 'Taken'}, 400);
        final taken = await api.checkUsernameAvailable('alice');
        expect(taken.available, isFalse);
        expect(taken.errcode, 'M_USER_IN_USE');

        handler = (_) => _json({'user_id': _targetUser});
        expect(
          await api.findUserByAuthProvider('oidc/corp', 'sub+1'),
          _targetUser,
        );
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/auth_providers/oidc%2Fcorp/users/sub%2B1',
        );

        expect(
          await api.findUserByThreepid('email', 'alice+tag@example.org'),
          _targetUser,
        );
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/threepid/email/users/alice%2Btag%40example.org',
        );

        handler = (_) => _json({'redact_id': 'red/1'});
        expect(
          await api.redactUserEvents(
            _targetUser,
            rooms: [_roomV10],
            limit: 50,
            reason: 'spam',
          ),
          'red/1',
        );
        expect(log.last.method, 'POST');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/user/%40alice%3Aexample.org/redact',
        );
        expect(log.last.jsonBody, {
          'rooms': [_roomV10],
          'limit': 50,
          'reason': 'spam',
        });

        handler = (_) => _json({'status': 'complete', 'failed_redactions': {}});
        expect((await api.getRedactStatus('red/1')).isComplete, isTrue);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/user/redact_status/red%2F1',
        );

        handler = (_) => _json({'expiration_ts': 1900000000000});
        expect(
          await api.renewAccountValidity(
            _targetUser,
            expirationTs: 1900000000000,
            enableRenewalEmails: false,
          ),
          1900000000000,
        );
        expect(log.last.method, 'POST');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/account_validity/validity',
        );
        expect(log.last.jsonBody, {
          'user_id': _targetUser,
          'enable_renewal_emails': false,
          'expiration_ts': 1900000000000,
        });
      },
    );

    test(
      'device endpoints (list, create, update, delete, delete_devices)',
      () async {
        handler = (_) => _json({
          'devices': [
            {
              'device_id': 'D/1',
              'user_id': _targetUser,
              'display_name': 'Phone',
            },
          ],
        });
        expect((await api.listUserDevices(_targetUser)).single.deviceId, 'D/1');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v2/users/%40alice%3Aexample.org/devices',
        );

        handler = (_) => _json({});
        await api.createUserDevice(_targetUser, 'D/2');
        expect(log.last.method, 'POST');
        expect(log.last.jsonBody, {'device_id': 'D/2'});

        await api.updateUserDevice(_targetUser, 'D/1', 'Renamed');
        expect(log.last.method, 'PUT');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v2/users/%40alice%3Aexample.org/devices/D%2F1',
        );
        expect(log.last.jsonBody, {'display_name': 'Renamed'});

        await api.deleteUserDevice(_targetUser, 'D/1');
        expect(log.last.method, 'DELETE');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v2/users/%40alice%3Aexample.org/devices/D%2F1',
        );

        await api.deleteUserDevices(_targetUser, const ['D/1', 'D/2']);
        expect(log.last.method, 'POST');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v2/users/%40alice%3Aexample.org/delete_devices',
        );
        expect(log.last.jsonBody, {
          'devices': ['D/1', 'D/2'],
        });
      },
    );
  });

  group('Room, directory, and event endpoints', () {
    test(
      'room list, detail, members, state, messages, timestamp, context, hierarchy',
      () async {
        handler = (_) => _json({
          'rooms': [
            {'room_id': _roomV10, 'name': 'Lobby', 'joined_members': 5},
          ],
          'total_rooms': 1,
        });
        final rooms = await api.listRooms(
          const RoomListQuery(
            searchTerm: 'lob',
            publicRooms: true,
            emptyRooms: false,
            from: 0,
            limit: 25,
          ),
        );
        expect(rooms.rooms.single.roomId, _roomV10);
        expect(log.last.rawPath, '/_synapse/admin/v1/rooms');
        expect(log.last.query['search_term'], 'lob');
        expect(log.last.query['public_rooms'], 'true');
        expect(log.last.query['empty_rooms'], 'false');

        // v12 room ID without server part
        handler = (_) => _json({'room_id': _roomV12, 'name': 'V12 Room'});
        expect((await api.getRoom(_roomV12)).roomId, _roomV12);
        expect(log.last.rawPath, '/_synapse/admin/v1/rooms/%21v12%2Broom%2Fid');

        handler = (_) => _json({
          'members': [_targetUser],
        });
        expect(await api.getRoomMembers(_roomV10), [_targetUser]);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/rooms/%21room%3Aexample.org/members',
        );

        handler = (_) => _json({
          'state': [
            {
              'event_id': _eventId,
              'type': 'm.room.name',
              'sender': _me,
              'content': {'name': 'Lobby'},
            },
          ],
        });
        expect((await api.getRoomState(_roomV10)).single.type, 'm.room.name');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/rooms/%21room%3Aexample.org/state',
        );

        handler = (_) => _json({'chunk': [], 'start': 's1', 'end': 'e1'});
        final msgs = await api.getRoomMessages(
          _roomV10,
          from: 's0',
          to: 's1',
          limit: 20,
          dir: 'b',
          filter: '{"types":["m.room.message"]}',
        );
        expect(msgs.end, 'e1');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/rooms/%21room%3Aexample.org/messages',
        );
        expect(log.last.query['from'], 's0');
        expect(log.last.query['dir'], 'b');

        handler = (_) =>
            _json({'event_id': _eventId, 'origin_server_ts': 1700000000000});
        final tsEv = await api.getEventByTimestamp(
          _roomV10,
          ts: 1700000000000,
          dir: 'b',
        );
        expect(tsEv.eventId, _eventId);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/rooms/%21room%3Aexample.org/timestamp_to_event',
        );
        expect(log.last.query, {'ts': '1700000000000', 'dir': 'b'});

        handler = (_) => _json({
          'event': {
            'event_id': _eventId,
            'type': 'm.room.message',
            'sender': _targetUser,
          },
          'events_before': [],
          'events_after': [],
          'start': 't1',
          'end': 't2',
        });
        final ctx = await api.getEventContext(_roomV10, _eventId, limit: 10);
        expect(ctx.event.eventId, _eventId);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/rooms/%21room%3Aexample.org/context/%24ev%2B1%2F2%3Aexample.org',
        );
        expect(log.last.query, {'limit': '10'});

        handler = (_) => _json({
          'rooms': [
            {'room_id': _roomV10, 'num_joined_members': 3},
          ],
        });
        final hier = await api.getRoomHierarchy(
          _roomV10,
          from: 'tok',
          limit: 20,
          maxDepth: 2,
        );
        expect(hier.rooms.single.roomId, _roomV10);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/rooms/%21room%3Aexample.org/hierarchy',
        );
        expect(log.last.query, {
          'from': 'tok',
          'limit': '20',
          'max_depth': '2',
        });
      },
    );

    test(
      'block, delete, delete_status, make_room_admin, extremities, join, purge, fetch_event, directory',
      () async {
        handler = (_) => _json({'block': true});
        expect(await api.getRoomBlockStatus(_roomV10), isTrue);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/rooms/%21room%3Aexample.org/block',
        );

        await api.setRoomBlocked(_roomV10, block: false);
        expect(log.last.method, 'PUT');
        expect(log.last.jsonBody, {'block': false});

        handler = (_) => _json({'delete_id': 'del/1'});
        expect(
          await api.deleteRoom(
            _roomV10,
            const RoomDeleteOptions(
              block: true,
              purge: true,
              forcePurge: true,
              message: 'Closed',
              newRoomUserId: _me,
              roomName: 'Notice',
            ),
          ),
          'del/1',
        );
        expect(log.last.method, 'DELETE');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v2/rooms/%21room%3Aexample.org',
        );
        expect(log.last.jsonBody, {
          'block': true,
          'purge': true,
          'force_purge': true,
          'message': 'Closed',
          'new_room_user_id': _me,
          'room_name': 'Notice',
        });

        handler = (_) => _json({
          'status': 'complete',
          'shutdown_room': {
            'kicked_users': [_targetUser],
          },
        });
        final delStatus = await api.getRoomDeleteStatus('del/1');
        expect(delStatus.isComplete, isTrue);
        expect(delStatus.kickedUsers, [_targetUser]);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v2/rooms/delete_status/del%2F1',
        );

        handler = (_) => _json({});
        await api.makeRoomAdmin(_alias, _targetUser);
        expect(log.last.method, 'POST');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/rooms/%23general%3Aexample.org/make_room_admin',
        );
        expect(log.last.jsonBody, {'user_id': _targetUser});

        handler = (_) => _json({
          'count': 1,
          'results': [
            {'event_id': _eventId, 'depth': 5},
          ],
        });
        expect((await api.getForwardExtremities(_alias)).count, 1);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/rooms/%23general%3Aexample.org/forward_extremities',
        );

        handler = (_) => _json({'deleted': 1});
        expect(await api.deleteForwardExtremities(_alias), 1);
        expect(log.last.method, 'DELETE');

        handler = (_) => _json({});
        await api.joinUserToRoom(_alias, _targetUser);
        expect(log.last.method, 'POST');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/join/%23general%3Aexample.org',
        );
        expect(log.last.jsonBody, {'user_id': _targetUser});

        handler = (_) => _json({'purge_id': 'p1'});
        expect(
          await api.purgeHistory(
            _roomV10,
            purgeUpToTs: 1700000000000,
            deleteLocalEvents: true,
          ),
          'p1',
        );
        expect(log.last.method, 'POST');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/purge_history/%21room%3Aexample.org',
        );
        expect(log.last.jsonBody, {
          'delete_local_events': true,
          'purge_up_to_ts': 1700000000000,
        });

        expect(await api.purgeHistory(_roomV10, eventId: _eventId), 'p1');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/purge_history/%21room%3Aexample.org/%24ev%2B1%2F2%3Aexample.org',
        );

        handler = (_) => _json({'status': 'complete'});
        expect((await api.getPurgeHistoryStatus('p1')).isComplete, isTrue);
        expect(log.last.rawPath, '/_synapse/admin/v1/purge_history_status/p1');

        handler = (_) => _json({
          'event': {
            'event_id': _eventId,
            'type': 'm.room.message',
            'sender': _me,
          },
        });
        expect((await api.fetchEvent(_eventId)).eventId, _eventId);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/fetch_event/%24ev%2B1%2F2%3Aexample.org',
        );

        handler = (_) => _json({
          'chunk': [
            {'room_id': _roomV10, 'num_joined_members': 2},
          ],
          'total_room_count_estimate': 1,
        });
        expect(
          (await api.listPublicRooms(
            since: 'abc',
            limit: 20,
          )).chunk.single.roomId,
          _roomV10,
        );
        expect(log.last.rawPath, '/_matrix/client/v3/publicRooms');

        handler = (_) => _json({});
        await api.setRoomDirectoryVisibility(_roomV10, public: true);
        expect(log.last.method, 'PUT');
        expect(
          log.last.rawPath,
          '/_matrix/client/v3/directory/list/room/%21room%3Aexample.org',
        );
        expect(log.last.jsonBody, {'visibility': 'public'});
      },
    );
  });

  group('Reports, tokens, media, stats, federation, tasks, notices, config', () {
    test('event reports and user reports', () async {
      handler = (_) => _json({
        'event_reports': [
          {
            'id': 1,
            'room_id': _roomV10,
            'event_id': _eventId,
            'user_id': _me,
            'sender': _targetUser,
          },
        ],
        'total': 1,
      });
      final er = await api.listEventReports(
        from: 0,
        limit: 20,
        userId: _me,
        roomId: _roomV10,
      );
      expect(er.eventReports.single.id, 1);
      expect(log.last.rawPath, '/_synapse/admin/v1/event_reports');
      expect(log.last.query['room_id'], _roomV10);

      handler = (_) => _json({
        'id': 1,
        'room_id': _roomV10,
        'event_id': _eventId,
        'user_id': _me,
        'sender': _targetUser,
      });
      expect((await api.getEventReport(1)).id, 1);
      expect(log.last.rawPath, '/_synapse/admin/v1/event_reports/1');

      handler = (_) => _json({});
      await api.deleteEventReport(1);
      expect(log.last.method, 'DELETE');
      expect(log.last.rawPath, '/_synapse/admin/v1/event_reports/1');

      handler = (_) => _json({
        'user_reports': [
          {
            'id': 2,
            'user_id': _me,
            'target_user_id': _targetUser,
            'reason': 'spam',
          },
        ],
        'total': 1,
      });
      final ur = await api.listUserReports(
        userId: _me,
        targetUserId: _targetUser,
      );
      expect(ur.userReports.single.id, 2);
      expect(log.last.rawPath, '/_synapse/admin/v1/user_reports');

      handler = (_) =>
          _json({'id': 2, 'user_id': _me, 'target_user_id': _targetUser});
      expect((await api.getUserReport(2)).id, 2);
      expect(log.last.rawPath, '/_synapse/admin/v1/user_reports/2');

      handler = (_) => _json({});
      await api.deleteUserReport(2);
      expect(log.last.method, 'DELETE');
      expect(log.last.rawPath, '/_synapse/admin/v1/user_reports/2');
    });

    test('registration tokens CRUD', () async {
      handler = (_) => _json({
        'registration_tokens': [
          {'token': 'tok~1', 'uses_allowed': 5},
        ],
      });
      expect(
        (await api.listRegistrationTokens(valid: true)).single.token,
        'tok~1',
      );
      expect(log.last.rawPath, '/_synapse/admin/v1/registration_tokens');
      expect(log.last.query, {'valid': 'true'});

      handler = (_) => _json({'token': 'tok~1', 'uses_allowed': 5});
      expect((await api.getRegistrationToken('tok~1')).usesAllowed, 5);
      expect(log.last.rawPath, '/_synapse/admin/v1/registration_tokens/tok~1');

      await api.createRegistrationToken(
        length: 16,
        usesAllowed: 3,
        expiryTimeMs: 1900000000000,
      );
      expect(log.last.method, 'POST');
      expect(log.last.rawPath, '/_synapse/admin/v1/registration_tokens/new');
      expect(log.last.jsonBody, {
        'length': 16,
        'uses_allowed': 3,
        'expiry_time': 1900000000000,
      });

      await api.updateRegistrationToken(
        'tok~1',
        clearUsesAllowed: true,
        expiryTimeMs: 1900000000000,
      );
      expect(log.last.method, 'PUT');
      expect(log.last.jsonBody, {
        'uses_allowed': null,
        'expiry_time': 1900000000000,
      });

      handler = (_) => _json({});
      await api.deleteRegistrationToken('tok~1');
      expect(log.last.method, 'DELETE');
      expect(log.last.rawPath, '/_synapse/admin/v1/registration_tokens/tok~1');
    });

    test(
      'media endpoints (room, info, delete, local delete, purge cache, quarantine, protect)',
      () async {
        handler = (_) => _json({
          'local': ['mxc://example.org/m1'],
          'remote': [],
        });
        expect((await api.getRoomMedia(_roomV10)).local, [
          'mxc://example.org/m1',
        ]);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/room/%21room%3Aexample.org/media',
        );

        handler = (_) => _json({
          'media_info': {
            'media_origin': 'example.org',
            'media_id': 'm/1',
            'media_length': 42,
          },
        });
        expect((await api.getMediaInfo('example.org', 'm/1')).mediaLength, 42);
        expect(log.last.rawPath, '/_synapse/admin/v1/media/example.org/m%2F1');

        handler = (_) => _json({
          'deleted_media': ['m/1'],
          'total': 1,
        });
        expect((await api.deleteMediaById('example.org', 'm/1')).total, 1);
        expect(log.last.method, 'DELETE');
        expect(log.last.rawPath, '/_synapse/admin/v1/media/example.org/m%2F1');

        expect(
          (await api.deleteLocalMedia(
            beforeTs: 1700000000000,
            sizeGt: 1024,
            keepProfiles: false,
          )).total,
          1,
        );
        expect(log.last.method, 'POST');
        expect(log.last.rawPath, '/_synapse/admin/v1/media/delete');
        expect(log.last.query, {
          'before_ts': '1700000000000',
          'size_gt': '1024',
          'keep_profiles': 'false',
        });

        handler = (_) => _json({'deleted': 3});
        expect(await api.purgeRemoteMediaCache(beforeTs: 1700000000000), 3);
        expect(log.last.rawPath, '/_synapse/admin/v1/purge_media_cache');
        expect(log.last.query, {'before_ts': '1700000000000'});

        handler = (_) => _json({});
        await api.quarantineMedia('example.org', 'm/1');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/media/quarantine/example.org/m%2F1',
        );

        await api.unquarantineMedia('example.org', 'm/1');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/media/unquarantine/example.org/m%2F1',
        );

        handler = (_) => _json({'num_quarantined': 4});
        expect(await api.quarantineRoomMedia(_roomV10), 4);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/room/%21room%3Aexample.org/media/quarantine',
        );

        expect(await api.quarantineUserMedia(_targetUser), 4);
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/user/%40alice%3Aexample.org/media/quarantine',
        );

        handler = (_) => _json({});
        await api.protectMedia('m/1');
        expect(log.last.rawPath, '/_synapse/admin/v1/media/protect/m%2F1');

        await api.unprotectMedia('m/1');
        expect(log.last.rawPath, '/_synapse/admin/v1/media/unprotect/m%2F1');
      },
    );

    test(
      'statistics, federation, scheduled tasks, server notices, admin client config',
      () async {
        handler = (_) => _json({
          'users': [
            {'user_id': _targetUser, 'media_count': 2, 'media_length': 500},
          ],
          'total': 1,
        });
        final ums = await api.listUserMediaStatistics(
          orderBy: 'media_length',
          dir: 'b',
          searchTerm: 'ali',
        );
        expect(ums.users.single.mediaLength, 500);
        expect(log.last.rawPath, '/_synapse/admin/v1/statistics/users/media');
        expect(log.last.query['search_term'], 'ali');

        handler = (_) => _json({
          'rooms': [
            {'room_id': _roomV10, 'estimated_size': 9999},
          ],
        });
        expect(
          (await api.listDatabaseRoomStatistics()).single.estimatedSize,
          9999,
        );
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/statistics/database/rooms',
        );

        handler = (_) => _json({
          'destinations': [
            {
              'destination': 'remote.example.org:8448',
              'failure_ts': 1700000000000,
            },
          ],
          'total': 1,
        });
        final dests = await api.listFederationDestinations(
          destination: 'remote',
          orderBy: 'destination',
          dir: 'f',
        );
        expect(dests.destinations.single.isFailing, isTrue);
        expect(log.last.rawPath, '/_synapse/admin/v1/federation/destinations');

        handler = (_) => _json({'destination': 'remote.example.org:8448'});
        expect(
          (await api.getFederationDestination(
            'remote.example.org:8448',
          )).destination,
          'remote.example.org:8448',
        );
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/federation/destinations/remote.example.org%3A8448',
        );

        handler = (_) => _json({
          'rooms': [
            {'room_id': _roomV10, 'stream_ordering': 10},
          ],
          'total': 1,
        });
        expect(
          (await api.listDestinationRooms(
            'remote.example.org:8448',
            limit: 25,
          )).rooms.single.roomId,
          _roomV10,
        );
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/federation/destinations/remote.example.org%3A8448/rooms',
        );

        handler = (_) => _json({});
        await api.resetDestinationConnection('remote.example.org:8448');
        expect(log.last.method, 'POST');
        expect(
          log.last.rawPath,
          '/_synapse/admin/v1/federation/destinations/remote.example.org%3A8448/reset_connection',
        );

        handler = (_) => _json({
          'scheduled_tasks': [
            {'id': '1', 'action': 'purge_history', 'status': 'active'},
          ],
        });
        final tasks = await api.listScheduledTasks(
          actionName: 'purge_history',
          status: 'active',
          resourceId: _roomV10,
          maxTimestamp: 1800000000000,
        );
        expect(tasks.single.action, 'purge_history');
        expect(log.last.rawPath, '/_synapse/admin/v1/scheduled_tasks');
        expect(log.last.query['status'], 'active');

        // Server notice PUT then POST fallback on 404
        handler = (req) {
          if (req.method == 'PUT') {
            return _json({'errcode': 'M_UNRECOGNIZED'}, 404);
          }
          return _json({'event_id': _eventId});
        };
        expect(
          await api.sendServerNotice(_targetUser, 'Hello', txnId: 'tx/1'),
          _eventId,
        );
        expect(log[log.length - 2].method, 'PUT');
        expect(
          log[log.length - 2].rawPath,
          '/_synapse/admin/v1/send_server_notice/tx%2F1',
        );
        expect(log.last.method, 'POST');
        expect(log.last.rawPath, '/_synapse/admin/v1/send_server_notice');
        expect(log.last.jsonBody, {
          'user_id': _targetUser,
          'content': {'msgtype': 'm.text', 'body': 'Hello'},
        });

        // Admin client config GET (404 -> default) and PUT preserving unknown keys
        handler = (_) =>
            _json({'errcode': 'M_NOT_FOUND', 'error': 'none'}, 404);
        final emptyCfg = await api.getAdminClientConfig();
        expect(emptyCfg.returnSoftFailedEvents, isFalse);

        handler = (_) =>
            _json({'return_soft_failed_events': true, 'other_key': 123});
        final cfg = await api.getAdminClientConfig();
        expect(cfg.returnSoftFailedEvents, isTrue);
        await api.setAdminClientConfig(
          cfg.copyWith(returnPolicyServerSpammyEvents: true),
        );
        expect(log.last.method, 'PUT');
        expect(
          log.last.rawPath,
          '/_matrix/client/v3/user/%40admin%3Aexample.org/account_data/io.element.synapse.admin_client_config',
        );
        expect(log.last.jsonBody, {
          'other_key': 123,
          'return_soft_failed_events': true,
          'return_policy_server_spammy_events': true,
        });
      },
    );
  });
}
