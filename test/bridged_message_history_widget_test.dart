import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/app_theme.dart';
import 'package:parallax/chat_backend.dart';
import 'package:parallax/features/message_history/message_history.dart';
import 'package:parallax/features/message_history/message_history_dialog.dart';
import 'package:parallax/timeline/message_bubble.dart';

import 'widget_test.dart' show FakeBackend;

const _roomId = '!wa:example.org';
const _me = '@me:example.org';
const _alice = '@whatsapp_alice:example.org';
final _palette = paletteFor(defaultVisualTheme);

class _HistoryBackend extends FakeBackend implements MessageHistory {
  _HistoryBackend() {
    currentUserId = _me;
  }

  final versions = <(String, String), List<MessageVersion>>{};
  bool started = false;

  @override
  void ensureStarted() => started = true;

  @override
  Future<List<MessageVersion>> versionsOf(
    String roomId,
    String eventId,
  ) async => versions[(roomId, eventId)] ?? const [];

  @override
  Future<bool> hasHistory(String roomId, String eventId) async =>
      (versions[(roomId, eventId)] ?? const []).isNotEmpty;
}

ChatEntry _entry({
  required String id,
  required String body,
  bool edited = false,
  bool redacted = false,
  bool bridged = false,
  String? redactedBy,
  String? redactedByName,
  bool redactedByMe = false,
}) => ChatEntry(
  id: id,
  sender: _alice,
  senderName: 'Alice',
  body: body,
  time: DateTime(2026, 6, 15, 14, 30),
  mine: false,
  edited: edited,
  redacted: redacted,
  bridged: bridged,
  redactedBy: redactedBy,
  redactedByName: redactedByName,
  redactedByMe: redactedByMe,
  kind: redacted ? EntryKind.redacted : EntryKind.text,
);

Widget _host(Widget child) => MaterialApp(
  theme: themeFor(defaultVisualTheme),
  home: Scaffold(body: Center(child: child)),
);

MessageBubble _bubble(_HistoryBackend backend, ChatEntry entry) =>
    MessageBubble(
      entry: entry,
      backend: backend,
      roomId: _roomId,
      palette: _palette,
      group: false,
      onHeart: () {},
      onAction: () {},
      onReaction: (_) {},
    );

void main() {
  testWidgets(
    'bridged edited message has tappable (edited) that opens edit history dialog',
    (tester) async {
      final backend = _HistoryBackend()
        ..versions[(_roomId, r'$e1')] = [
          MessageVersion(
            versionEventId: r'$e1',
            sender: _alice,
            senderName: 'Alice',
            body: 'Meet at 5pm',
            time: DateTime(2026, 6, 15, 14, 25),
            isOriginal: true,
          ),
          MessageVersion(
            versionEventId: r'$e1-edit',
            sender: _alice,
            senderName: 'Alice',
            body: 'Meet at 6pm',
            time: DateTime(2026, 6, 15, 14, 30),
            isOriginal: false,
          ),
        ];

      await tester.pumpWidget(
        _host(
          _bubble(
            backend,
            _entry(
              id: r'$e1',
              body: 'Meet at 6pm',
              edited: true,
              bridged: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final editedFinder = find.byKey(const ValueKey(r'edited-history-$e1'));
      expect(editedFinder, findsOneWidget);
      expect(find.text('(edited)'), findsOneWidget);

      await tester.tap(editedFinder);
      // Advance past DoubleTapReact's double-tap disambiguation timeout.
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Edit history'), findsOneWidget);
      expect(find.text('Original'), findsOneWidget);
      expect(find.text('Edited'), findsOneWidget);
      expect(find.text('Meet at 5pm'), findsOneWidget);
      expect(find.text('Meet at 6pm'), findsNWidgets(2)); // bubble + dialog

      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
    },
  );

  testWidgets(
    'bridged deleted message WITH archive has tappable Message removed that opens dialog',
    (tester) async {
      final backend = _HistoryBackend()
        ..versions[(_roomId, r'$del1')] = [
          MessageVersion(
            versionEventId: r'$del1',
            sender: _alice,
            senderName: 'Alice',
            body: 'Secret original text',
            time: DateTime(2026, 6, 15, 14, 20),
            isOriginal: true,
          ),
        ];

      await tester.pumpWidget(
        _host(
          _bubble(
            backend,
            _entry(
              id: r'$del1',
              body: 'Message removed',
              redacted: true,
              bridged: true,
              redactedBy: _alice,
              redactedByName: 'Alice',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final deletedFinder = find.byKey(
        const ValueKey(r'deleted-history-$del1'),
      );
      expect(deletedFinder, findsOneWidget);
      expect(find.text('Message removed'), findsOneWidget);

      await tester.tap(deletedFinder);
      // Advance past DoubleTapReact's double-tap disambiguation timeout.
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Deleted message'), findsOneWidget);
      expect(find.text('Removed by Alice'), findsOneWidget);
      expect(find.text('Original'), findsOneWidget);
      expect(find.text('Secret original text'), findsOneWidget);

      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
    },
  );

  testWidgets('non-bridged edited and deleted messages are NOT tappable', (
    tester,
  ) async {
    final backend = _HistoryBackend()
      ..versions[(_roomId, r'$nat-edit')] = [
        MessageVersion(
          versionEventId: r'$nat-edit',
          sender: _alice,
          body: 'old',
          time: DateTime(2026, 6, 15, 14, 20),
          isOriginal: true,
        ),
      ]
      ..versions[(_roomId, r'$nat-del')] = [
        MessageVersion(
          versionEventId: r'$nat-del',
          sender: _alice,
          body: 'old deleted',
          time: DateTime(2026, 6, 15, 14, 20),
          isOriginal: true,
        ),
      ];

    await tester.pumpWidget(
      _host(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _bubble(
              backend,
              _entry(
                id: r'$nat-edit',
                body: 'new',
                edited: true,
                bridged: false,
              ),
            ),
            _bubble(
              backend,
              _entry(
                id: r'$nat-del',
                body: 'Message removed',
                redacted: true,
                bridged: false,
              ),
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey(r'edited-history-$nat-edit')),
      findsNothing,
    );
    expect(
      find.byKey(const ValueKey(r'deleted-history-$nat-del')),
      findsNothing,
    );

    // Tapping the footer or 'Message removed' does not open any dialog.
    await tester.tap(find.textContaining('(edited)'));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);

    await tester.tap(find.text('Message removed'));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('bridged deleted message WITHOUT archive is NOT tappable', (
    tester,
  ) async {
    final backend = _HistoryBackend();

    await tester.pumpWidget(
      _host(
        _bubble(
          backend,
          _entry(
            id: r'$del-empty',
            body: 'Message removed',
            redacted: true,
            bridged: true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey(r'deleted-history-$del-empty')),
      findsNothing,
    );
    expect(find.text('Message removed'), findsOneWidget);

    await tester.tap(find.text('Message removed'));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('showMessageHistory shows empty fallback when versions empty', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showMessageHistory(
              context,
              versions: const [],
              deleted: false,
              palette: _palette,
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Edit history'), findsOneWidget);
    expect(
      find.text('No earlier version is available on this device.'),
      findsOneWidget,
    );
  });
}
