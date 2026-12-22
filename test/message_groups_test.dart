import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/chat_backend.dart';
import 'package:parallax/message_groups.dart';

void main() {
  final start = DateTime.utc(2026, 10, 20, 12);
  ChatEntry image(int minutes, {String sender = '@a:server'}) => ChatEntry(
    id: 'image-$minutes-$sender',
    sender: sender,
    body: 'photo',
    time: start.add(Duration(minutes: minutes)),
    mine: false,
    isImage: true,
  );
  ChatEntry text(int minutes) => ChatEntry(
    id: 'text-$minutes',
    sender: '@a:server',
    body: 'hello',
    time: start.add(Duration(minutes: minutes)),
    mine: false,
  );

  test('groups two, three and four contiguous photos, bounded at four', () {
    final groups = groupTimeline([for (var i = 0; i < 9; i++) image(i)]);
    expect(groups.map((g) => g.entries.length).toList(), [4, 4, 1]);
    expect(groups.map((g) => g.isGallery).toList(), [true, true, false]);
  });

  test('text, sender and elapsed time split galleries', () {
    final groups = groupTimeline([
      image(0),
      image(1),
      text(2),
      image(3),
      image(4, sender: '@b:server'),
      image(10, sender: '@b:server'),
    ]);
    expect(groups.map((g) => g.entries.length).toList(), [2, 1, 1, 1, 1]);
    expect(groups[0].entries.first.id, 'image-0-@a:server');
  });

  test('captioned photos stay single so their links can be tapped', () {
    // The Messenger bridge sends a shared video as its picture captioned
    // with the link (MSC2530: body differs from filename).
    ChatEntry shared(int minutes, String link) => ChatEntry(
      id: 'shared-$minutes',
      sender: '@a:server',
      body: link,
      time: start.add(Duration(minutes: minutes)),
      mine: false,
      isImage: true,
      content: {'filename': 'picture-$minutes.jpg', 'body': link},
    );
    ChatEntry named(int minutes) => ChatEntry(
      id: 'named-$minutes',
      sender: '@a:server',
      body: 'photo.jpg',
      time: start.add(Duration(minutes: minutes)),
      mine: false,
      isImage: true,
      content: const {'filename': 'photo.jpg', 'body': 'photo.jpg'},
    );
    final groups = groupTimeline([
      shared(0, 'https://example.org/share/v/one/'),
      shared(2, 'https://example.org/share/v/two/'),
      image(3),
      image(4),
      shared(5, 'https://example.org/share/v/three/'),
      named(6),
      named(7),
    ]);
    expect(groups.map((g) => g.entries.length).toList(), [1, 1, 2, 1, 2]);
    expect(groups.map((g) => g.isGallery).toList(), [
      false,
      false,
      true,
      false,
      true,
    ]);
  });
}
