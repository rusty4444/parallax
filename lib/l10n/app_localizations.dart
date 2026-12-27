import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'locale_controller.dart';
import 'strings_de.dart';
import 'strings_en.dart';
import 'strings_es.dart';
import 'strings_fr.dart';
import 'strings_it.dart';
import 'strings_ja.dart';
import 'strings_nl.dart';
import 'strings_pt.dart';
import 'strings_ru.dart';
import 'strings_zh.dart';

/// Parallax UI localisation across the 10 shipped languages.
/// Material and Cupertino widgets localise through the global delegates.
class ParallaxLocalizations {
  ParallaxLocalizations(this.locale);

  final Locale locale;

  static ParallaxLocalizations of(BuildContext context) =>
      Localizations.of<ParallaxLocalizations>(context, ParallaxLocalizations) ??
      ParallaxLocalizations(const Locale('en'));

  /// Resolves the active app locale without a [BuildContext] (for background
  /// notifications, backend error mapping, and controllers). Uses the stored
  /// choice in [LocaleController], falling back to the platform locale and
  /// finally English.
  static ParallaxLocalizations get current {
    final chosen = LocaleController.instance.locale;
    if (chosen != null && languageNames.containsKey(chosen.languageCode)) {
      return ParallaxLocalizations(Locale(chosen.languageCode));
    }
    try {
      final platform = ui.PlatformDispatcher.instance.locale;
      if (languageNames.containsKey(platform.languageCode)) {
        return ParallaxLocalizations(Locale(platform.languageCode));
      }
    } catch (_) {
      // Fall back to English if platform dispatcher is unavailable.
    }
    return ParallaxLocalizations(const Locale('en'));
  }

  /// Ensures [LocaleController] has loaded persisted preferences (for example
  /// in a background isolate) before returning [current].
  static Future<ParallaxLocalizations> resolveCurrent() async {
    if (!LocaleController.instance.loaded) {
      await LocaleController.instance.load();
    }
    return current;
  }

  static const supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('de'),
    Locale('pt'),
    Locale('it'),
    Locale('nl'),
    Locale('ja'),
    Locale('zh'),
    Locale('ru'),
  ];

  static const LocalizationsDelegate<ParallaxLocalizations> delegate =
      _ParallaxLocalizationsDelegate();

  /// Per-language string maps, exposed for completeness and consistency tests.
  static const allTranslations = <String, Map<String, String>>{
    'en': stringsEn,
    'es': stringsEs,
    'fr': stringsFr,
    'de': stringsDe,
    'pt': stringsPt,
    'it': stringsIt,
    'nl': stringsNl,
    'ja': stringsJa,
    'zh': stringsZh,
    'ru': stringsRu,
  };

  /// Native name of each supported language (for the picker).
  static const languageNames = <String, String>{
    'en': 'English',
    'es': 'Español',
    'fr': 'Français',
    'de': 'Deutsch',
    'pt': 'Português',
    'it': 'Italiano',
    'nl': 'Nederlands',
    'ja': '日本語',
    'zh': '简体中文',
    'ru': 'Русский',
  };

  /// Looks up [key] for [locale], falling back to English and then [key].
  /// Supports `{name}` placeholders and ICU-style `{count, plural, ...}`
  /// blocks when [params] is provided.
  String t(String key, [Map<String, Object?>? params]) {
    final raw = allTranslations[locale.languageCode]?[key] ?? stringsEn[key];
    if (raw == null) return key;
    if (params == null || params.isEmpty) return raw;
    return formatTemplate(raw, locale.languageCode, params);
  }

  /// Formats a template string containing `{name}` placeholders and optional
  /// `{count, plural, one{...} few{...} many{...} other{...}}` blocks.
  static String formatTemplate(
    String template,
    String languageCode,
    Map<String, Object?> params,
  ) {
    var result = template;
    if (result.contains(', plural,')) {
      result = _expandPlurals(result, languageCode, params);
    }
    for (final entry in params.entries) {
      final token = '{${entry.key}}';
      if (result.contains(token)) {
        result = result.replaceAll(token, '${entry.value ?? ''}');
      }
    }
    return result;
  }

  static String _expandPlurals(
    String template,
    String languageCode,
    Map<String, Object?> params,
  ) {
    final out = StringBuffer();
    var i = 0;
    while (i < template.length) {
      final start = template.indexOf('{', i);
      if (start == -1) {
        out.write(template.substring(i));
        break;
      }
      // Check if this brace opens a `{name, plural, ...}` block.
      final headerEnd = template.indexOf(', plural,', start + 1);
      if (headerEnd == -1) {
        out.write(template.substring(i));
        break;
      }
      final nameCandidate = template.substring(start + 1, headerEnd).trim();
      if (!_isSimpleIdentifier(nameCandidate)) {
        out.write(template.substring(i, start + 1));
        i = start + 1;
        continue;
      }
      // Find matching closing brace for the plural block.
      var depth = 0;
      var end = -1;
      for (var j = start; j < template.length; j++) {
        final ch = template.codeUnitAt(j);
        if (ch == 0x7B) {
          depth++;
        } else if (ch == 0x7D) {
          depth--;
          if (depth == 0) {
            end = j;
            break;
          }
        }
      }
      if (end == -1) {
        out.write(template.substring(i));
        break;
      }
      out.write(template.substring(i, start));
      final body = template.substring(headerEnd + ', plural,'.length, end);
      final rawVal = params[nameCandidate];
      final count = rawVal is num
          ? rawVal.toInt()
          : int.tryParse('$rawVal') ?? 0;
      out.write(_selectPluralBranch(body, languageCode, count));
      i = end + 1;
    }
    return out.toString();
  }

  static bool _isSimpleIdentifier(String s) {
    if (s.isEmpty) return false;
    for (var i = 0; i < s.length; i++) {
      final c = s.codeUnitAt(i);
      final ok =
          (c >= 0x61 && c <= 0x7A) ||
          (c >= 0x41 && c <= 0x5A) ||
          (c >= 0x30 && c <= 0x39 && i > 0) ||
          c == 0x5F;
      if (!ok) return false;
    }
    return true;
  }

  static String _selectPluralBranch(
    String body,
    String languageCode,
    int count,
  ) {
    final branches = <String, String>{};
    var i = 0;
    while (i < body.length) {
      while (i < body.length && body.codeUnitAt(i) <= 0x20) {
        i++;
      }
      if (i >= body.length) break;
      final brace = body.indexOf('{', i);
      if (brace == -1) break;
      final key = body.substring(i, brace).trim();
      var depth = 0;
      var end = -1;
      for (var j = brace; j < body.length; j++) {
        final ch = body.codeUnitAt(j);
        if (ch == 0x7B) {
          depth++;
        } else if (ch == 0x7D) {
          depth--;
          if (depth == 0) {
            end = j;
            break;
          }
        }
      }
      if (end == -1) break;
      branches[key] = body.substring(brace + 1, end);
      i = end + 1;
    }
    final exact = branches['=$count'];
    if (exact != null) return exact;
    final category = pluralCategory(languageCode, count);
    return branches[category] ?? branches['other'] ?? '';
  }

  /// CLDR cardinal plural category for the 10 supported languages.
  static String pluralCategory(String languageCode, int count) {
    final n = count.abs();
    switch (languageCode) {
      case 'ja':
      case 'zh':
        return 'other';
      case 'ru':
        final mod10 = n % 10;
        final mod100 = n % 100;
        if (mod10 == 1 && mod100 != 11) return 'one';
        if (mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14)) {
          return 'few';
        }
        return 'many';
      case 'fr':
        return (n == 0 || n == 1) ? 'one' : 'other';
      default:
        return n == 1 ? 'one' : 'other';
    }
  }

  String get account => t('account');
  String get notifications => t('notifications');
  String get appearance => t('appearance');
  String get chats => t('chats');
  String get media => t('media');
  String get privacy => t('privacy');
  String get security => t('security');
  String get advanced => t('advanced');
  String get about => t('about');
  String get signOut => t('signOut');
  String get language => t('language');
  String get systemDefault => t('systemDefault');
  String get settings => t('settings');
  String get search => t('search');
  String get newChat => t('newChat');
  String get rooms => t('rooms');
}

class _ParallaxLocalizationsDelegate
    extends LocalizationsDelegate<ParallaxLocalizations> {
  const _ParallaxLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ParallaxLocalizations.languageNames.containsKey(locale.languageCode);

  @override
  Future<ParallaxLocalizations> load(Locale locale) async =>
      ParallaxLocalizations(locale);

  @override
  bool shouldReload(_ParallaxLocalizationsDelegate old) => false;
}
