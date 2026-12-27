import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:matrix/matrix.dart' as matrix;
import 'package:parallax/chat_backend.dart';
import 'package:parallax/features/jitsi/jitsi_features.dart';
import 'package:parallax/features/jitsi/jitsi_strings.dart';
import 'package:parallax/features/jitsi/jitsi_widget.dart';
import 'package:parallax/features/widgets_host/widgets_host.dart';
import 'package:parallax/room_events.dart';

const _roomId = '!room:example.org';
const _me = '@alice:example.org';

class _FakeDb extends Fake implements matrix.DatabaseApi {}

class _TestClient extends matrix.Client {
  _TestClient({matrix.Membership membership = matrix.Membership.join})
    : super(
        'jitsi-test',
        database: _FakeDb(),
        httpClient: MockClient((_) async => http.Response('{}', 500)),
      ) {
    homeserver = Uri.parse('https://matrix.example.org');
    accessToken = 'secret-matrix-access-token';
    room = matrix.Room(id: _roomId, client: this, membership: membership);
  }

  late final matrix.Room room;

  @override
  String? get userID => _me;

  @override
  matrix.Room? getRoomById(String id) => id == _roomId ? room : null;

  @override
  Future<void> dispose({bool closeDatabase = true}) async {}
}

class _MatrixChatBackend extends ChatBackend
    implements MatrixSdkAccess, RoomEventFeatures {
  _MatrixChatBackend(this.client);
  final _TestClient client;
  bool current = true;

  @override
  matrix.Client? get sdkClient => current ? client : null;

  @override
  bool isSessionCurrent(matrix.Client client) =>
      current && identical(client, this.client);

  @override
  Future<String> sendRoomEvent(
    String roomId,
    String type,
    Map<String, Object?> content,
  ) async => r'$event';

  @override
  Future<void> setRoomState(
    String roomId,
    String type,
    Map<String, Object?> content, {
    String stateKey = '',
  }) async {}

  @override
  Future<Map<String, Object?>?> roomState(
    String roomId,
    String type, {
    String stateKey = '',
  }) async => null;

  @override
  Future<void> redactEvent(
    String roomId,
    String eventId, {
    String? reason,
  }) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void _putState(
  _TestClient client, {
  required String type,
  required String stateKey,
  required Map<String, Object?> content,
  int ts = 1700000000000,
}) {
  final event = matrix.Event(
    type: type,
    stateKey: stateKey,
    content: content,
    eventId: '\$$type-$stateKey-$ts',
    senderId: _me,
    originServerTs: DateTime.fromMillisecondsSinceEpoch(ts),
    room: client.room,
  );
  client.room.setState(event);
}

void main() {
  group('Jitsi widget parsing and validation', () {
    test('parses valid jitsi and m.jitsi widgets with and without url', () {
      final legacy = parseJitsiWidget('j1', {
        'type': 'jitsi',
        'name': 'Standup',
        'url': 'https://app.element.io/jitsi.html#conferenceDomain=meet.jit.si',
        'data': {
          'domain': 'Meet.Jit.Si',
          'conferenceId': 'Room_123-abc.4~5',
          'isAudioOnly': false,
        },
      });
      expect(legacy, isNotNull);
      expect(legacy!.domain, 'meet.jit.si');
      expect(legacy.conferenceId, 'Room_123-abc.4~5');
      expect(legacy.name, 'Standup');
      expect(legacy.isAudioOnly, isFalse);
      expect(legacy.requiresJwtAuth, isFalse);

      final modern = parseJitsiWidget('j2', {
        'type': 'm.jitsi',
        'data': {
          'domain': 'jitsi.example.org',
          'conferenceId': 'AudioRoom',
          'isAudioOnly': true,
          'auth': 'openidtoken-jwt',
        },
      }, stateType: MatrixWidget.newStateType);
      expect(modern, isNotNull);
      expect(modern!.name, 'jitsi.example.org');
      expect(modern.isAudioOnly, isTrue);
      expect(modern.requiresJwtAuth, isTrue);
      expect(modern.stateType, MatrixWidget.newStateType);
    });

    test('treats empty content as ended and ignores non-jitsi widgets', () {
      expect(parseJitsiWidget('j1', <String, Object?>{}), isNull);
      expect(parseJitsiWidget('j1', null), isNull);
      expect(
        parseJitsiWidget('w1', {
          'type': 'custom',
          'url': 'https://example.org/widget',
          'data': {'domain': 'meet.jit.si', 'conferenceId': 'Room1'},
        }),
        isNull,
      );
    });

    test('rejects invalid, trick and private-range domains', () {
      const badDomains = <Object?>[
        null,
        '',
        '   ',
        'localhost',
        'sub.localhost',
        'localhost.localdomain',
        'printer.local',
        'host.internal',
        'https://meet.jit.si',
        'http://meet.jit.si',
        'user@meet.jit.si',
        'user:pass@meet.jit.si',
        'meet.jit.si:8443',
        'meet.jit.si/room',
        'meet.jit.si?x=1',
        'meet.jit.si#frag',
        r'meet.jit.si\evil',
        'meet.jit.si%2f',
        '.meet.jit.si',
        'meet.jit.si.',
        'meet..jit.si',
        '-meet.jit.si',
        'meet-.jit.si',
        '127.0.0.1',
        '10.0.0.1',
        '172.16.0.1',
        '172.31.255.255',
        '192.168.1.1',
        '169.254.169.254',
        '100.64.0.1',
        '0.0.0.0',
        '224.0.0.1',
        '255.255.255.255',
        '0177.0.0.1',
        '0x7f.0.0.1',
        '0x7f.0x0.0x0.0x1',
        '127.0.0.0x1',
        'foo.123',
        '2130706433',
        '::1',
        '[::1]',
        'fe80::1',
        'fd00::1',
      ];
      for (final bad in badDomains) {
        expect(parseJitsiDomain(bad), isNull, reason: 'domain: $bad');
        expect(
          parseJitsiWidget('j1', {
            'type': 'jitsi',
            'data': {'domain': bad, 'conferenceId': 'SafeRoom1'},
          }),
          isNull,
          reason: 'widget with domain: $bad',
        );
      }
      expect(parseJitsiDomain('172.32.0.1'), '172.32.0.1');
      expect(parseJitsiDomain('meet.example.org'), 'meet.example.org');
    });

    test('rejects unsafe conference IDs and non-HTTPS widget URLs', () {
      const badIds = <Object?>[
        null,
        '',
        '   ',
        '.',
        '..',
        '../admin',
        'foo..bar',
        'foo/bar',
        'foo?bar=1',
        'foo#bar',
        'foo%20bar',
        'foo bar',
        '@user:example.org',
        'a:b',
      ];
      for (final bad in badIds) {
        expect(parseJitsiConferenceId(bad), isNull, reason: 'id: $bad');
        expect(
          parseJitsiWidget('j1', {
            'type': 'jitsi',
            'data': {'domain': 'meet.jit.si', 'conferenceId': bad},
          }),
          isNull,
          reason: 'widget with id: $bad',
        );
      }
      expect(
        parseJitsiWidget('j1', {
          'type': 'jitsi',
          'url': 'http://app.element.io/jitsi.html',
          'data': {'domain': 'meet.jit.si', 'conferenceId': 'Room1'},
        }),
        isNull,
      );
    });
  });

  group('Jitsi URL building', () {
    test('builds HTTPS conference URL with config fragment and no secrets', () {
      const widget = JitsiWidget(
        id: 'j1',
        name: 'Team Call',
        domain: 'meet.jit.si',
        conferenceId: 'Room-42',
        isAudioOnly: true,
      );
      final url = buildJitsiConferenceUrl(widget, displayName: 'Alice & Bob');
      expect(url.scheme, 'https');
      expect(url.host, 'meet.jit.si');
      expect(url.path, '/Room-42');
      expect(url.hasQuery, isFalse);
      final params = jitsiFragmentParams(url);
      expect(params['config.prejoinConfig.enabled'], 'false');
      expect(params['config.disableDeepLinking'], 'true');
      expect(params['config.startAudioOnly'], 'true');
      expect(params['userInfo.displayName'], 'Alice & Bob');
      expect(
        url.toString(),
        contains('userInfo.displayName=Alice%20%26%20Bob'),
      );
      expect(url.toString(), isNot(contains('%25')));
      expect(url.toString(), isNot(contains('secret-matrix-access-token')));
    });

    test('JitsiWidget implements value equality', () {
      const a = JitsiWidget(
        id: 'j1',
        name: 'Team Call',
        domain: 'meet.jit.si',
        conferenceId: 'Room-42',
      );
      const b = JitsiWidget(
        id: 'j1',
        name: 'Team Call',
        domain: 'meet.jit.si',
        conferenceId: 'Room-42',
      );
      const c = JitsiWidget(
        id: 'j1',
        name: 'Team Call',
        domain: 'meet.example.org',
        conferenceId: 'Room-42',
      );
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(a, isNot(equals(c)));
    });

    test('sets startWithVideoMuted when camera is off on video call', () {
      const widget = JitsiWidget(
        id: 'j1',
        name: 'Video',
        domain: 'meet.example.org',
        conferenceId: 'VideoRoom',
      );
      final url = buildJitsiConferenceUrl(
        widget,
        prejoinEnabled: true,
        startWithVideoMuted: true,
      );
      final params = jitsiFragmentParams(url);
      expect(params['config.prejoinConfig.enabled'], 'true');
      expect(params['config.startAudioOnly'], 'false');
      expect(params['config.startWithVideoMuted'], 'true');
      expect(params.containsKey('userInfo.displayName'), isFalse);
    });
  });

  group('WebView navigation confinement', () {
    test('allows only HTTPS on the exact configured domain', () {
      expect(
        isAllowedJitsiNavigation(
          Uri.parse('https://meet.jit.si/Room-42#config.startAudioOnly=false'),
          'meet.jit.si',
        ),
        isTrue,
      );
      expect(
        isAllowedJitsiNavigation(
          Uri.parse('https://MEET.JIT.SI:443/static/dialInInfo.html'),
          'meet.jit.si',
        ),
        isTrue,
      );

      for (final blocked in [
        'http://meet.jit.si/Room-42',
        'https://evil.example.org/Room-42',
        'https://sub.meet.jit.si/Room-42',
        'https://meet.jit.si.evil.org/Room-42',
        'https://meet.jit.si:8443/Room-42',
        'https://user@meet.jit.si/Room-42',
        'javascript:alert(1)',
        'file:///etc/passwd',
        'org.jitsi.meet://Room-42',
      ]) {
        expect(
          isAllowedJitsiNavigation(Uri.parse(blocked), 'meet.jit.si'),
          isFalse,
          reason: blocked,
        );
      }
    });

    test('recognises post-hangup close page only on allowed domain', () {
      expect(
        isJitsiHangupRedirect(
          Uri.parse('https://meet.jit.si/static/close3.html'),
          'meet.jit.si',
        ),
        isTrue,
      );
      expect(
        isJitsiHangupRedirect(
          Uri.parse('https://evil.example.org/static/close3.html'),
          'meet.jit.si',
        ),
        isFalse,
      );
    });
  });

  group('MatrixWidgets and MatrixJitsiFeatures reuse', () {
    test(
      'detects widgets from room state, ignores ended and invited rooms',
      () async {
        final client = _TestClient();
        final backend = _MatrixChatBackend(client);
        final widgets = widgetsFeaturesOf(backend)!;
        final jitsi = jitsiFeaturesOf(backend)!;

        _putState(
          client,
          type: MatrixWidget.roomStateType,
          stateKey: 'jitsi-1',
          ts: 1000,
          content: {
            'type': 'jitsi',
            'name': 'Old Call',
            'data': {'domain': 'meet.jit.si', 'conferenceId': 'OldOne'},
          },
        );
        _putState(
          client,
          type: MatrixWidget.newStateType,
          stateKey: 'jitsi-2',
          ts: 2000,
          content: {
            'type': 'm.jitsi',
            'name': 'New Call',
            'data': {
              'domain': 'meet.example.org',
              'conferenceId': 'NewOne',
              'isAudioOnly': true,
            },
          },
        );
        _putState(
          client,
          type: MatrixWidget.roomStateType,
          stateKey: 'jitsi-ended',
          ts: 3000,
          content: {},
        );
        _putState(
          client,
          type: MatrixWidget.roomStateType,
          stateKey: 'jitsi-bad',
          ts: 4000,
          content: {
            'type': 'jitsi',
            'url': 'https://evil.example.org/wrap',
            'data': {'domain': '127.0.0.1', 'conferenceId': 'Local'},
          },
        );
        _putState(
          client,
          type: matrix.EventTypes.RoomMember,
          stateKey: _me,
          content: {'membership': 'join', 'displayname': 'Alice'},
        );

        expect(widgets.roomWidgets(_roomId).map((w) => w.id), [
          'jitsi-1',
          'jitsi-2',
        ]);
        final calls = jitsi.roomJitsiCalls(_roomId);
        expect(calls.map((c) => c.id), ['jitsi-2', 'jitsi-1']);
        expect(jitsi.canJoinJitsiCall(_roomId), isTrue);
        expect(jitsi.displayNameForRoom(_roomId), 'Alice');

        // Invited rooms cannot see or join calls.
        final invitedClient = _TestClient(membership: matrix.Membership.invite);
        final invitedBackend = _MatrixChatBackend(invitedClient);
        _putState(
          invitedClient,
          type: MatrixWidget.roomStateType,
          stateKey: 'j1',
          content: {
            'type': 'jitsi',
            'data': {'domain': 'meet.jit.si', 'conferenceId': 'Room1'},
          },
        );
        expect(
          jitsiFeaturesOf(invitedBackend)!.roomJitsiCalls(_roomId),
          isEmpty,
        );
        expect(
          jitsiFeaturesOf(invitedBackend)!.canJoinJitsiCall(_roomId),
          isFalse,
        );

        // Emits changes when widget room state updates.
        final changed = <String>[];
        final sub = jitsi.jitsiChanges.listen(changed.add);
        client.onRoomState.add((
          roomId: _roomId,
          state: matrix.StrippedStateEvent(
            type: MatrixWidget.roomStateType,
            stateKey: 'jitsi-1',
            content: const {},
            senderId: _me,
          ),
        ));
        await pumpEventQueue();
        expect(changed, [_roomId]);
        await sub.cancel();
      },
    );
  });

  group('Jitsi strings', () {
    test(
      'covers all 10 required locales with every English key and no em dashes',
      () {
        const locales = [
          'en',
          'es',
          'fr',
          'de',
          'pt',
          'it',
          'nl',
          'ja',
          'zh',
          'ru',
        ];
        final englishKeys = jitsiStrings['en']!.keys.toSet();
        for (final code in locales) {
          final table = jitsiStrings[code];
          expect(table, isNotNull, reason: 'missing locale $code');
          expect(
            table!.keys.toSet(),
            equals(englishKeys),
            reason: 'key mismatch for locale $code',
          );
          for (final entry in table.entries) {
            expect(
              entry.value.trim(),
              isNotEmpty,
              reason: 'empty $code.${entry.key}',
            );
            expect(
              entry.value,
              isNot(contains('—')),
              reason: 'em dash in $code.${entry.key}',
            );
          }
        }
      },
    );
  });
}
