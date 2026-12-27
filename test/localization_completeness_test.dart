import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/l10n/app_localizations.dart';

Set<String> placeholders(String value) => RegExp(
  r'\{([A-Za-z_][A-Za-z0-9_]*)(?=[},])',
).allMatches(value).map((match) => match.group(1)!).toSet();

void main() {
  final english = ParallaxLocalizations.allTranslations['en']!;
  for (final entry in ParallaxLocalizations.allTranslations.entries) {
    final language = entry.key;
    final strings = entry.value;
    test('$language contains every English key in the same order', () {
      expect(strings.keys.toList(), orderedEquals(english.keys.toList()));
      for (final key in english.keys) {
        expect(strings[key]!.trim(), isNotEmpty, reason: '$language:$key');
        expect(
          placeholders(strings[key]!),
          placeholders(english[key]!),
          reason: '$language:$key',
        );
      }
    });

    test(
      '$language renders every template and plural without leftover braces',
      () {
        final l10n = ParallaxLocalizations(Locale(language));
        for (final entry in strings.entries) {
          final names = placeholders(entry.value);
          if (names.isEmpty) continue;
          for (final count in [0, 1, 2, 5, 11, 21, 22, 25, 101]) {
            final rendered = l10n.t(entry.key, {
              for (final name in names) name: count,
            });
            expect(
              rendered.trim(),
              isNotEmpty,
              reason: '$language:${entry.key}',
            );
            expect(
              rendered,
              isNot(contains('{')),
              reason: '$language:${entry.key}',
            );
            expect(
              rendered,
              isNot(contains('}')),
              reason: '$language:${entry.key}',
            );
            expect(rendered, isNot(contains(', plural,')));
          }
        }
      },
    );
  }

  test('Russian plural rules distinguish teens and final digits', () {
    expect(ParallaxLocalizations.pluralCategory('ru', 1), 'one');
    expect(ParallaxLocalizations.pluralCategory('ru', 2), 'few');
    expect(ParallaxLocalizations.pluralCategory('ru', 5), 'many');
    expect(ParallaxLocalizations.pluralCategory('ru', 11), 'many');
    expect(ParallaxLocalizations.pluralCategory('ru', 21), 'one');
    expect(ParallaxLocalizations.pluralCategory('ru', 22), 'few');
  });
}
