import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/app_theme.dart';
import 'package:parallax/chat_backend.dart';
import 'package:parallax/features/message_requests/message_requests.dart';
import 'package:parallax/inbox_screen.dart';
import 'package:parallax/invite_room_screen.dart';

import 'widget_test.dart' show FakeBackend;

class _Requests extends MessageRequestsController {
  @override
  bool isRequest(ChatRoom room) => room.invited;
}

void main() {
  testWidgets(
    'an unknown-sender invite stays in the list and opens with actions',
    (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final backend = FakeBackend()
        ..roomList = [
          const ChatRoom(
            id: '!portal:example.org',
            name: 'gmessages portal',
            preview: '',
            lastActivity: null,
            invited: true,
            isDirect: true,
          ),
          const ChatRoom(
            id: '!general:example.org',
            name: 'General',
            preview: '',
            lastActivity: null,
          ),
        ];
      final requests = _Requests()..bindBackend(backend);
      await tester.pumpWidget(
        MaterialApp(
          theme: themeFor(VisualTheme.parallax),
          home: MessageRequestsScope(
            controller: requests,
            child: InboxScreen(
              backend: backend,
              palette: paletteFor(VisualTheme.parallax),
              style: VisualTheme.parallax,
              onThemeChanged: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('gmessages portal'), findsOneWidget);
      expect(find.text('1 message request'), findsOneWidget);
      await tester.tap(find.text('gmessages portal'));
      await tester.pumpAndSettle();
      expect(find.byType(InviteRoomScreen), findsOneWidget);
      expect(find.byKey(const ValueKey('invite.accept')), findsOneWidget);
      expect(find.byKey(const ValueKey('invite.reject')), findsOneWidget);
      expect(find.text('Invited you to chat'), findsWidgets);
    },
  );
}
