import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/features/media/media_limits.dart';
import 'package:parallax/features/media/room_media_limit.dart';

void main() {
  Map<String, Object?> features(Map<String, Object?> file) => {'file': file};

  test('a chat without published limits uses the app limit', () {
    expect(mediaLimitFromFeatures(const [], 'video/mp4'), maxAttachmentBytes);
  });

  test('the limit is the one for the attachment type', () {
    final messenger = [
      features({
        'm.video': {'max_size': 25000000},
        'm.image': {'max_size': 8000000},
        'm.file': {'max_size': 20000000},
      }),
    ];
    expect(mediaLimitFromFeatures(messenger, 'video/mp4'), 25000000);
    expect(mediaLimitFromFeatures(messenger, 'IMAGE/png'), 8000000);
    expect(mediaLimitFromFeatures(messenger, 'application/pdf'), 20000000);
    expect(
      mediaLimitFromFeatures(messenger, 'audio/mp4'),
      maxAttachmentBytes,
      reason: 'nothing published for audio',
    );
  });

  test('a larger network limit never raises the app limit', () {
    final whatsapp = [
      features({
        'm.video': {'max_size': 2097152000},
      }),
    ];
    expect(mediaLimitFromFeatures(whatsapp, 'video/mp4'), maxAttachmentBytes);
  });

  test('malformed limits are ignored', () {
    for (final bad in <Object?>['25', 0, -1, null, 1.5]) {
      expect(
        mediaLimitFromFeatures([
          features({
            'm.video': {'max_size': bad},
          }),
        ], 'video/mp4'),
        maxAttachmentBytes,
      );
    }
    expect(
      mediaLimitFromFeatures([
        {'file': 'none'},
        features({'m.video': 7}),
      ], 'video/mp4'),
      maxAttachmentBytes,
    );
  });
}
