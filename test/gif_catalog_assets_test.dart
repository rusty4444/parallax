import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/features/gif/gif_catalog.dart';

/// Smoke test over the real bundled artwork (not fixtures): proves the
/// catalogue manifest and a sample of GIFs actually ship in the asset bundle.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled Noto + Fluent catalogue is complete and well formed', () async {
    final catalog = await GifCatalog.load();
    final noto = catalog.items.where((i) => i.set == 'noto').length;
    final fluent = catalog.items.where((i) => i.set == 'fluent').length;
    expect(
      noto,
      879,
      reason: 'Noto index lists 881; © and ® have no published GIF',
    );
    expect(fluent, greaterThan(1500), reason: 'full Fluent animated set');

    final paths = catalog.items.map((i) => i.assetPath).toSet();
    expect(paths.length, catalog.items.length, reason: 'unique asset paths');
    expect(catalog.items.every((i) => i.label.isNotEmpty), isTrue);
    expect(catalog.items.every((i) => i.bytes > 0), isTrue);

    // Spread samples across both sets; verify real bytes and GIF magic.
    final samples = [
      catalog.items.first,
      catalog.items[noto - 1],
      catalog.items[noto],
      catalog.items.last,
    ];
    for (final item in samples) {
      final data = await rootBundle.load(item.assetPath);
      final bytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );
      expect(bytes.length, item.bytes, reason: item.id);
      expect(bytes.sublist(0, 3), const [0x47, 0x49, 0x46], reason: item.id);
    }

    for (final license in const [
      'assets/gif/licenses/noto-cc-by-4.0.txt',
      'assets/gif/licenses/fluent-mit.txt',
    ]) {
      expect((await rootBundle.loadString(license)).length, greaterThan(500));
    }
  });
}
