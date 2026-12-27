import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/app_theme.dart';
import 'package:parallax/chat_backend.dart';
import 'package:parallax/features/call/active_call.dart';
import 'package:parallax/features/jitsi/jitsi_banner.dart';
import 'package:parallax/features/jitsi/jitsi_call_screen.dart';
import 'package:parallax/features/jitsi/jitsi_features.dart';
import 'package:parallax/features/jitsi/jitsi_hooks.dart';
import 'package:parallax/features/jitsi/jitsi_join.dart';
import 'package:parallax/features/jitsi/jitsi_trust_store.dart';
import 'package:parallax/features/jitsi/jitsi_web_host.dart';
import 'package:parallax/features/jitsi/jitsi_widget.dart';
import 'package:parallax/features/widgets_host/room_widgets_screen.dart';
import 'package:parallax/features/widgets_host/widgets_host.dart';
import 'package:parallax/hooks/registry.dart';
import 'package:parallax/l10n/app_localizations.dart';
import 'package:parallax/platform_permissions.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _testRoom = '!room:example.org';
const _testUser = '@alice:example.org';
final _palette = paletteFor(VisualTheme.parallax);

class _FakeJitsiBackend extends ChatBackend
    implements JitsiFeatures, WidgetsFeatures {
  String? identity = _testUser;
  SessionStatus status = SessionStatus.ready;
  List<JitsiWidget> calls = const [];
  List<MatrixWidget> widgets = const [];
  bool joinAllowed = true;
  String displayName = 'Alice';
  final changes = StreamController<String>.broadcast();
  final removedWidgets = <(String, String, String)>[];

  @override
  String? get userId => identity;

  @override
  SessionStatus get connection => status;

  @override
  List<JitsiWidget> roomJitsiCalls(String roomId) =>
      roomId == _testRoom ? calls : const [];

  @override
  Stream<String> get jitsiChanges => changes.stream;

  @override
  bool canJoinJitsiCall(String roomId) => joinAllowed;

  @override
  String displayNameForRoom(String roomId) => displayName;

  @override
  List<MatrixWidget> roomWidgets(String roomId) =>
      roomId == _testRoom ? widgets : const [];

  @override
  List<MatrixWidget> personalWidgets() => personal;

  List<MatrixWidget> personal = const [];

  @override
  Future<void> addRoomWidget(
    String roomId, {
    required String id,
    required String name,
    required Uri url,
    String type = 'custom',
  }) async {}

  @override
  Future<void> removeRoomWidget(
    String roomId,
    String id, {
    String stateType = MatrixWidget.roomStateType,
  }) async {
    removedWidgets.add((roomId, id, stateType));
  }

  @override
  Future<void> addPersonalWidget({
    required String id,
    required String name,
    required Uri url,
    String type = 'custom',
  }) async {}

  @override
  Future<void> removePersonalWidget(String id) async {}

  void signOut() {
    identity = null;
    status = SessionStatus.signedOut;
    notifyListeners();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PlainBackend extends ChatBackend {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakePermissions extends PlatformPermissions {
  const _FakePermissions({this.microphone = true, this.camera = true});
  final bool microphone;
  final bool camera;

  @override
  Future<Map<String, bool>> request(List<String> permissions) async => {
    for (final p in permissions)
      p: p == PlatformPermissions.microphone ? microphone : camera,
  };
}

class _FakeKeepAwake implements JitsiKeepAwake {
  final values = <bool>[];
  @override
  Future<void> set(bool enabled) async => values.add(enabled);
}

class _FakeJitsiWebHost implements JitsiWebHost {
  _FakeJitsiWebHost({
    required this.page,
    required this.allowedDomain,
    required this.allowCamera,
    required this.allowMicrophone,
    required this.onLoadError,
    required this.onPageFinished,
    required this.onHangup,
  });

  final Uri page;
  final String allowedDomain;
  final bool allowCamera;
  final bool allowMicrophone;
  final void Function(String) onLoadError;
  final void Function() onPageFinished;
  final void Function() onHangup;
  final loads = <Uri>[];
  bool disposed = false;

  @override
  Widget build(BuildContext context) =>
      const ColoredBox(color: Colors.black, child: Text('jitsi-webview'));

  @override
  Future<void> load(Uri url) async => loads.add(url);

  @override
  void dispose() => disposed = true;
}

const _localizationsDelegates = <LocalizationsDelegate<dynamic>>[
  ParallaxLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

Widget _app(Widget child, {Locale locale = const Locale('en')}) => MaterialApp(
  locale: locale,
  supportedLocales: ParallaxLocalizations.supportedLocales,
  localizationsDelegates: _localizationsDelegates,
  theme: themeFor(VisualTheme.parallax),
  home: Scaffold(body: Center(child: child)),
);

const _videoWidget = JitsiWidget(
  id: 'j1',
  name: 'Team Sync',
  domain: 'meet.jit.si',
  conferenceId: 'TeamSync42',
);

const _audioWidget = JitsiWidget(
  id: 'j2',
  name: 'Voice Lounge',
  domain: 'jitsi.example.org',
  conferenceId: 'Lounge1',
  isAudioOnly: true,
);

const _jwtWidget = JitsiWidget(
  id: 'j3',
  name: 'Private Conf',
  domain: 'secure.example.org',
  conferenceId: 'Private99',
  auth: 'openidtoken-jwt',
);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    JitsiTrustStore.instance.resetCache();
  });

  tearDown(() {
    ActiveCall.roomId.value = null;
  });

  group('Jitsi room banner and hooks', () {
    testWidgets('banner shows only when active Jitsi widget exists', (
      tester,
    ) async {
      final backend = _FakeJitsiBackend();
      await tester.pumpWidget(
        _app(
          JitsiCallBanner(
            features: backend,
            backend: backend,
            roomId: _testRoom,
            palette: _palette,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Join Jitsi call'), findsNothing);

      backend.calls = const [_videoWidget];
      backend.changes
        ..add('!other:example.org')
        ..add(_testRoom);
      await tester.pumpAndSettle();
      expect(find.text('Join Jitsi call'), findsOneWidget);
      expect(find.text('Video call on meet.jit.si'), findsOneWidget);
      expect(find.text('Join'), findsOneWidget);

      backend.calls = const [_audioWidget];
      backend.changes.add(_testRoom);
      await tester.pumpAndSettle();
      expect(find.text('Voice call on jitsi.example.org'), findsOneWidget);

      backend.calls = const [];
      backend.changes.add(_testRoom);
      await tester.pumpAndSettle();
      expect(find.text('Join Jitsi call'), findsNothing);
    });

    testWidgets('banner displays JWT sign-in notice and Open in browser', (
      tester,
    ) async {
      final backend = _FakeJitsiBackend()..calls = const [_jwtWidget];
      await tester.pumpWidget(
        _app(
          JitsiCallBanner(
            features: backend,
            backend: backend,
            roomId: _testRoom,
            palette: _palette,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Jitsi call'), findsOneWidget);
      expect(
        find.textContaining('needs sign-in that Parallax does not support yet'),
        findsOneWidget,
      );
      expect(find.text('Open in browser'), findsOneWidget);
    });

    testWidgets('banner is registered in roomBannersFor and respects invite', (
      tester,
    ) async {
      late BuildContext context;
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (c) {
              context = c;
              return const SizedBox();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        jitsiRoomBanners(
          context,
          RoomHookContext(
            backend: _PlainBackend(),
            roomId: _testRoom,
            palette: _palette,
          ),
        ),
        isEmpty,
      );

      final backend = _FakeJitsiBackend()..calls = const [_videoWidget];
      expect(
        roomBannersFor(
          context,
          RoomHookContext(
            backend: backend,
            roomId: _testRoom,
            palette: _palette,
            room: const ChatRoom(
              id: _testRoom,
              name: 'Invited',
              preview: '',
              lastActivity: null,
              invited: true,
            ),
          ),
        ).whereType<JitsiCallBanner>(),
        isEmpty,
      );

      expect(
        roomBannersFor(
          context,
          RoomHookContext(
            backend: backend,
            roomId: _testRoom,
            palette: _palette,
          ),
        ).whereType<JitsiCallBanner>(),
        hasLength(1),
      );
    });

    testWidgets('banner localises strings with ParallaxLocalizations', (
      tester,
    ) async {
      final backend = _FakeJitsiBackend()..calls = const [_videoWidget];
      await tester.pumpWidget(
        _app(
          JitsiCallBanner(
            features: backend,
            backend: backend,
            roomId: _testRoom,
            palette: _palette,
          ),
          locale: const Locale('es'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Unirse a llamada de Jitsi'), findsOneWidget);
      expect(find.text('Videollamada en meet.jit.si'), findsOneWidget);
    });
  });

  group('First-join domain confirmation and JWT fallback', () {
    _FakeJitsiWebHost? host;
    JitsiWebHost factory({
      required Uri page,
      required String allowedDomain,
      required Color background,
      required bool allowCamera,
      required bool allowMicrophone,
      required void Function(String) onLoadError,
      required void Function() onPageFinished,
      required void Function() onHangup,
    }) => host = _FakeJitsiWebHost(
      page: page,
      allowedDomain: allowedDomain,
      allowCamera: allowCamera,
      allowMicrophone: allowMicrophone,
      onLoadError: onLoadError,
      onPageFinished: onPageFinished,
      onHangup: onHangup,
    );

    setUp(() => host = null);

    testWidgets(
      'confirms on first join per domain and remembers confirmation',
      (tester) async {
        final backend = _FakeJitsiBackend();
        final trustStore = JitsiTrustStore();

        await tester.pumpWidget(
          MaterialApp(
            supportedLocales: ParallaxLocalizations.supportedLocales,
            localizationsDelegates: _localizationsDelegates,
            theme: themeFor(VisualTheme.parallax),
            home: Builder(
              builder: (context) => Scaffold(
                body: Column(
                  children: [
                    TextButton(
                      onPressed: () => openJitsiCall(
                        context,
                        backend: backend,
                        roomId: _testRoom,
                        jitsi: _videoWidget,
                        palette: _palette,
                        trustStore: trustStore,
                        permissions: const _FakePermissions(),
                        webHostFactory: factory,
                        keepAwake: _FakeKeepAwake(),
                      ),
                      child: const Text('join'),
                    ),
                    TextButton(
                      onPressed: () => openJitsiCall(
                        context,
                        backend: backend,
                        roomId: _testRoom,
                        jitsi: _audioWidget,
                        palette: _palette,
                        trustStore: trustStore,
                        permissions: const _FakePermissions(),
                        webHostFactory: factory,
                        keepAwake: _FakeKeepAwake(),
                      ),
                      child: const Text('join-other-domain'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // First join: Cancel does not trust domain or open WebView.
        await tester.tap(find.text('join'));
        await tester.pumpAndSettle();
        expect(find.text('Join call on meet.jit.si?'), findsOneWidget);
        expect(find.textContaining('meet.jit.si'), findsWidgets);
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        expect(host, isNull);
        expect(await trustStore.isTrusted('meet.jit.si'), isFalse);

        // First join: Confirm trusts domain and opens WebView.
        await tester.tap(find.text('join'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('jitsi-domain-confirm')));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));
        expect(host, isNotNull);
        expect(await trustStore.isTrusted('meet.jit.si'), isTrue);

        host!.onPageFinished();
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('jitsi-hang-up')));
        await tester.pumpAndSettle();

        // Second join on same domain skips the confirmation dialog.
        host = null;
        await tester.tap(find.text('join'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));
        expect(find.text('Join call on meet.jit.si?'), findsNothing);
        expect(host, isNotNull);
        host!.onPageFinished();
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('jitsi-hang-up')));
        await tester.pumpAndSettle();

        // First join on a different domain still prompts with that domain name.
        host = null;
        await tester.tap(find.text('join-other-domain'));
        await tester.pumpAndSettle();
        expect(find.text('Join call on jitsi.example.org?'), findsOneWidget);
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        expect(host, isNull);
      },
    );

    testWidgets('JWT widget offers Open in browser without opening WebView', (
      tester,
    ) async {
      final backend = _FakeJitsiBackend();
      final launched = <Uri>[];

      await tester.pumpWidget(
        MaterialApp(
          supportedLocales: ParallaxLocalizations.supportedLocales,
          localizationsDelegates: _localizationsDelegates,
          theme: themeFor(VisualTheme.parallax),
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => openJitsiCall(
                  context,
                  backend: backend,
                  roomId: _testRoom,
                  jitsi: _jwtWidget,
                  palette: _palette,
                  externalLauncher: (uri) async {
                    launched.add(uri);
                    return true;
                  },
                  permissions: const _FakePermissions(),
                  webHostFactory: factory,
                ),
                child: const Text('join-jwt'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('join-jwt'));
      await tester.pumpAndSettle();
      expect(find.text('Sign-in needed'), findsOneWidget);
      expect(
        find.textContaining('needs sign-in that Parallax does not support yet'),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('jitsi-jwt-open-browser')));
      await tester.pumpAndSettle();
      expect(host, isNull);
      expect(launched.single.host, 'secure.example.org');
      expect(launched.single.path, '/Private99');
    });
  });

  group('JitsiCallScreen lifecycle and fallback', () {
    _FakeJitsiWebHost? host;
    JitsiWebHost factory({
      required Uri page,
      required String allowedDomain,
      required Color background,
      required bool allowCamera,
      required bool allowMicrophone,
      required void Function(String) onLoadError,
      required void Function() onPageFinished,
      required void Function() onHangup,
    }) => host = _FakeJitsiWebHost(
      page: page,
      allowedDomain: allowedDomain,
      allowCamera: allowCamera,
      allowMicrophone: allowMicrophone,
      onLoadError: onLoadError,
      onPageFinished: onPageFinished,
      onHangup: onHangup,
    );

    setUp(() => host = null);

    Future<void> openScreen(
      WidgetTester tester,
      _FakeJitsiBackend backend, {
      JitsiWidget jitsi = _videoWidget,
      _FakePermissions permissions = const _FakePermissions(),
      _FakeKeepAwake? keepAwake,
      JitsiExternalLauncher? externalLauncher,
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          supportedLocales: ParallaxLocalizations.supportedLocales,
          localizationsDelegates: _localizationsDelegates,
          theme: themeFor(VisualTheme.parallax),
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => JitsiCallScreen(
                      backend: backend,
                      roomId: _testRoom,
                      jitsi: jitsi,
                      palette: _palette,
                      features: backend,
                      permissions: permissions,
                      webHostFactory: factory,
                      keepAwake: keepAwake ?? _FakeKeepAwake(),
                      externalLauncher: externalLauncher ?? (_) async => true,
                    ),
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
    }

    testWidgets('refuses to start without microphone permission', (
      tester,
    ) async {
      final backend = _FakeJitsiBackend();
      await openScreen(
        tester,
        backend,
        permissions: const _FakePermissions(microphone: false),
      );
      expect(find.text('Call unavailable'), findsOneWidget);
      expect(find.textContaining('microphone access'), findsOneWidget);
      expect(host, isNull);
    });

    testWidgets(
      'keeps screen awake, loads conference URL, cleans up on hangup',
      (tester) async {
        final backend = _FakeJitsiBackend();
        final keepAwake = _FakeKeepAwake();
        await openScreen(
          tester,
          backend,
          permissions: const _FakePermissions(camera: false),
          keepAwake: keepAwake,
        );

        expect(keepAwake.values, [true]);
        expect(ActiveCall.roomId.value, _testRoom);
        final web = host!;
        expect(web.allowMicrophone, isTrue);
        expect(web.allowCamera, isFalse);
        expect(web.loads.single.host, 'meet.jit.si');
        expect(web.loads.single.path, '/TeamSync42');
        expect(
          jitsiFragmentParams(web.loads.single)['config.startWithVideoMuted'],
          'true',
        );
        expect(find.textContaining('Camera access is off'), findsOneWidget);

        web.onPageFinished();
        await tester.pump();
        expect(find.text('jitsi-webview'), findsOneWidget);

        // Jitsi hang-up redirect closes cleanly.
        web.onHangup();
        await tester.pumpAndSettle();
        expect(find.text('open'), findsOneWidget);
        expect(web.disposed, isTrue);
        expect(ActiveCall.inCall, isFalse);
        expect(keepAwake.values, [true, false]);
      },
    );

    testWidgets('offers Open in browser fallback when WebView fails to load', (
      tester,
    ) async {
      final backend = _FakeJitsiBackend();
      final launched = <Uri>[];
      await openScreen(
        tester,
        backend,
        externalLauncher: (uri) async {
          launched.add(uri);
          return true;
        },
      );

      host!.onLoadError('blocked');
      await tester.pump();
      expect(find.text('Call unavailable'), findsOneWidget);
      expect(find.text('Open in browser'), findsOneWidget);
      expect(host!.disposed, isTrue);

      await tester.tap(find.byKey(const ValueKey('jitsi-error-open-browser')));
      await tester.pumpAndSettle();
      expect(launched.single.host, 'meet.jit.si');
      expect(find.text('open'), findsOneWidget);
    });

    testWidgets('signing out disposes WebView and closes call', (tester) async {
      final backend = _FakeJitsiBackend();
      await openScreen(tester, backend);
      expect(host, isNotNull);
      backend.signOut();
      await tester.pumpAndSettle();
      expect(host!.disposed, isTrue);
      expect(find.text('open'), findsOneWidget);
    });

    testWidgets('back prompts to leave when active and cleans up on Leave', (
      tester,
    ) async {
      final backend = _FakeJitsiBackend();
      final keepAwake = _FakeKeepAwake();
      await openScreen(tester, backend, keepAwake: keepAwake);
      host!.onPageFinished();
      await tester.pump();

      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      unawaited(navigator.maybePop());
      await tester.pumpAndSettle();
      expect(find.text('Leave the call?'), findsOneWidget);

      await tester.tap(find.text('Stay'));
      await tester.pumpAndSettle();
      expect(host!.disposed, isFalse);
      expect(find.text('jitsi-webview'), findsOneWidget);

      unawaited(navigator.maybePop());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Leave'));
      await tester.pumpAndSettle();
      expect(host!.disposed, isTrue);
      expect(ActiveCall.inCall, isFalse);
      expect(keepAwake.values, [true, false]);
      expect(find.text('open'), findsOneWidget);
    });

    testWidgets('room change disposes WebView and closes call', (tester) async {
      final backend = _FakeJitsiBackend();
      final roomId = ValueNotifier<String>(_testRoom);
      await tester.pumpWidget(
        MaterialApp(
          supportedLocales: ParallaxLocalizations.supportedLocales,
          localizationsDelegates: _localizationsDelegates,
          theme: themeFor(VisualTheme.parallax),
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ValueListenableBuilder<String>(
                      valueListenable: roomId,
                      builder: (_, id, _) => JitsiCallScreen(
                        backend: backend,
                        roomId: id,
                        jitsi: _videoWidget,
                        palette: _palette,
                        features: backend,
                        permissions: const _FakePermissions(),
                        webHostFactory: factory,
                        keepAwake: _FakeKeepAwake(),
                      ),
                    ),
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      expect(host, isNotNull);

      roomId.value = '!other:example.org';
      await tester.pumpAndSettle();
      expect(host!.disposed, isTrue);
      expect(ActiveCall.inCall, isFalse);
      expect(find.text('open'), findsOneWidget);
    });

    testWidgets('Spanish room shows Jitsi and personal widget subtitles', (
      tester,
    ) async {
      final backend = _FakeJitsiBackend()
        ..widgets = [
          MatrixWidget(
            id: 'conference',
            name: 'Team Sync',
            url: _videoWidget.conferenceBaseUrl,
            type: 'jitsi',
            data: const {'domain': 'meet.jit.si', 'conferenceId': 'TeamSync42'},
          ),
        ]
        ..personal = [
          MatrixWidget(
            id: 'mine',
            name: 'Calendar',
            url: Uri.parse('https://calendar.example.org'),
            type: 'custom',
            personal: true,
          ),
        ];
      await tester.pumpWidget(
        _app(
          RoomWidgetsScreen(
            backend: backend,
            roomId: _testRoom,
            roomName: 'General',
            palette: _palette,
            features: backend,
          ),
          locale: const Locale('es'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Videollamada de Jitsi en meet.jit.si'), findsOneWidget);
      expect(find.text('calendar.example.org · solo para mí'), findsOneWidget);
    });

    testWidgets('RoomWidgetsScreen lists Jitsi widget and joins on tap', (
      tester,
    ) async {
      final backend = _FakeJitsiBackend()
        ..widgets = [
          MatrixWidget(
            id: 'j1',
            name: 'Team Sync',
            url: _videoWidget.conferenceBaseUrl,
            type: 'jitsi',
            stateType: MatrixWidget.newStateType,
            data: const {'domain': 'meet.jit.si', 'conferenceId': 'TeamSync42'},
          ),
        ];

      await tester.pumpWidget(
        _app(
          RoomWidgetsScreen(
            backend: backend,
            roomId: _testRoom,
            roomName: 'General',
            palette: _palette,
            features: backend,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Team Sync'), findsOneWidget);
      expect(find.text('Jitsi video call on meet.jit.si'), findsOneWidget);
      await tester.tap(find.text('Team Sync'));
      await tester.pumpAndSettle();
      // Opens the Jitsi domain confirmation dialog, not generic WidgetWebViewScreen.
      expect(find.text('Join call on meet.jit.si?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('widget-remove-j1')));
      await tester.pump();
      expect(backend.removedWidgets, [
        (_testRoom, 'j1', MatrixWidget.newStateType),
      ]);
    });
  });
}
