import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:parallax/app_theme.dart';
import 'package:parallax/l10n/app_localizations.dart';
import 'package:parallax/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_fakes.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  for (final locale in ParallaxLocalizations.supportedLocales) {
    testWidgets('${locale.languageCode} settings at 320dp and enlarged text', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 640);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          supportedLocales: ParallaxLocalizations.supportedLocales,
          localizationsDelegates: const [
            ParallaxLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          theme: themeFor(VisualTheme.parallax),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(1.3)),
            child: child!,
          ),
          home: SettingsScreen(
            backend: HomeFakeBackend(),
            palette: paletteFor(VisualTheme.parallax),
            style: VisualTheme.parallax,
            onThemeChanged: (_) {},
            setSecureWindow: (_) async {},
            onFollowSystemTheme: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(ParallaxLocalizations(locale).settings), findsWidgets);
      expect(tester.takeException(), isNull);
      final scroll = find.byType(Scrollable).first;
      for (var i = 0; i < 8; i++) {
        await tester.drag(scroll, const Offset(0, -400));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    });
  }
}
