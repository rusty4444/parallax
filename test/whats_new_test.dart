import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/features/home/about_screen.dart' show parallaxVersion;
import 'package:parallax/features/home/whats_new.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<void> openFromHome(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: TextButton(
                onPressed: () => maybeShowWhatsNew(context),
                child: const Text('Home'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Home'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('shows the current version notes once, then stays hidden', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await openFromHome(tester);

    expect(find.text('What’s new in $parallaxVersion'), findsOneWidget);
    for (final note in whatsNewNotes[parallaxVersion]!) {
      expect(find.textContaining(note.substring(0, 30)), findsOneWidget);
    }

    await tester.tap(find.text('Got it'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('What’s new in $parallaxVersion'), findsNothing);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(seenVersionKey), parallaxVersion);

    await openFromHome(tester);
    expect(find.text('What’s new in $parallaxVersion'), findsNothing);
  });

  testWidgets('an already-seen version never shows the dialog', (tester) async {
    SharedPreferences.setMockInitialValues({seenVersionKey: parallaxVersion});
    await openFromHome(tester);
    expect(find.text('What’s new in $parallaxVersion'), findsNothing);
  });
}
