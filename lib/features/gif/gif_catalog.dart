// Local catalogue for the bundled animated-emoji GIF picker.
//
// All artwork ships inside the app: Google Noto animated emoji (CC BY 4.0)
// and Microsoft Fluent animated emoji (MIT). No network, no API key, no
// provider terms — the picker works offline for every install.
import 'dart:convert';

import 'package:flutter/services.dart';

class GifItem {
  const GifItem({
    required this.id,
    required this.set,
    required this.label,
    required this.tags,
    required this.categories,
    required this.emoji,
    required this.assetPath,
    required this.bytes,
  });

  /// Stable unique id, for example `noto:1f600` or `fluent:grinning-face`.
  final String id;
  final String set;
  final String label;
  final List<String> tags;
  final List<String> categories;
  final String emoji;
  final String assetPath;
  final int bytes;

  static GifItem? fromJson(Object? value) {
    if (value is! Map<String, dynamic>) return null;
    final id = value['id'];
    final set = value['set'];
    final label = value['label'];
    final asset = value['asset'];
    if (id is! String ||
        id.isEmpty ||
        set is! String ||
        label is! String ||
        asset is! String ||
        !asset.startsWith('assets/gif/')) {
      return null;
    }
    List<String> strings(Object? v) =>
        v is List ? v.whereType<String>().toList() : const [];
    return GifItem(
      id: id,
      set: set,
      label: label,
      tags: strings(value['tags']),
      categories: strings(value['categories']),
      emoji: value['emoji'] is String ? value['emoji'] as String : '',
      assetPath: asset,
      bytes: value['bytes'] is int ? value['bytes'] as int : 0,
    );
  }
}

class GifCatalog {
  const GifCatalog(this.items);

  static const manifestPath = 'assets/gif/manifest.json';

  /// Manifest order is display order: Noto by popularity, then Fluent A–Z.
  final List<GifItem> items;

  static Future<GifCatalog> load({AssetBundle? bundle}) async {
    final raw = await (bundle ?? rootBundle).loadString(manifestPath);
    return GifCatalog.parse(raw);
  }

  static GifCatalog parse(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic> || decoded['items'] is! List) {
      throw const FormatException('Invalid GIF catalogue manifest');
    }
    final items = <GifItem>[];
    final seen = <String>{};
    for (final entry in decoded['items'] as List) {
      final item = GifItem.fromJson(entry);
      if (item != null && seen.add(item.id)) items.add(item);
    }
    return GifCatalog(items);
  }

  /// Case-insensitive search over labels, tags and categories. Ranked:
  /// label prefix, tag prefix, label substring, then tag/category substring.
  /// Empty queries return everything in display order.
  List<GifItem> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return items;
    final scored = <(int, GifItem)>[];
    for (final item in items) {
      final label = item.label.toLowerCase();
      final tags = item.tags.map((t) => t.toLowerCase());
      final categories = item.categories.map((c) => c.toLowerCase());
      final int? score;
      if (label.startsWith(q)) {
        score = 0;
      } else if (tags.any((t) => t.startsWith(q))) {
        score = 1;
      } else if (label.contains(q)) {
        score = 2;
      } else if (tags.any((t) => t.contains(q)) ||
          categories.any((c) => c.contains(q))) {
        score = 3;
      } else {
        score = null;
      }
      if (score != null) scored.add((score, item));
    }
    scored.sort((a, b) {
      final byScore = a.$1.compareTo(b.$1);
      return byScore != 0
          ? byScore
          : a.$2.label.toLowerCase().compareTo(b.$2.label.toLowerCase());
    });
    return [for (final entry in scored) entry.$2];
  }
}
