import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/app_theme.dart';
import 'package:parallax/features/rooms_admin/admin_ui.dart';

Future<double> _actionRight(
  WidgetTester tester,
  TargetPlatform platform,
) async {
  debugDefaultTargetPlatformOverride = platform;
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = const Size(1280, 800);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: themeFor(VisualTheme.parallax),
      home: AdminPage(
        palette: paletteFor(VisualTheme.parallax),
        title: 'Room info',
        actions: [
          IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () {}),
          IconButton(
            key: const ValueKey('last-action'),
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {},
          ),
        ],
        body: const SizedBox.shrink(),
      ),
    ),
  );
  await tester.pump();
  final right = tester.getRect(find.byKey(const ValueKey('last-action'))).right;
  debugDefaultTargetPlatformOverride = null;
  return right;
}

void main() {
  // The shell pins 3 caption buttons (3 * kDesktopCaptionButtonWidth) at the
  // top-right of the window on Windows. Room info and the other AdminPage
  // screens draw their own header row, not an AppBar, so the AppBar theme
  // padding does not move their actions.
  const captionZoneLeft = 1280 - 3 * kDesktopCaptionButtonWidth;

  testWidgets('Windows: Room info actions sit left of the caption buttons', (
    tester,
  ) async {
    expect(
      await _actionRight(tester, TargetPlatform.windows),
      lessThanOrEqualTo(captionZoneLeft),
    );
  });

  for (final platform in [
    TargetPlatform.android,
    TargetPlatform.iOS,
    TargetPlatform.macOS,
  ]) {
    testWidgets('$platform: Room info actions stay at the right edge', (
      tester,
    ) async {
      expect(await _actionRight(tester, platform), greaterThan(1280 - 16));
    });
  }
}
