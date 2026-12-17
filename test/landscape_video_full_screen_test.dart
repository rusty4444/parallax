import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/chat_backend.dart';
import 'package:parallax/features/link_previews/link_previews.dart';
import 'package:parallax/features/link_previews/link_video_player.dart';
import 'package:parallax/features/media/media_viewer_pager.dart';
import 'package:parallax/features/media/phone_landscape.dart';

import 'media_test_support.dart';

const _videoKey = ValueKey('video-frame');
const _landscape = Size(800, 360);
const _portrait = Size(360, 800);

/// A 16:9 video, sized the way the native player sizes its texture.
class _SizedPlayer extends FakePlayer {
  _SizedPlayer(super.log);

  @override
  Widget buildVideo(BuildContext context) => const Center(
    child: AspectRatio(
      aspectRatio: 16 / 9,
      child: ColoredBox(key: _videoKey, color: Color(0xff112233)),
    ),
  );
}

class _LinkController extends ChangeNotifier implements LinkVideoController {
  bool _initialized = false;
  bool _playing = false;
  Duration _position = Duration.zero;

  @override
  bool get isInitialized => _initialized;
  @override
  bool get isPlaying => _playing;
  @override
  double get aspectRatio => 16 / 9;
  @override
  Duration get duration => const Duration(seconds: 20);
  @override
  Duration get position => _position;

  @override
  Future<void> initialize() async {
    _initialized = true;
    notifyListeners();
  }

  @override
  Future<void> play() async {
    _playing = true;
    notifyListeners();
  }

  @override
  Future<void> pause() async {
    _playing = false;
    notifyListeners();
  }

  @override
  Future<void> seekTo(Duration position) async {
    _position = position;
    notifyListeners();
  }

  @override
  Future<void> dispose() async => super.dispose();

  @override
  Widget buildVideo(BuildContext context) =>
      const ColoredBox(key: _videoKey, color: Color(0xff112233));

  @override
  Widget buildProgress(BuildContext context) => const SizedBox(height: 8);
}

void _screen(WidgetTester tester, Size size) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
}

void main() {
  final bars = <bool>[];
  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    bars.clear();
    setSystemBarsHidden = (hidden) async => bars.add(hidden);
  });

  Future<List<String>> openViewer(
    WidgetTester tester, {
    EntryKind kind = EntryKind.video,
  }) async {
    addTearDown(tester.view.reset);
    final log = <String>[];
    final backend = FakeMediaBackend()
      ..original = (id) => DownloadedAttachment(
        name: 'clip.mp4',
        mimeType: 'video/mp4',
        bytes: Uint8List.fromList([1, 2, 3]),
      );
    final entries = [mediaEntry('v', kind, body: 'clip.mp4')];
    await tester.pumpWidget(
      MaterialApp(
        home: MediaViewerPager(
          backend: backend,
          roomId: roomId,
          items: mediaViewerItems(backend, roomId, 'v', entries: entries),
          fileFactory: (_) async => FakeTempFile(log),
          playerFactory: (_, _) => _SizedPlayer(log),
        ),
      ),
    );
    await settle(tester);
    return log;
  }

  testWidgets('a video fills a phone held sideways', (tester) async {
    _screen(tester, _landscape);
    final log = await openViewer(tester);
    debugDefaultTargetPlatformOverride = null;

    // The whole 360-point height, not the strip left under an app bar.
    expect(tester.getSize(find.byKey(_videoKey)), const Size(640, 360));
    expect(find.byTooltip('Close media'), findsOneWidget);
    expect(find.byTooltip('Share'), findsOneWidget);
    expect(find.byTooltip('Play'), findsOneWidget);
    expect(find.text('clip.mp4'), findsOneWidget);
    expect(tester.takeException(), isNull);
    expect(log.where((event) => event == 'initialize'), hasLength(1));
  });

  testWidgets('tapping the video hides and shows the bars over it', (
    tester,
  ) async {
    _screen(tester, _landscape);
    await openViewer(tester);
    debugDefaultTargetPlatformOverride = null;

    await tester.tapAt(const Offset(400, 180));
    await tester.pump();
    expect(find.byTooltip('Close media'), findsNothing);
    expect(find.byTooltip('Play'), findsNothing);
    expect(tester.getSize(find.byKey(_videoKey)), const Size(640, 360));

    await tester.tapAt(const Offset(400, 180));
    await tester.pump();
    expect(find.byTooltip('Close media'), findsOneWidget);
    expect(find.byTooltip('Play'), findsOneWidget);
  });

  testWidgets('the overlaid controls play and seek', (tester) async {
    _screen(tester, _landscape);
    final log = await openViewer(tester);
    debugDefaultTargetPlatformOverride = null;

    await tester.tap(find.byTooltip('Play'));
    await tester.pump();
    expect(log, contains('play'));
    expect(find.byTooltip('Pause'), findsOneWidget);
    await tester.tap(find.byType(Slider));
    await tester.pump();
    expect(log.any((event) => event.startsWith('seek ')), isTrue);
  });

  testWidgets('turning the phone keeps the same player', (tester) async {
    _screen(tester, _portrait);
    final log = await openViewer(tester);
    expect(find.byType(AppBar), findsOneWidget);
    final portrait = tester.getSize(find.byKey(_videoKey));
    expect(portrait.width, 360);

    _screen(tester, _landscape);
    await tester.pump();
    expect(tester.getSize(find.byKey(_videoKey)), const Size(640, 360));

    _screen(tester, _portrait);
    await tester.pump();
    debugDefaultTargetPlatformOverride = null;
    expect(tester.getSize(find.byKey(_videoKey)), portrait);
    expect(find.byTooltip('Close media'), findsOneWidget);
    expect(log.where((event) => event == 'initialize'), hasLength(1));
    expect(log, isNot(contains('dispose')));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a tablet or desktop window keeps the app bar layout', (
    tester,
  ) async {
    _screen(tester, const Size(1280, 800));
    await openViewer(tester);
    expect(tester.getSize(find.byKey(_videoKey)).height, lessThan(800 - 56));

    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    _screen(tester, _landscape);
    await tester.pump();
    final size = tester.getSize(find.byKey(_videoKey));
    debugDefaultTargetPlatformOverride = null;
    expect(size.height, lessThan(360 - 56));
  });

  testWidgets('a link preview video fills a phone held sideways', (
    tester,
  ) async {
    addTearDown(tester.view.reset);
    _screen(tester, _landscape);
    final controllers = <_LinkController>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showLinkVideoFullScreen(
              context,
              LinkVideo(url: Uri.parse('https://cdn.example.com/video.mp4')),
              FakeMediaBackend(),
              controllerFactory: (_) {
                final controller = _LinkController();
                controllers.add(controller);
                return controller;
              },
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(controllers, hasLength(1));
    expect(tester.getSize(find.byKey(_videoKey)), const Size(640, 360));
    expect(find.byType(AppBar), findsNothing);

    // Portrait keeps the app bar, and the same player carries on.
    _screen(tester, _portrait);
    await tester.pump();
    expect(find.byType(AppBar), findsOneWidget);
    expect(tester.getSize(find.byKey(_videoKey)).width, 360);
    expect(controllers, hasLength(1));

    _screen(tester, _landscape);
    await tester.pump();
    await tester.tap(find.byTooltip('Close full screen video'));
    await tester.pumpAndSettle();
    debugDefaultTargetPlatformOverride = null;
    expect(find.text('open'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the system bars come back whenever the video is not '
      'full screen', (tester) async {
    addTearDown(tester.view.reset);
    _screen(tester, _portrait);
    final log = <String>[];
    final backend = FakeMediaBackend()
      ..original = (id) => DownloadedAttachment(
        name: 'clip.mp4',
        mimeType: 'video/mp4',
        bytes: Uint8List.fromList([1, 2, 3]),
      );
    final entries = [mediaEntry('v', EntryKind.video, body: 'clip.mp4')];
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => MediaViewerPager(
                  backend: backend,
                  roomId: roomId,
                  items: mediaViewerItems(
                    backend,
                    roomId,
                    'v',
                    entries: entries,
                  ),
                  fileFactory: (_) async => FakeTempFile(log),
                  playerFactory: (_, _) => _SizedPlayer(log),
                ),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(bars, isEmpty, reason: 'portrait never hides the bars');

    _screen(tester, _landscape);
    await tester.pump();
    expect(bars, [true]);
    _screen(tester, _portrait);
    await tester.pump();
    expect(bars, [true, false]);

    // Closing while still sideways gives the bars back.
    _screen(tester, _landscape);
    await tester.pump();
    await tester.tap(find.byTooltip('Close media'));
    await tester.pumpAndSettle();
    debugDefaultTargetPlatformOverride = null;
    expect(find.text('open'), findsOneWidget);
    expect(bars, [true, false, true, false]);
  });

  testWidgets('closing the link video sideways gives the bars back', (
    tester,
  ) async {
    addTearDown(tester.view.reset);
    _screen(tester, _landscape);
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showLinkVideoFullScreen(
              context,
              LinkVideo(url: Uri.parse('https://cdn.example.com/video.mp4')),
              FakeMediaBackend(),
              controllerFactory: (_) => _LinkController(),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(bars, [true]);
    await tester.tap(find.byTooltip('Close full screen video'));
    await tester.pumpAndSettle();
    debugDefaultTargetPlatformOverride = null;
    expect(bars, [true, false]);
  });
}
