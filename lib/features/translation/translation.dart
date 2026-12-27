import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/app_localizations.dart';

/// Thrown when on-device translation is unavailable on this platform.
class TranslationUnavailable implements Exception {
  const TranslationUnavailable([String? message]) : _message = message;
  final String? _message;
  String get message =>
      _message ?? ParallaxLocalizations.current.t('translation_unavailable');
  @override
  String toString() => message;
}

/// Dart bridge to the native ML Kit translation channel (Android). On other
/// platforms the channel is absent and calls throw [TranslationUnavailable].
class TranslationTools {
  static const _channel = MethodChannel('parallax/translation');

  static Future<String?> identify(String text) async {
    try {
      return await _channel.invokeMethod<String>('identify', {'text': text});
    } on MissingPluginException {
      throw const TranslationUnavailable();
    } on PlatformException catch (error) {
      throw TranslationUnavailable(
        error.message ??
            ParallaxLocalizations.current.t('translation_detect_failed'),
      );
    }
  }

  static Future<String> translate(
    String text, {
    String source = 'auto',
    required String target,
  }) async {
    try {
      final result = await _channel.invokeMethod<String>('translate', {
        'text': text,
        'source': source,
        'target': target,
      });
      if (result == null) {
        throw TranslationUnavailable(
          ParallaxLocalizations.current.t('translation_no_result'),
        );
      }
      return result;
    } on MissingPluginException {
      throw const TranslationUnavailable();
    } on PlatformException catch (error) {
      throw TranslationUnavailable(
        error.message ?? ParallaxLocalizations.current.t('translation_failed'),
      );
    }
  }
}

/// Curated target languages (ML Kit on-device models).
const translationLanguages = <(String, String)>[
  ('en', 'English'),
  ('es', 'Spanish'),
  ('fr', 'French'),
  ('de', 'German'),
  ('pt', 'Portuguese'),
  ('it', 'Italian'),
  ('nl', 'Dutch'),
  ('ja', 'Japanese'),
  ('zh', 'Chinese'),
  ('ru', 'Russian'),
  ('ar', 'Arabic'),
  ('hi', 'Hindi'),
];

String languageName(String code, [ParallaxLocalizations? l10n]) {
  final t = l10n ?? ParallaxLocalizations.current;
  return switch (code) {
    'en' => t.t('translation_lang_en'),
    'es' => t.t('translation_lang_es'),
    'fr' => t.t('translation_lang_fr'),
    'de' => t.t('translation_lang_de'),
    'pt' => t.t('translation_lang_pt'),
    'it' => t.t('translation_lang_it'),
    'nl' => t.t('translation_lang_nl'),
    'ja' => t.t('translation_lang_ja'),
    'zh' => t.t('translation_lang_zh'),
    'ru' => t.t('translation_lang_ru'),
    'ar' => t.t('translation_lang_ar'),
    'hi' => t.t('translation_lang_hi'),
    _ => code,
  };
}

/// One-time consent: the first translation of a language downloads its model.
class TranslationConsent {
  static const _key = 'parallax.translation.v1.consented';

  static Future<bool> hasConsented() async {
    try {
      return (await SharedPreferences.getInstance()).getBool(_key) ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<void> record() async {
    try {
      await (await SharedPreferences.getInstance()).setBool(_key, true);
    } catch (_) {}
  }
}
