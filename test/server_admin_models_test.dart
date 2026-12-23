import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/features/server_admin/server_admin_csv.dart';
import 'package:parallax/features/server_admin/server_admin_models.dart';

void main() {
  group('Lenient model parsing', () {
    test('AdminUser handles missing, extra, and wrong-typed fields', () {
      final user = AdminUser.fromJson({
        'name': '@alice:example.org',
        'displayname': 42, // wrong type -> null
        'is_guest': 1,
        'admin': 'true',
        'deactivated': 0,
        'erased': 'false',
        'shadow_banned': 1,
        'locked': true,
        'suspended': '1',
        'creation_ts': 1700000000, // seconds -> ms
        'last_seen_ts': 1700000123456, // ms stays ms
        'threepids': [
          {
            'medium': 'email',
            'address': 'alice@example.org',
            'added_at': 1700000000,
          },
          'not-a-map',
        ],
        'external_ids': [
          {'auth_provider': 'oidc', 'external_id': 'ext-1'},
        ],
        'custom_future_field': {'nested': true},
      });

      expect(user.name, '@alice:example.org');
      expect(user.displayname, isNull);
      expect(user.displayLabel, 'alice');
      expect(user.isGuest, isTrue);
      expect(user.admin, isTrue);
      expect(user.deactivated, isFalse);
      expect(user.erased, isFalse);
      expect(user.shadowBanned, isTrue);
      expect(user.locked, isTrue);
      expect(user.suspended, isTrue);
      expect(user.creationTsMs, 1700000000000);
      expect(user.lastSeenTsMs, 1700000123456);
      expect(user.threepids.length, 2);
      expect(user.threepids.first.medium, 'email');
      expect(user.threepids.first.addedAt, 1700000000000);
      expect(user.externalIds.single.authProvider, 'oidc');
      expect(user.unknownFields, {
        'custom_future_field': {'nested': true},
      });
    });

    test('models never throw on null, primitive, or empty JSON', () {
      expect(() => ServerVersion.fromJson(null), returnsNormally);
      expect(() => AdminUser.fromJson('bad'), returnsNormally);
      expect(() => UserListPage.fromJson(123), returnsNormally);
      expect(() => UserWhois.fromJson(null), returnsNormally);
      expect(() => AdminDevice.fromJson([]), returnsNormally);
      expect(() => UserMediaPage.fromJson({}), returnsNormally);
      expect(() => AdminPusher.fromJson({'data': 'bad'}), returnsNormally);
      expect(
        () => UserRateLimit.fromJson({'messages_per_second': 'x'}),
        returnsNormally,
      );
      expect(() => UserAccountData.fromJson({}), returnsNormally);
      expect(() => AdminRoom.fromJson({'version': 11}), returnsNormally);
      expect(AdminRoom.fromJson({'version': 11}).version, '11');
      expect(() => RoomListPage.fromJson(null), returnsNormally);
      expect(() => RoomEventRecord.fromJson(null), returnsNormally);
      expect(() => RoomMessagesPage.fromJson({}), returnsNormally);
      expect(() => EventContextResult.fromJson({}), returnsNormally);
      expect(() => RoomHierarchyPage.fromJson({}), returnsNormally);
      expect(() => RoomMediaList.fromJson({}), returnsNormally);
      expect(() => ForwardExtremitiesResult.fromJson({}), returnsNormally);
      expect(() => RoomDeleteStatus.fromJson('d1', null), returnsNormally);
      expect(() => PurgeHistoryStatus.fromJson('p1', null), returnsNormally);
      expect(() => PublicRoomsPage.fromJson({}), returnsNormally);
      expect(() => EventReportsPage.fromJson({}), returnsNormally);
      expect(() => UserReportsPage.fromJson({}), returnsNormally);
      expect(() => RegistrationToken.fromJson({}), returnsNormally);
      expect(() => MediaInfo.fromJson({}), returnsNormally);
      expect(() => DeleteMediaResult.fromJson({}), returnsNormally);
      expect(() => UserMediaStatsPage.fromJson({}), returnsNormally);
      expect(() => DatabaseRoomStatistic.fromJson({}), returnsNormally);
      expect(() => FederationDestinationsPage.fromJson({}), returnsNormally);
      expect(() => DestinationRoomsPage.fromJson({}), returnsNormally);
      expect(() => ScheduledTask.fromJson({'id': 42}), returnsNormally);
      expect(ScheduledTask.fromJson({'id': 42}).id, '42');
    });

    test('AdminClientConfig preserves unknown keys on round-trip', () {
      final config = AdminClientConfig.fromJson({
        'return_soft_failed_events': true,
        'return_policy_server_spammy_events': false,
        'future_flag': 'keep-me',
        'nested': {'a': 1},
      });
      final updated = config.copyWith(returnPolicyServerSpammyEvents: true);
      expect(updated.toJson(), {
        'future_flag': 'keep-me',
        'nested': {'a': 1},
        'return_soft_failed_events': true,
        'return_policy_server_spammy_events': true,
      });
    });

    test('SystemManagedMatcher reads ketesa and legacy well-known keys', () {
      final ketesa = SystemManagedMatcher.fromWellKnown({
        'cc.etke.ketesa': {
          'asManagedUsers': [
            r'^@telegram_[0-9]+:example\.org$',
            '[invalid-regex', // ignored safely
          ],
        },
      });
      expect(ketesa.matches('@telegram_123:example.org'), isTrue);
      expect(ketesa.matches('@alice:example.org'), isFalse);

      final legacy = SystemManagedMatcher.fromWellKnown({
        'cc.etke.synapse-admin': {
          'asManagedUsers': [r'^@bridgebot:example\.org$'],
        },
      });
      expect(legacy.matches('@bridgebot:example.org'), isTrue);
    });

    test('userRoleBadgeFor follows Ketesa priority order', () {
      expect(
        userRoleBadgeFor(
          userId: '@admin:example.org',
          currentUserId: '@admin:example.org',
          homeserverName: 'example.org',
          isAdmin: true,
          isSystemManaged: true,
        ).tooltip,
        'You (Admin)',
      );
      expect(
        userRoleBadgeFor(
          userId: '@bot:example.org',
          currentUserId: '@admin:example.org',
          homeserverName: 'example.org',
          userType: 'bot',
          isSystemManaged: true,
        ).tooltip,
        'System-managed (Bot)',
      );
      expect(
        userRoleBadgeFor(
          userId: '@remote:other.example.org',
          currentUserId: '@admin:example.org',
          homeserverName: 'example.org',
        ).kind,
        UserRoleKind.federated,
      );
      expect(
        userRoleBadgeFor(
          userId: '@help:example.org',
          currentUserId: '@admin:example.org',
          homeserverName: 'example.org',
          userType: 'support',
        ).kind,
        UserRoleKind.support,
      );
    });

    test('parseMxcOrMediaId parses full mxc, server/id, and bare id', () {
      expect(parseMxcOrMediaId('mxc://example.org/abc123'), (
        serverName: 'example.org',
        mediaId: 'abc123',
      ));
      expect(parseMxcOrMediaId('remote.example.org/xyz'), (
        serverName: 'remote.example.org',
        mediaId: 'xyz',
      ));
      expect(parseMxcOrMediaId('bareId', defaultServerName: 'example.org'), (
        serverName: 'example.org',
        mediaId: 'bareId',
      ));
      expect(parseMxcOrMediaId('mxc://example.org/'), isNull);
      expect(parseMxcOrMediaId('bareId'), isNull);
    });
  });

  group('CSV parser and user import validation', () {
    test('handles BOM, CRLF, quotes, doubled quotes, commas and newlines', () {
      const csv =
          '\uFEFFid,displayname,password,admin,threepids\r\n'
          'alice,"Alice, ""The Admin""",s3cr3t,true,"email:alice@example.org,msisdn:+61400000000"\r\n'
          'bob,"Bob\r\nLine2",,no,\r\n'
          '\r\n';
      final rows = parseCsvRows(csv);
      expect(rows.length, 3);
      expect(rows[0], ['id', 'displayname', 'password', 'admin', 'threepids']);
      expect(rows[1][1], 'Alice, "The Admin"');
      expect(rows[2][1], 'Bob\r\nLine2');

      final parsed = parseUserImportCsv(csv);
      expect(parsed.ok, isTrue);
      expect(parsed.rows.length, 2);
      expect(parsed.stats!.total, 2);
      expect(parsed.stats!.adminCount, 1);
      expect(parsed.stats!.withPassword, 1);
      expect(parsed.rows[0].threepids.length, 2);
      expect(parsed.rows[0].threepids[0].medium, 'email');
      expect(parsed.rows[0].threepids[0].address, 'alice@example.org');
      expect(parsed.rows[1].password, isNull);
      expect(parsed.rows[1].admin, isFalse);
    });

    test('rejects missing required headers, bad booleans, and bad quotes', () {
      final missingHeader = parseUserImportCsv('username,name\nalice,Alice\n');
      expect(missingHeader.ok, isFalse);
      expect(missingHeader.errors.join(' '), contains('id'));

      final badBool = parseUserImportCsv(
        'id,displayname,admin\nalice,Alice,maybe\n',
      );
      expect(badBool.ok, isFalse);
      expect(badBool.errors.single, contains('invalid boolean'));

      final unterminated = parseUserImportCsv(
        'id,displayname\nalice,"unclosed\n',
      );
      expect(unterminated.ok, isFalse);
      expect(unterminated.errors.single, contains('Malformed CSV'));

      final extraCol = parseUserImportCsv(
        'id,displayname\nalice,Alice,extra\n',
      );
      expect(extraCol.ok, isFalse);
      expect(extraCol.errors.single, contains('columns'));
    });

    test(
      'drops legacy name/is_admin columns and preserves unknown columns',
      () {
        const csv =
            ' ID , DisplayName , name , is_admin , custom_key \n'
            'alice,Alice,legacy,true,val1\n';
        final parsed = parseUserImportCsv(csv);
        expect(parsed.ok, isTrue);
        expect(parsed.rows.single.extraFields, {'custom_key': 'val1'});
      },
    );

    test('encodeCsvRows round-trips special characters', () {
      final rows = [
        ['id', 'displayname', 'password'],
        ['@alice:example.org', 'Alice, "A"\nLine2', 'p@ss,word'],
      ];
      final encoded = encodeCsvRows(rows);
      expect(parseCsvRows(encoded), rows);
    });

    test('random generators produce expected shapes', () {
      final rng = Random(42);
      expect(generateSecurePassword(length: 16, random: rng).length, 16);
      final local = generateRandomLocalpart(length: 10, random: rng);
      expect(local, startsWith('user_'));
      expect(local.length, 15);
    });
  });
}
