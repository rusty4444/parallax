// Native video tools on a real Android device or emulator. Push the
// fixtures first (see docs/video-sending.md):
//   adb push video_test.mp4 video_small.mp4 video_minute.mp4 \
//     /sdcard/Android/data/net.samrussell.parallax/files/
//   flutter test integration_test/video_tools_test.dart -d <device>
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_vodozemac/flutter_vodozemac.dart' as vod;
import 'package:image_picker/image_picker.dart' show XFile;
import 'package:integration_test/integration_test.dart';
import 'package:parallax/features/media/video_prep.dart';
import 'package:parallax/outbox_payload_store.dart';
import 'package:path_provider/path_provider.dart';

/// A bridged chat's limit, well under the app's own.
const _limit = 20 * 1024 * 1024;

/// Notes what the device's encoder made of each request.
class _Recorder extends PlatformVideoTools {
  final attempts = <String>[];

  @override
  Future<String> compress(
    String path, {
    required int shortSide,
    required int videoBitrate,
  }) async {
    final output = await super.compress(
      path,
      shortSide: shortSide,
      videoBitrate: videoBitrate,
    );
    attempts.add('$shortSide@$videoBitrate=${await File(output).length()}B');
    return output;
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<String> fixture(String name) async {
    final dir = await getExternalStorageDirectory();
    final path = '${dir!.path}/$name';
    if (!File(path).existsSync()) fail('Push $name to ${dir.path} first');
    return path;
  }

  testWidgets('a 30 MB 1080p video is probed and compressed to fit', (
    tester,
  ) async {
    final path = await fixture('video_test.mp4');
    final original = await File(path).length();
    final info = await PlatformVideoTools().probe(path);
    expect(info, isNotNull);
    expect((info!.width, info.height), (1920, 1080));
    expect(info.durationMs, closeTo(20000, 300));
    expect(info.thumbnail, isNotEmpty);
    expect(info.thumbnailWidth, 800);

    final watch = Stopwatch()..start();
    final media = await prepareVideoForSending(
      XFile(path),
      mimeType: 'video/mp4',
      maxBytes: _limit,
    );
    watch.stop();
    expect(original, greaterThan(_limit));
    expect(media.bytes.length, lessThanOrEqualTo(_limit));
    expect(media.mimeType, 'video/mp4');
    expect(media.name, 'video_test.mp4');

    final compressed = await probeVideoBytes(media.bytes);
    expect(compressed, isNotNull);
    expect(compressed!.shortSide, 720);
    expect(compressed.width, 1280);
    expect(compressed.durationMs, closeTo(20000, 500));
    expect(compressed.thumbnail, isNotEmpty);
    // ignore: avoid_print
    print(
      'VIDEO original=$original compressed=${media.bytes.length} '
      'in ${watch.elapsedMilliseconds} ms '
      '${compressed.width}x${compressed.height} '
      'thumb=${compressed.thumbnail!.length}B',
    );
  });

  testWidgets('a small 720p video is sent unchanged', (tester) async {
    final path = await fixture('video_small.mp4');
    final media = await prepareVideoForSending(
      XFile(path),
      mimeType: 'video/mp4',
    );
    expect(media.bytes.length, await File(path).length());
    expect(media.durationMs, closeTo(5000, 300));
  });

  testWidgets(
    'a detailed one-minute video fits whatever the encoder does',
    (tester) async {
      final path = await fixture('video_minute.mp4');
      final tools = _Recorder();
      final watch = Stopwatch()..start();
      final media = await prepareVideoForSending(
        XFile(path),
        mimeType: 'video/mp4',
        tools: tools,
        maxBytes: _limit,
      );
      expect(media.bytes.length, lessThanOrEqualTo(_limit));
      final info = await probeVideoBytes(media.bytes);
      expect(info!.durationMs, closeTo(60000, 1000));
      // ignore: avoid_print
      print(
        'MINUTE attempts=${tools.attempts} final=${media.bytes.length} '
        '${info.width}x${info.height} in ${watch.elapsedMilliseconds} ms',
      );
    },
    timeout: const Timeout(Duration(minutes: 10)),
  );

  testWidgets(
    'a 90 MB attachment round-trips through the payload store',
    (tester) async {
      await vod.init();
      final store = FileOutboxPayloadStore();
      final bytes = Uint8List(90 * 1024 * 1024);
      for (var i = 0; i < bytes.length; i += 4096) {
        bytes[i] = i >> 12;
      }
      final watch = Stopwatch()..start();
      final ref = await store.write('probe', 'mx_probe', bytes);
      final wrote = watch.elapsedMilliseconds;
      final read = await store.read('probe', 'mx_probe', ref);
      // ignore: avoid_print
      print(
        'PAYLOAD write=$wrote ms read=${watch.elapsedMilliseconds - wrote} ms',
      );
      expect(read, isNotNull);
      expect(sha256.convert(read!), sha256.convert(bytes));
      await store.delete('probe', 'mx_probe');
      expect(await store.read('probe', 'mx_probe', ref), isNull);
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
