import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/app_theme.dart';
import 'package:parallax/features/call/active_call.dart';
import 'package:parallax/features/call/call_features.dart';
import 'package:parallax/features/call/call_integration.dart';
import 'package:parallax/features/call/call_memberships.dart';
import 'package:parallax/features/call/call_ringer.dart';
import 'package:parallax/features/call/call_screen.dart';
import 'package:parallax/features/call/call_strings.dart';
import 'package:parallax/features/call/call_web_host.dart';
import 'package:parallax/features/call/incoming_call_overlay.dart';
import 'package:parallax/features/call/matrix_call_features.dart';
import 'package:parallax/features/chat_lock/chat_lock_store.dart';
import 'package:parallax/features/notifications/background_push.dart';
import 'package:parallax/features/notifications/notification_content.dart';
import 'package:parallax/features/notifications/notification_model.dart';
import 'package:parallax/features/notifications/notification_renderer.dart';
import 'package:parallax/features/notifications/notification_store.dart';
import 'package:parallax/features/notifications/push_handoff.dart';
import 'package:parallax/features/notifications/rich_push_handler.dart';
import 'package:parallax/l10n/locale_controller.dart';
import 'package:parallax/push_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'call_test_fakes.dart';
import 'notifications_fakes.dart';

final _palette = paletteFor(VisualTheme.parallax);
const _registration = 'CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC';

class _TestRinger implements CallRinger {
  int starts = 0;
  int stops = 0;
  @override
  Future<void> start() async => starts++;
  @override
  Future<void> stop() async => stops++;
}

class _KeepAwake implements CallScreenKeepAwake {
  @override
  Future<void> set(bool enabled) async {}
}

class _BindingStore implements PushStateStore {
  _BindingStore(this.value);
  String? value;
  @override
  Future<String?> read() async => value;
  @override
  Future<void> write(String? value) async => this.value = value;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    ActiveCall.roomId.value = null;
    ActiveCall.ringingRoomId.value = null;
    CallIntegration.resetForTest();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(CallIntegration.channel, null);
  });

  group('call strings', () {
    test('covers all 10 locales without em dashes and falls back to en', () {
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
      final englishKeys = callStrings['en']!.keys.toSet();
      expect(englishKeys, isNotEmpty);
      for (final code in locales) {
        final table = callStrings[code];
        expect(table, isNotNull, reason: 'missing $code');
        expect(table!.keys.toSet(), englishKeys, reason: 'key drift in $code');
        for (final entry in table.entries) {
          expect(entry.value.trim(), isNotEmpty);
          expect(entry.value.contains('—'), isFalse);
        }
      }
      expect(callStringForCode('xx', 'answer'), 'Answer');
      expect(callStringForCode('de-DE', 'hang_up'), 'Auflegen');
      expect(nativeCallLabels('fr')['decline'], 'Refuser');
    });
  });

  group('MSC4075 m.call.notify and ringing rules', () {
    final origin = DateTime.utc(2026, 12, 27, 10);

    test('matches m.call.notify and org.matrix.msc4075.call.notify rings', () {
      for (final type in const [
        'm.call.notify',
        'org.matrix.msc4075.call.notify',
      ]) {
        expect(isRingNotificationEvent(type, {'notify_type': 'ring'}), isTrue);
        expect(
          isRingNotificationEvent(type, {'notify_type': 'notify'}),
          isFalse,
        );
        final call = incomingCallFromEvent(
          type: type,
          eventId: r'$notify1',
          senderId: '@alice:example.org',
          content: {
            'notify_type': 'ring',
            'm.call.intent': 'audio',
            'sender_ts': origin.millisecondsSinceEpoch,
          },
          originServerTs: origin,
          ownUserId: '@me:example.org',
          roomId: testRoom,
          roomIsDirect: true,
          roomJoined: true,
          roomName: 'Alice',
          now: origin.add(const Duration(seconds: 5)),
        );
        expect(call, isNotNull);
        expect(call!.audioOnly, isTrue);
        // Default lifetime is 30 seconds.
        expect(
          call.expiresAt.millisecondsSinceEpoch,
          origin.add(const Duration(seconds: 30)).millisecondsSinceEpoch,
        );
      }
    });

    test('suppresses muted rooms and marks locked rooms', () {
      final muted = incomingCallFromEvent(
        type: 'm.rtc.notification',
        eventId: r'$muted',
        senderId: '@alice:example.org',
        content: const {'notification_type': 'ring'},
        originServerTs: origin,
        ownUserId: '@me:example.org',
        roomId: testRoom,
        roomIsDirect: true,
        roomJoined: true,
        roomName: 'Alice',
        roomMuted: true,
        now: origin.add(const Duration(seconds: 2)),
      );
      expect(muted, isNull);

      final locked = incomingCallFromEvent(
        type: 'm.rtc.notification',
        eventId: r'$locked',
        senderId: '@alice:example.org',
        content: const {'notification_type': 'ring'},
        originServerTs: origin,
        ownUserId: '@me:example.org',
        roomId: testRoom,
        roomIsDirect: true,
        roomJoined: true,
        roomName: 'Alice',
        roomLocked: true,
        now: origin.add(const Duration(seconds: 2)),
      );
      expect(locked?.isLocked, isTrue);
    });

    test(
      'notification_content defaults to 30 s ring lifetime and detects mentions',
      () {
        final described = describeNotificationEvent(
          type: 'org.matrix.msc4075.call.notify',
          content: {
            'notify_type': 'ring',
            'm.call.intent': 'audio',
            'm.mentions': {
              'user_ids': ['@me:example.org'],
            },
          },
          senderName: 'Alice',
          myUserId: '@me:example.org',
          originServerTs: origin,
          now: origin.add(const Duration(seconds: 10)),
        );
        expect(described?.ringing, isTrue);
        expect(described?.audioOnly, isTrue);
        expect(described?.mentionsMe, isTrue);
        expect(
          described?.ringExpiresAt,
          origin.add(const Duration(seconds: 30)),
        );

        final expired = describeNotificationEvent(
          type: 'org.matrix.msc4075.call.notify',
          content: const {'notify_type': 'ring'},
          senderName: 'Alice',
          originServerTs: origin,
          now: origin.add(const Duration(seconds: 31)),
        );
        expect(expired?.ringing, isFalse);
        expect(expired?.text, 'Missed call');
      },
    );
  });

  group('renderCall and RichPushHandler call hooks', () {
    ResolvedPushEvent callEvent({
      bool isLocked = false,
      bool audioOnly = false,
      DateTime? expiresAt,
    }) => ResolvedPushEvent(
      roomId: testRoom,
      eventId: r'$ring',
      kind: NotifiableEventKind.call,
      roomName: 'Alice',
      isDirect: true,
      ringing: true,
      audioOnly: audioOnly,
      ringExpiresAt: expiresAt,
      isLocked: isLocked,
      line: NotificationLine(
        eventId: r'$ring',
        senderId: '@alice:example.org',
        senderName: 'Alice',
        text: 'Incoming call',
        timestamp: DateTime(2026, 12, 27, 10),
      ),
    );

    test(
      'Spanish call expiry, privacy and actions use both catalogues',
      () async {
        SharedPreferences.setMockInitialValues({});
        final controller = LocaleController.instance;
        final previous = controller.languageCode;
        addTearDown(() => controller.setLanguage(previous));
        await controller.setLanguage('es');
        final start = DateTime.utc(2026);
        NotificationEventText? describe(int seconds) =>
            describeNotificationEvent(
              type: 'm.call.notify',
              content: const {
                'notification_type': 'ring',
                'lifetime': 15000.0,
                'm.mentions': {
                  'user_ids': ['@me:example.org'],
                },
              },
              senderName: 'Alice',
              myUserId: '@me:example.org',
              originServerTs: start,
              now: start.add(Duration(seconds: seconds)),
            );
        expect(describe(14)?.mentionsMe, isTrue);
        expect(describe(14)?.text, 'Llamada entrante');
        expect(describe(15)?.text, 'Llamada perdida');
        final alert = renderCall(
          callEvent(isLocked: true, audioOnly: true),
          registrationId: _registration,
        );
        expect(alert.title, 'Chat bloqueado');
        expect(alert.body, 'Llamada de voz entrante');
        final android = alert.details.android!;
        expect(android.channelDescription, 'Llamadas entrantes');
        expect(android.actions!.map((a) => a.title), ['Rechazar', 'Responder']);
        final decline = darwinNotificationCategories
            .singleWhere((c) => c.identifier == darwinCallCategory)
            .actions
            .single;
        expect(decline.identifier, pushDeclineCallActionId);
        expect(decline.title, 'Rechazar');
      },
    );

    test('renderCall hides caller for locked chats and showContent=false', () {
      final now = DateTime(2026, 12, 27, 10, 0, 5);
      final locked = renderCall(
        callEvent(
          isLocked: true,
          audioOnly: true,
          expiresAt: now.add(const Duration(seconds: 22)),
        ),
        registrationId: _registration,
        now: now,
      );
      expect(locked.title, 'Locked chat');
      expect(locked.body, 'Incoming voice call');
      expect(locked.details.android!.visibility, NotificationVisibility.secret);
      expect(locked.details.android!.fullScreenIntent, isTrue);
      expect(locked.details.android!.ongoing, isTrue);
      expect(locked.details.android!.timeoutAfter, 22000);
      expect(locked.details.android!.actions!.map((a) => a.id), [
        pushDeclineCallActionId,
        pushAnswerCallActionId,
      ]);

      final hidden = renderCall(
        callEvent(),
        registrationId: _registration,
        showContent: false,
      );
      expect(hidden.title, 'Parallax');
      expect(hidden.body, 'Incoming call');
      expect(hidden.details.android!.visibility, NotificationVisibility.secret);
    });

    test(
      'RichPushHandler delegates to native presenter without double-posting',
      () async {
        final dir = Directory.systemTemp.createTempSync('parallax_call_push');
        addTearDown(() => dir.deleteSync(recursive: true));
        final surface = FakeSurface();
        final nativeCalls = <ResolvedPushEvent>[];
        final handler = RichPushHandler(
          store: NotificationStore(dir),
          surface: surface,
          resolve: (_, _) async => callEvent(),
          userId: testUser,
          deviceId: testDevice,
          presentNativeCall:
              (event, {required showContent, required now}) async {
                nativeCalls.add(event);
                return true;
              },
        );
        final outcome = await handler.handle(
          const PushEnvelope(
            registrationId: _registration,
            roomId: testRoom,
            eventId: r'$ring',
          ),
        );
        expect(outcome, RichPushOutcome.rich);
        expect(nativeCalls, hasLength(1));
        expect(surface.shown, isEmpty);

        // Already ringing in foreground overlay -> skipped.
        ActiveCall.startRinging(testRoom);
        final skipped = await handler.handle(
          const PushEnvelope(
            registrationId: _registration,
            roomId: testRoom,
            eventId: r'$ring',
          ),
        );
        expect(skipped, RichPushOutcome.skipped);
        expect(nativeCalls, hasLength(1));
      },
    );

    test(
      'background Decline action cancels notification and hands off decline',
      () async {
        final dir = Directory.systemTemp.createTempSync('parallax_call_bg');
        addTearDown(() => dir.deleteSync(recursive: true));
        final surface = FakeSurface();
        final handoffs = <(String, Map<String, Object?>)>[];
        await handleBackgroundNotificationAction(
          NotificationResponse(
            notificationResponseType:
                NotificationResponseType.selectedNotificationAction,
            actionId: pushDeclineCallActionId,
            payload: jsonEncode({
              'registration_id': _registration,
              'room_id': testRoom,
              'event_id': r'$ring',
            }),
          ),
          environment: BackgroundPushEnvironment(
            handOff: (kind, payload) async {
              handoffs.add((kind, payload));
              return HandoffResult.accepted;
            },
            surface: () async => surface,
            store: () async => NotificationStore(dir),
            resolver: (_) async =>
                (_, _) async => null,
            contentUriFor: () async =>
                (_) => null,
          ),
          bindingStore: _BindingStore(null),
        );
        expect(surface.cancelled, contains(callNotificationId(testRoom)));
        expect(handoffs.single.$1, handoffKindDeclineCall);
        expect(handoffs.single.$2['event_id'], r'$ring');
      },
    );

    test(
      'routePushNotificationResponse routes Decline to action and Answer to open',
      () {
        final opened = <Map<String, dynamic>>[];
        final actions = <NotificationResponse>[];
        final payload = jsonEncode({
          'registration_id': _registration,
          'room_id': testRoom,
          'event_id': r'$ring',
        });

        routePushNotificationResponse(
          NotificationResponse(
            notificationResponseType:
                NotificationResponseType.selectedNotificationAction,
            actionId: pushDeclineCallActionId,
            payload: payload,
          ),
          onOpen: opened.add,
          onAction: actions.add,
        );
        expect(actions.single.actionId, pushDeclineCallActionId);
        expect(opened, isEmpty);

        routePushNotificationResponse(
          NotificationResponse(
            notificationResponseType:
                NotificationResponseType.selectedNotificationAction,
            actionId: pushAnswerCallActionId,
            payload: payload,
          ),
          onOpen: opened.add,
          onAction: actions.add,
        );
        expect(opened.single['room_id'], testRoom);
      },
    );
  });

  group('IncomingCallOverlay locked, background & native events', () {
    final now = DateTime(2026, 12, 27, 10);

    testWidgets('locked incoming call hides caller name and shows lock icon', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      final locks = ChatLockStore();
      await locks.setLocked(testRoom, true);
      final backend = FakeCallBackend();
      final ringer = _TestRinger();

      await tester.pumpWidget(
        MaterialApp(
          theme: themeFor(VisualTheme.parallax),
          builder: (context, child) => IncomingCallOverlay(
            backend: backend,
            palette: _palette,
            navigatorKey: GlobalKey<NavigatorState>(),
            ringer: ringer,
            chatLocks: locks,
            clock: () => now,
            child: child!,
          ),
          home: const Scaffold(body: Text('inbox')),
        ),
      );

      backend.rings.add(
        IncomingCall(
          roomId: testRoom,
          eventId: r'$lockedRing',
          senderId: '@alice:example.org',
          senderName: 'Alice Secret',
          roomName: 'Secret Room',
          expiresAt: now.add(const Duration(seconds: 30)),
        ),
      );
      await tester.pump();
      expect(find.text('Locked chat'), findsOneWidget);
      expect(find.text('Alice Secret'), findsNothing);
      expect(find.text('Secret Room'), findsNothing);
      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);
    });

    testWidgets('native Answer and Decline actions route through overlay', (
      tester,
    ) async {
      final backend = FakeCallBackend();
      final answered = <IncomingCall>[];
      await tester.pumpWidget(
        MaterialApp(
          theme: themeFor(VisualTheme.parallax),
          builder: (context, child) => IncomingCallOverlay(
            backend: backend,
            palette: _palette,
            navigatorKey: GlobalKey<NavigatorState>(),
            ringer: _TestRinger(),
            clock: () => now,
            onAnswer: answered.add,
            child: child!,
          ),
          home: const Scaffold(body: Text('inbox')),
        ),
      );

      CallIntegration.emitTestEvent(
        const NativeCallAnswer(
          roomId: testRoom,
          eventId: r'$nativeAns',
          audioOnly: true,
        ),
      );
      await tester.pump();
      expect(answered.single.roomId, testRoom);
      expect(answered.single.audioOnly, isTrue);

      CallIntegration.emitTestEvent(
        const NativeCallDecline(roomId: testRoom, eventId: r'$nativeDec'),
      );
      await tester.pump();
      expect(backend.declines, [(testRoom, r'$nativeDec')]);
    });

    testWidgets(
      'backgrounded macOS rings, posts local notification and cancels on dismiss',
      variant: TargetPlatformVariant.only(TargetPlatform.macOS),
      (tester) async {
        addTearDown(
          () => tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.resumed,
          ),
        );

        final backend = FakeCallBackend();
        final ringer = _TestRinger();
        final shown = <IncomingCall>[];
        final cancelled = <String>[];

        await tester.pumpWidget(
          MaterialApp(
            theme: themeFor(VisualTheme.parallax),
            builder: (context, child) => IncomingCallOverlay(
              backend: backend,
              palette: _palette,
              navigatorKey: GlobalKey<NavigatorState>(),
              ringer: ringer,
              clock: () => now,
              readShowContent: () async => true,
              showLocalCallNotification: (call, {required showContent}) async {
                shown.add(call);
              },
              cancelLocalCallNotification: (roomId) async {
                cancelled.add(roomId);
              },
              child: child!,
            ),
            home: const Scaffold(body: Text('inbox')),
          ),
        );
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);

        backend.rings.add(
          IncomingCall(
            roomId: testRoom,
            eventId: r'$bgMac',
            senderId: '@alice:example.org',
            senderName: 'Alice',
            roomName: 'Alice',
            expiresAt: now.add(const Duration(seconds: 30)),
          ),
        );
        await tester.pump();
        await tester.pump();
        await tester.pump();
        expect(ringer.starts, 1);
        expect(shown.single.eventId, r'$bgMac');

        // Answering elsewhere clears the local notification immediately.
        backend.summary = const RoomCallSummary(
          participants: ['@alice:example.org', testUser],
          includesMe: true,
        );
        backend.changes.add(testRoom);
        await tester.pump();
        await tester.pump();
        expect(cancelled, contains(testRoom));
        expect(ringer.stops, greaterThanOrEqualTo(1));
      },
    );

    testWidgets(
      'headless Android engine (no foreground activity) uses native incoming call',
      variant: TargetPlatformVariant.only(TargetPlatform.android),
      (tester) async {
        final nativeCalls = <MethodCall>[];
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(CallIntegration.channel, (call) async {
              nativeCalls.add(call);
              return switch (call.method) {
                'hasActivity' => false,
                'showIncomingCall' => true,
                _ => null,
              };
            });

        final backend = FakeCallBackend();
        final ringer = _TestRinger();
        await tester.pumpWidget(
          MaterialApp(
            theme: themeFor(VisualTheme.parallax),
            builder: (context, child) => IncomingCallOverlay(
              backend: backend,
              palette: _palette,
              navigatorKey: GlobalKey<NavigatorState>(),
              ringer: ringer,
              clock: () => now,
              readShowContent: () async => true,
              child: child!,
            ),
            home: const Scaffold(body: Text('inbox')),
          ),
        );
        await tester.pump();

        backend.rings.add(
          IncomingCall(
            roomId: testRoom,
            eventId: r'$headless',
            senderId: '@alice:example.org',
            senderName: 'Alice',
            roomName: 'Alice',
            expiresAt: now.add(const Duration(seconds: 30)),
          ),
        );
        await tester.pump();
        await tester.pump();
        await tester.pump();

        final showCall = nativeCalls.firstWhere(
          (c) => c.method == 'showIncomingCall',
        );
        final args = showCall.arguments as Map;
        expect(args['showNotification'], isTrue);
        expect(args['playRingtone'], isTrue);
        expect(ringer.starts, 0);
      },
    );
  });

  group('CallScreen PiP, ongoing service, mute & audio sheet', () {
    FakeWebHost? host;
    CallWebHost hostFactory({
      required Uri page,
      required Color background,
      required bool allowCamera,
      required bool allowMicrophone,
      required void Function(String) onMessage,
      required void Function(String) onLoadError,
      required void Function() onPageFinished,
    }) => host = FakeWebHost(
      page: page,
      allowCamera: allowCamera,
      allowMicrophone: allowMicrophone,
      onMessage: onMessage,
      onLoadError: onLoadError,
      onPageFinished: onPageFinished,
    );

    testWidgets(
      'starts ongoing call, enters PiP on back, hides chrome in PiP, handles mute & hang up',
      (tester) async {
        final calls = <MethodCall>[];
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(CallIntegration.channel, (call) async {
              calls.add(call);
              switch (call.method) {
                case 'enterPip':
                case 'setAutoPip':
                case 'setMicrophoneMute':
                case 'startOngoingCall':
                case 'setAudioOutput':
                  return true;
                case 'audioOutputs':
                  return [
                    {
                      'id': 1,
                      'name': 'Speaker',
                      'kind': 'speaker',
                      'type': 'Speaker',
                      'selected': true,
                    },
                    {
                      'id': 2,
                      'name': 'AirPods',
                      'kind': 'bluetooth',
                      'type': 'Bluetooth',
                      'selected': false,
                    },
                  ];
                default:
                  return null;
              }
            });

        final backend = FakeCallBackend();
        await tester.pumpWidget(
          MaterialApp(
            theme: themeFor(VisualTheme.parallax),
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => CallScreen(
                        backend: backend,
                        roomId: testRoom,
                        roomName: 'Alice',
                        palette: _palette,
                        permissions: const FakePermissions(),
                        webHostFactory: hostFactory,
                        keepAwake: _KeepAwake(),
                        supportsPipOverride: true,
                        supportsAudioRoutingOverride: true,
                      ),
                    ),
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('open'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        expect(calls.any((c) => c.method == 'startOngoingCall'), isTrue);
        host!.onPageFinished();
        await tester.pump();

        // Controls visible when not in PiP.
        expect(find.byKey(const ValueKey('call-audio-output')), findsOneWidget);
        expect(find.byKey(const ValueKey('call-pip')), findsOneWidget);

        // Open audio output sheet and switch to Bluetooth.
        await tester.tap(find.byKey(const ValueKey('call-audio-output')));
        await tester.pumpAndSettle();
        expect(find.text('Audio output'), findsOneWidget);
        expect(find.text('Speaker'), findsOneWidget);
        expect(find.text('AirPods'), findsOneWidget);
        expect(find.text('Active'), findsOneWidget);
        await tester.tap(find.text('AirPods'));
        await tester.pumpAndSettle();
        expect(
          calls.any(
            (c) =>
                c.method == 'setAudioOutput' && (c.arguments as Map)['id'] == 2,
          ),
          isTrue,
        );

        // Entering PiP hides overlay buttons; exiting restores them.
        CallIntegration.inPipMode.value = true;
        await tester.pump();
        expect(find.byKey(const ValueKey('call-pip')), findsNothing);
        expect(find.byKey(const ValueKey('call-audio-output')), findsNothing);

        CallIntegration.inPipMode.value = false;
        await tester.pump();
        expect(find.byKey(const ValueKey('call-pip')), findsOneWidget);

        // Back press enters PiP instead of showing Leave dialog.
        calls.clear();
        await tester.binding.handlePopRoute();
        await tester.pump();
        expect(calls.any((c) => c.method == 'enterPip'), isTrue);
        expect(find.text('Leave the call?'), findsNothing);

        // PiP Mute relays device_mute to widget.
        CallIntegration.emitTestEvent(const NativeCallToggleMute(muted: true));
        await tester.pump();
        final posted = host!.posted.map(jsonDecode).toList();
        expect(
          posted.any(
            (m) =>
                m['action'] == 'io.element.device_mute' &&
                (m['data'] as Map)['audio_enabled'] == false,
          ),
          isTrue,
        );

        // Native Hang up closes the call and calls endCall.
        CallIntegration.emitTestEvent(const NativeCallHangUp(roomId: testRoom));
        await tester.pumpAndSettle();
        expect(find.text('open'), findsOneWidget);
        expect(calls.any((c) => c.method == 'endCall'), isTrue);
      },
    );

    testWidgets('hides PiP and audio output buttons when unsupported', (
      tester,
    ) async {
      final backend = FakeCallBackend();
      await tester.pumpWidget(
        MaterialApp(
          theme: themeFor(VisualTheme.parallax),
          home: CallScreen(
            backend: backend,
            roomId: testRoom,
            palette: _palette,
            permissions: const FakePermissions(),
            webHostFactory: hostFactory,
            keepAwake: _KeepAwake(),
            supportsPipOverride: false,
            supportsAudioRoutingOverride: false,
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      host!.onPageFinished();
      await tester.pump();

      expect(find.byKey(const ValueKey('call-audio-output')), findsNothing);
      expect(find.byKey(const ValueKey('call-pip')), findsNothing);
      expect(find.byKey(const ValueKey('call-share-link')), findsOneWidget);
    });
  });
}
