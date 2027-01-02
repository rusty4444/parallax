// Widget tests for Parallax Server management: entry visibility, every screen
// rendering fake data, pagination, typed confirmation gating, self-protection,
// system-managed restrictions, error/unsupported states, and a 320dp-wide
// text-scale-2.0 overflow pass across all screens.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/app_theme.dart';
import 'package:parallax/features/server_admin/federation_screens.dart';
import 'package:parallax/features/server_admin/fetch_event_screen.dart';
import 'package:parallax/features/server_admin/media_tools_screen.dart';
import 'package:parallax/features/server_admin/registration_tokens_screen.dart';
import 'package:parallax/features/server_admin/reports_screens.dart';
import 'package:parallax/features/server_admin/room_detail_screen.dart';
import 'package:parallax/features/server_admin/room_directory_screen.dart';
import 'package:parallax/features/server_admin/rooms_list_screen.dart';
import 'package:parallax/features/server_admin/server_admin_home_screen.dart';
import 'package:parallax/features/server_admin/server_admin_models.dart';
import 'package:parallax/features/server_admin/server_ops_screens.dart';
import 'package:parallax/features/server_admin/statistics_screen.dart';
import 'package:parallax/features/server_admin/user_create_screen.dart';
import 'package:parallax/features/server_admin/user_csv_import_screen.dart';
import 'package:parallax/features/server_admin/user_detail_screen.dart';
import 'package:parallax/features/server_admin/users_list_screen.dart';
import 'package:parallax/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'server_admin_fakes.dart';

void main() {
  late FakeServerAdminBackend backend;
  final palette = paletteFor(VisualTheme.parallax);

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    backend = FakeServerAdminBackend();
  });

  Widget wrap(Widget child, {double textScale = 1.0}) => MaterialApp(
    theme: themeFor(VisualTheme.parallax),
    builder: (context, appChild) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: appChild!,
    ),
    home: child,
  );

  group('Settings entry point', () {
    testWidgets('hidden for non-admin, shown for admin and opens home screen', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      backend.adminFlag = false;
      await tester.pumpWidget(
        wrap(
          SettingsScreen(
            backend: backend,
            palette: palette,
            style: VisualTheme.parallax,
            onThemeChanged: (_) {},
            setSecureWindow: (_) async {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('settings.serverAdmin')), findsNothing);

      backend.adminFlag = true;
      await tester.pumpWidget(
        wrap(
          SettingsScreen(
            key: const ValueKey('admin-settings'),
            backend: backend,
            palette: palette,
            style: VisualTheme.parallax,
            onThemeChanged: (_) {},
            setSecureWindow: (_) async {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      final row = find.byKey(const ValueKey('settings.serverAdmin'));
      expect(row, findsOneWidget);
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(find.text('example.org'), findsOneWidget);
      expect(find.textContaining('Synapse 1.151.0'), findsOneWidget);
    });
  });

  group('Home and section rendering', () {
    testWidgets('every section opens from home and renders fake data', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        wrap(
          ServerAdminHomeScreen(
            backend: backend,
            palette: palette,
            setSecureWindow: (_) async {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      Future<void> openAndVerify(String keyName, String expectedText) async {
        final tile = find.byKey(ValueKey(keyName));
        await tester.scrollUntilVisible(
          tile,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(tile);
        await tester.pumpAndSettle();
        expect(find.textContaining(expectedText), findsWidgets);
        await tester.tap(find.byTooltip('Back').last);
        await tester.pumpAndSettle();
      }

      await openAndVerify('serverAdmin.users', 'Alice Example');
      await openAndVerify('serverAdmin.rooms', 'General Lobby');
      await openAndVerify('serverAdmin.roomDirectory', 'General Lobby');
      await openAndVerify('serverAdmin.fetchEvent', 'Event ID');
      await openAndVerify('serverAdmin.eventReports', '#101');
      await openAndVerify('serverAdmin.userReports', '#202');
      await openAndVerify('serverAdmin.registrationTokens', 'INVITE-2026');
      await openAndVerify('serverAdmin.serverNotices', 'Send notice');
      await openAndVerify('serverAdmin.mediaTools', 'Look up media');
      await openAndVerify('serverAdmin.statistics', 'Alice Example');
      await openAndVerify('serverAdmin.federation', 'remote.example.org');
      await openAndVerify('serverAdmin.scheduledTasks', 'purge_history');
      await openAndVerify(
        'serverAdmin.clientConfig',
        'Return soft-failed events',
      );
    });
  });

  group(
    'Pagination, safety gates, self-protection, managed users and errors',
    () {
      testWidgets('user list paginates via Load more', (tester) async {
        backend.paginateUsers = true;
        await tester.pumpWidget(
          wrap(
            UsersListScreen(backend: backend, api: backend, palette: palette),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Alice Example'), findsOneWidget);
        expect(find.text('Carol PageTwo'), findsNothing);

        final loadMore = find.widgetWithText(OutlinedButton, 'Load more');
        await tester.scrollUntilVisible(
          loadMore,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(loadMore);
        await tester.pumpAndSettle();
        expect(find.text('Carol PageTwo'), findsOneWidget);
      });

      testWidgets('typed confirmation gates irreversible erase user action', (
        tester,
      ) async {
        await tester.pumpWidget(
          wrap(
            UserDetailScreen(
              backend: backend,
              api: backend,
              palette: palette,
              userId: aliceUserId,
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Security'));
        await tester.pumpAndSettle();

        final eraseTile = find.text('Erase account');
        await tester.scrollUntilVisible(
          eraseTile,
          250,
          scrollable: find.byType(Scrollable).last,
        );
        await tester.tap(eraseTile);
        await tester.pumpAndSettle();

        final confirmBtn = find.widgetWithText(FilledButton, 'Erase user');
        expect(tester.widget<FilledButton>(confirmBtn).onPressed, isNull);

        await tester.enterText(find.byType(TextField).last, 'wrong');
        await tester.pump();
        expect(tester.widget<FilledButton>(confirmBtn).onPressed, isNull);

        await tester.enterText(find.byType(TextField).last, 'alice');
        await tester.pump();
        expect(tester.widget<FilledButton>(confirmBtn).onPressed, isNotNull);

        await tester.tap(confirmBtn);
        await tester.pumpAndSettle();
        expect(backend.calls, contains('deactivate:$aliceUserId:true'));
      });

      testWidgets(
        'self-protection disables destructive controls on own account',
        (tester) async {
          await tester.pumpWidget(
            wrap(
              UserDetailScreen(
                backend: backend,
                api: backend,
                palette: palette,
                userId: adminUserId,
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(find.text('Your own administrator account'), findsOneWidget);

          final adminSwitch = find.widgetWithText(
            SwitchListTile,
            'Server administrator',
          );
          await tester.scrollUntilVisible(
            adminSwitch,
            200,
            scrollable: find.byType(Scrollable).last,
          );
          expect(tester.widget<SwitchListTile>(adminSwitch).onChanged, isNull);
        },
      );

      testWidgets('system-managed user disables admin/destructive actions', (
        tester,
      ) async {
        await tester.pumpWidget(
          wrap(
            UserDetailScreen(
              backend: backend,
              api: backend,
              palette: palette,
              userId: bridgeUserId,
              managedMatcher: backend.managedMatcher,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('System-managed account'), findsOneWidget);

        final adminSwitch = find.widgetWithText(
          SwitchListTile,
          'Server administrator',
        );
        await tester.scrollUntilVisible(
          adminSwitch,
          200,
          scrollable: find.byType(Scrollable).last,
        );
        expect(tester.widget<SwitchListTile>(adminSwitch).onChanged, isNull);
      });

      testWidgets('error and unsupported states display clear messages', (
        tester,
      ) async {
        backend.nextError = const ServerAdminException(
          statusCode: 403,
          errcode: 'M_FORBIDDEN',
          error: 'You are not a server admin',
        );
        await tester.pumpWidget(
          wrap(
            RoomsListScreen(backend: backend, api: backend, palette: palette),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Not a server administrator'), findsOneWidget);
        expect(
          find.text('M_FORBIDDEN: You are not a server admin'),
          findsOneWidget,
        );

        backend.nextError = const ServerAdminException(
          statusCode: 404,
          errcode: 'M_UNRECOGNIZED',
          error: 'Not supported',
        );
        await tester.pumpWidget(
          wrap(
            ScheduledTasksScreen(
              key: const ValueKey('unsupported-tasks'),
              api: backend,
              palette: palette,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Not supported by this server'), findsOneWidget);
      });

      testWidgets('CSV import parses, previews, and runs dry-run simulation', (
        tester,
      ) async {
        await tester.pumpWidget(
          wrap(
            UserCsvImportScreen(
              api: backend,
              palette: palette,
              pickCsvFile: () async => (
                name: 'users.csv',
                content:
                    'id,displayname,admin\n'
                    'newuser,New User,false\n'
                    'alice,Existing Alice,false\n',
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Choose CSV file'));
        await tester.pumpAndSettle();
        expect(find.textContaining('Rows with ID: 2'), findsOneWidget);

        final runBtn = find.widgetWithText(
          FilledButton,
          'Run dry-run simulation',
        );
        await tester.ensureVisible(runBtn);
        await tester.pumpAndSettle();
        await tester.tap(runBtn);
        await tester.pumpAndSettle();
        expect(find.textContaining('already exists'), findsWidgets);
      });
    },
  );

  group('Narrow-screen overflow pass (320dp wide, text scale 2.0)', () {
    testWidgets('every screen lays out without overflow exceptions', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final screens = <(String, Widget)>[
        (
          'Home',
          ServerAdminHomeScreen(
            backend: backend,
            palette: palette,
            setSecureWindow: (_) async {},
          ),
        ),
        (
          'UsersList',
          UsersListScreen(backend: backend, api: backend, palette: palette),
        ),
        ('UserCreate', UserCreateScreen(api: backend, palette: palette)),
        (
          'UserDetail',
          UserDetailScreen(
            backend: backend,
            api: backend,
            palette: palette,
            userId: aliceUserId,
            managedMatcher: backend.managedMatcher,
            setSecureWindow: (_) async {},
          ),
        ),
        ('UserCsvImport', UserCsvImportScreen(api: backend, palette: palette)),
        (
          'RoomsList',
          RoomsListScreen(backend: backend, api: backend, palette: palette),
        ),
        (
          'RoomDetail',
          RoomDetailScreen(
            backend: backend,
            api: backend,
            palette: palette,
            roomId: sampleRoomId,
          ),
        ),
        (
          'SpaceDetail',
          RoomDetailScreen(
            backend: backend,
            api: backend,
            palette: palette,
            roomId: sampleSpaceId,
          ),
        ),
        (
          'RoomDirectory',
          RoomDirectoryScreen(backend: backend, api: backend, palette: palette),
        ),
        (
          'FetchEvent',
          FetchEventScreen(
            backend: backend,
            api: backend,
            palette: palette,
            initialEventId: sampleEventId,
          ),
        ),
        (
          'EventReports',
          EventReportsScreen(backend: backend, api: backend, palette: palette),
        ),
        (
          'EventReportDetail',
          EventReportDetailScreen(
            backend: backend,
            api: backend,
            palette: palette,
            reportId: 101,
          ),
        ),
        (
          'UserReports',
          UserReportsScreen(backend: backend, api: backend, palette: palette),
        ),
        (
          'UserReportDetail',
          UserReportDetailScreen(
            backend: backend,
            api: backend,
            palette: palette,
            reportId: 202,
          ),
        ),
        (
          'RegistrationTokens',
          RegistrationTokensScreen(api: backend, palette: palette),
        ),
        ('MediaTools', MediaToolsScreen(api: backend, palette: palette)),
        (
          'Statistics',
          StatisticsScreen(backend: backend, api: backend, palette: palette),
        ),
        (
          'Federation',
          FederationDestinationsScreen(
            backend: backend,
            api: backend,
            palette: palette,
          ),
        ),
        (
          'FederationDetail',
          FederationDestinationDetailScreen(
            backend: backend,
            api: backend,
            palette: palette,
            destination: 'remote.example.org',
          ),
        ),
        (
          'ScheduledTasks',
          ScheduledTasksScreen(api: backend, palette: palette),
        ),
        ('ServerNotices', ServerNoticesScreen(api: backend, palette: palette)),
        (
          'AdminClientConfig',
          AdminClientConfigScreen(api: backend, palette: palette),
        ),
      ];

      for (final (name, screen) in screens) {
        final errors = <String>[];
        final oldHandler = FlutterError.onError;
        FlutterError.onError = (details) {
          errors.add(details.exceptionAsString());
        };
        try {
          await tester.pumpWidget(
            wrap(
              KeyedSubtree(key: ValueKey('narrow-$name'), child: screen),
              textScale: 2.0,
            ),
          );
          await tester.pumpAndSettle();
        } finally {
          FlutterError.onError = oldHandler;
        }
        expect(
          errors,
          isEmpty,
          reason:
              'Layout overflow or FlutterError on $name at 320dp / 2.0x: $errors',
        );
      }
    });
  });
}
