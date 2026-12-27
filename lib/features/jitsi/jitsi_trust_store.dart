import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'jitsi_widget.dart';

/// Remembers Jitsi server domains the user has explicitly confirmed joining.
///
/// Because a Matrix room chooses which Jitsi domain a call runs on, Parallax
/// asks the user before the first join on each domain.
class JitsiTrustStore extends ChangeNotifier {
  JitsiTrustStore({Future<SharedPreferences> Function()? preferences})
    : _preferences = preferences ?? SharedPreferences.getInstance;

  static final instance = JitsiTrustStore();
  static const trustedDomainsKey = 'parallax.jitsi.trusted_domains';

  final Future<SharedPreferences> Function() _preferences;
  Set<String> _trusted = {};
  bool _loaded = false;

  Future<Set<String>> load() async {
    if (_loaded) return Set.unmodifiable(_trusted);
    final prefs = await _preferences();
    final stored = prefs.getStringList(trustedDomainsKey) ?? const <String>[];
    _trusted = {for (final item in stored) ?parseJitsiDomain(item)};
    _loaded = true;
    return Set.unmodifiable(_trusted);
  }

  /// Whether [domain] has already been confirmed by the user.
  Future<bool> isTrusted(String domain) async {
    final normalized = parseJitsiDomain(domain);
    if (normalized == null) return false;
    final trusted = await load();
    return trusted.contains(normalized);
  }

  /// Records user confirmation for [domain].
  Future<void> trust(String domain) async {
    final normalized = parseJitsiDomain(domain);
    if (normalized == null) return;
    await load();
    if (!_trusted.add(normalized)) return;
    notifyListeners();
    try {
      final prefs = await _preferences();
      await prefs.setStringList(trustedDomainsKey, _trusted.toList()..sort());
    } catch (_) {}
  }

  @visibleForTesting
  void resetCache() {
    _trusted = {};
    _loaded = false;
  }
}
