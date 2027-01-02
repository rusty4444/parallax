// Per-chat attachment limits. Bridges publish what the other network accepts
// in the `com.beeper.room_features` room state (mautrix bridgev2), for example
// 25 MB for Messenger. Sending more than that would upload fine and then fail
// on the bridge, so the composer sizes attachments to it first.
import 'dart:math' as math;

import 'package:matrix/matrix.dart' as matrix;

import '../../chat_backend.dart';
import '../../room_events.dart';
import 'media_limits.dart';

const roomFeaturesEventType = 'com.beeper.room_features';

/// The most bytes [roomId] takes for a [mimeType] attachment, never more than
/// [maxAttachmentBytes].
int roomMediaLimit(ChatBackend backend, String roomId, String mimeType) {
  if (backend is! MatrixSdkAccess) return maxAttachmentBytes;
  final room = (backend as MatrixSdkAccess).sdkClient?.getRoomById(roomId);
  if (room == null) return maxAttachmentBytes;
  return mediaLimitFromFeatures(
    (room.states[roomFeaturesEventType]?.values ??
            const <matrix.StrippedStateEvent>[])
        .map((event) => event.content),
    mimeType,
  );
}

/// The smallest limit in [features] (one content map per state key) that
/// applies to [mimeType]. Malformed or missing limits are ignored.
int mediaLimitFromFeatures(
  Iterable<Map<String, Object?>> features,
  String mimeType,
) {
  final type = switch (mimeType.toLowerCase().split('/').first) {
    'image' => 'm.image',
    'video' => 'm.video',
    'audio' => 'm.audio',
    _ => 'm.file',
  };
  var limit = maxAttachmentBytes;
  for (final content in features) {
    final files = content['file'];
    if (files is! Map) continue;
    final rules = files[type];
    final size = rules is Map ? rules['max_size'] : null;
    if (size is int && size > 0) limit = math.min(limit, size);
  }
  return limit;
}
