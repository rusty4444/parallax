import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/features/gif/gif_catalog.dart';
import 'package:parallax/features/gif/gif_hooks.dart';
import 'package:parallax/features/gif/gif_picker.dart';
import 'package:parallax/hooks/registry.dart';

import 'gif_fakes.dart';

void main() {
  group('catalogue', () {
    test('parses entries, dedupes ids and rejects unsafe asset paths', () {
      final catalog = GifCatalog.parse(
        jsonEncode({
          'items': [
            {
              'id': 'noto:a',
              'set': 'noto',
              'label': 'One',
              'asset': 'assets/gif/noto/a.gif',
            },
            {
              'id': 'noto:a',
              'set': 'noto',
              'label': 'Duplicate',
              'asset': 'assets/gif/noto/a.gif',
            },
            {
              'id': 'bad',
              'set': 'noto',
              'label': 'Traversal',
              'asset': 'assets/other/x.gif',
            },
            {'label': 'No id', 'asset': 'assets/gif/noto/b.gif'},
            {
              'id': 'fluent:b',
              'set': 'fluent',
              'label': 'Two',
              'asset': 'assets/gif/fluent/b.gif',
              'tags': ['party'],
              'bytes': 12,
            },
          ],
        }),
      );
      expect(catalog.items.map((i) => i.id), ['noto:a', 'fluent:b']);
      expect(catalog.items[1].tags, ['party']);
      expect(catalog.items[1].bytes, 12);
      expect(() => GifCatalog.parse('[]'), throwsFormatException);
      expect(() => GifCatalog.parse('{"items": 4}'), throwsFormatException);
    });

    test('search ranks label prefix, tag prefix, then substrings', () {
      final items = [
        gifFixture(
          'noto:1',
          label: 'Party popper',
          tags: ['tada'],
          categories: ['Activities'],
        ),
        gifFixture('noto:2', label: 'Smiling face with hearts', tags: ['love']),
        gifFixture(
          'noto:3',
          label: 'Partying face',
          tags: ['celebrate'],
          categories: ['Activities'],
        ),
        gifFixture(
          'noto:4',
          label: 'House party',
          tags: ['home'],
          categories: ['Activities'],
        ),
        gifFixture(
          'noto:5',
          label: 'Sparkler',
          tags: ['party-time'],
          categories: ['Activities'],
        ),
      ];
      final catalog = GifCatalog(items);
      expect(catalog.search(''), items);
      final party = catalog.search('PARTY');
      // Label prefixes (Party popper, Partying face) outrank the tag prefix
      // (sparkler: party-time); case-insensitive matching.
      expect(party.first.id, 'noto:1');
      expect(party[1].id, 'noto:3');
      expect(party[2].id, 'noto:5');
      expect(party.map((i) => i.id).toSet(), {
        'noto:1',
        'noto:3',
        'noto:4',
        'noto:5',
      });
      expect(catalog.search('partying').single.id, 'noto:3');
      expect(catalog.search('smileys').single.id, 'noto:2'); // category match
      expect(catalog.search('nothing-here'), isEmpty);
    });
  });

  group('picker sheet', () {
    final items = [
      gifFixture('noto:1f600', label: 'Grinning face'),
      gifFixture(
        'fluent:party-popper',
        set: 'fluent',
        label: 'Party popper',
        tags: ['tada'],
      ),
    ];

    Future<GifPickerHostState> openSheet(WidgetTester tester) async {
      final key = GlobalKey<GifPickerHostState>();
      await tester.pumpWidget(
        GifPickerHost(
          key: key,
          open: (context) => showGifPicker(
            context,
            palette: gifPalette,
            catalog: GifCatalog(items),
            bundle: TestGifBundle(
              strings: const {
                'assets/gif/licenses/noto-cc-by-4.0.txt': 'CC BY 4.0 full text',
                'assets/gif/licenses/fluent-mit.txt': 'MIT full text',
              },
            ),
            previewBuilder: (gif) => ColoredBox(
              key: ValueKey('preview-${gif.id}'),
              color: Colors.teal,
              child: Center(child: Text(gif.id)),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      return key.currentState!;
    }

    testWidgets('shows catalogue entries and resolves a tap', (tester) async {
      final host = await openSheet(tester);
      expect(find.byKey(const ValueKey('gif-noto:1f600')), findsOneWidget);
      expect(
        find.byKey(const ValueKey('gif-fluent:party-popper')),
        findsOneWidget,
      );
      expect(find.text('2 reactions'), findsOneWidget);
      expect(find.text('Noto CC BY 4.0 · Fluent MIT'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('gif-fluent:party-popper')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(host.result, isA<GifItem>());
      expect((host.result! as GifItem).id, 'fluent:party-popper');
    });

    testWidgets('search filters locally and shows an empty state', (
      tester,
    ) async {
      await openSheet(tester);
      await tester.enterText(
        find.byKey(const ValueKey('gif-search-field')),
        'party',
      );
      await tester.pump();
      expect(
        find.byKey(const ValueKey('gif-fluent:party-popper')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('gif-noto:1f600')), findsNothing);

      await tester.enterText(
        find.byKey(const ValueKey('gif-search-field')),
        'zzz-nothing',
      );
      await tester.pump();
      expect(find.textContaining('No reactions match'), findsOneWidget);
    });

    testWidgets('attribution opens full license texts', (tester) async {
      await openSheet(tester);
      await tester.tap(find.byKey(const ValueKey('gif-licenses-link')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.textContaining('CC BY 4.0 full text'), findsOneWidget);
      expect(find.textContaining('MIT full text'), findsOneWidget);
    });

    testWidgets('missing catalogue is reported, not crashed', (tester) async {
      await tester.pumpWidget(
        GifPickerHost(
          open: (context) => showGifPicker(
            context,
            palette: gifPalette,
            bundle: TestGifBundle(),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.textContaining('catalogue isn’t available'), findsOneWidget);
    });
  });

  group('attachment hook', () {
    testWidgets(
      'compose bar offers animated emoji, attachment sheet does not',
      (tester) async {
        final backend = FakeGifBackend();
        late bool inSheet;
        late bool trailing;
        String? label;
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) {
                  final ctx = RoomHookContext(
                    backend: backend,
                    roomId: gifRoomId,
                    palette: gifPalette,
                  );
                  inSheet = composerAttachmentsFor(context, ctx).any(
                    (a) => a.id == 'animated-emoji' || a.id == 'gif-search',
                  );
                  final actions = composerTrailingFor(context, ctx);
                  trailing = actions.any((a) => a.id == 'animated-emoji');
                  label = actions
                      .firstWhere((a) => a.id == 'animated-emoji')
                      .label;
                  return const SizedBox();
                },
              ),
            ),
          ),
        );
        expect(inSheet, isFalse);
        expect(trailing, isTrue);
        expect(label, 'Animated emoji');
      },
    );

    Future<void> pumpSendHost(
      WidgetTester tester,
      Future<void> Function(BuildContext context) send,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: TextButton(
                  onPressed: () => send(context),
                  child: const Text('Send'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Send'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
    }

    TestGifBundle bundleFor(GifItem item) =>
        TestGifBundle(binaries: {item.assetPath: tinyGif});

    testWidgets('queues the bundled GIF as an animated image', (tester) async {
      final backend = FakeGifBackend();
      final ctx = RoomHookContext(
        backend: backend,
        roomId: gifRoomId,
        palette: gifPalette,
      );
      final item = gifFixture('noto:1f600');
      await pumpSendHost(
        tester,
        (context) => sendGifResult(context, ctx, item, bundle: bundleFor(item)),
      );

      expect(backend.queued, hasLength(1));
      final queued = backend.queued.single;
      expect(queued.roomId, gifRoomId);
      expect(queued.media.mimeType, 'image/gif');
      expect(queued.media.name, 'parallax-noto-1f600.gif');
      expect(queued.media.bytes, tinyGif);
    });

    for (final sameAccount in [false, true]) {
      testWidgets(
        'no GIF sent after held load and session change ($sameAccount)',
        (tester) async {
          final backend = FakeGifBackend();
          final ctx = RoomHookContext(
            backend: backend,
            roomId: gifRoomId,
            palette: gifPalette,
          );
          final item = gifFixture('noto:1f600');
          final bundle = bundleFor(item)..gate = Completer<void>();
          final sendFuture = Completer<void>();
          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(
                body: Builder(
                  builder: (context) => Center(
                    child: TextButton(
                      onPressed: () async {
                        await sendGifResult(context, ctx, item, bundle: bundle);
                        if (!sendFuture.isCompleted) sendFuture.complete();
                      },
                      child: const Text('Send'),
                    ),
                  ),
                ),
              ),
            ),
          );
          await tester.tap(find.text('Send'));
          await tester.pump();
          if (sameAccount) {
            backend.signOutAndBackIn();
          } else {
            backend.replaceAccount();
          }
          bundle.gate!.complete();
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 400));
          expect(backend.queued, isEmpty);
          expect(backend.hasSessionListeners, isFalse);
          expect(find.text('Couldn’t send this GIF.'), findsNothing);
          expect(sendFuture.isCompleted, isTrue);
        },
      );
    }

    testWidgets('missing asset is surfaced, nothing queued', (tester) async {
      final backend = FakeGifBackend();
      final ctx = RoomHookContext(
        backend: backend,
        roomId: gifRoomId,
        palette: gifPalette,
      );
      final item = gifFixture('noto:1f600');
      await pumpSendHost(
        tester,
        (context) => sendGifResult(context, ctx, item, bundle: TestGifBundle()),
      );
      expect(backend.queued, isEmpty);
      expect(find.text('Couldn’t send this GIF.'), findsOneWidget);
    });

    testWidgets('outbox failure is surfaced, not swallowed', (tester) async {
      final backend = FakeGifBackend()..failQueue = true;
      final ctx = RoomHookContext(
        backend: backend,
        roomId: gifRoomId,
        palette: gifPalette,
      );
      final item = gifFixture('noto:1f600');
      await pumpSendHost(
        tester,
        (context) => sendGifResult(context, ctx, item, bundle: bundleFor(item)),
      );
      expect(find.text('Couldn’t send this GIF.'), findsOneWidget);
    });

    testWidgets('backends without an outbox send a guarded attachment', (
      tester,
    ) async {
      final backend = PlainGifBackend();
      final ctx = RoomHookContext(
        backend: backend,
        roomId: gifRoomId,
        palette: gifPalette,
      );
      final item = gifFixture('noto:1f600');
      await pumpSendHost(
        tester,
        (context) => sendGifResult(context, ctx, item, bundle: bundleFor(item)),
      );
      expect(backend.attachments, hasLength(1));
      final sent = backend.attachments.single;
      expect(sent.roomId, gifRoomId);
      expect(sent.file.name, 'parallax-noto-1f600.gif');
      expect(sent.file.mimeType, 'image/gif');
      expect(await sent.file.readAsBytes(), tinyGif);
    });
  });
}
