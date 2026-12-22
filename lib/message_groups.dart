import 'chat_backend.dart';

class MessageGroup {
  MessageGroup(List<ChatEntry> entries) : entries = List.unmodifiable(entries);

  final List<ChatEntry> entries;
  bool get isGallery => entries.length > 1 && entries.first.isImage;
}

/// MSC2530: the body is a caption only beside a different `filename`. Same
/// rule as `MediaInfo.caption`.
bool _hasCaption(ChatEntry entry) {
  final filename = entry.content['filename'];
  if (filename is! String || filename.trim().isEmpty) return false;
  final text = entry.body.trim();
  return text.isNotEmpty && text != filename.trim();
}

/// Group only consecutive photos from the same sender, never across a text
/// message or a time gap. A five-photo run becomes a grid of four plus one.
///
/// A captioned photo stays a bubble of its own: the grid has no room for
/// captions, and the Messenger bridge sends each shared post or video as its
/// picture captioned with the link, which a grid would hide.
List<MessageGroup> groupTimeline(List<ChatEntry> messages) {
  final groups = <MessageGroup>[];
  var index = 0;
  while (index < messages.length) {
    final first = messages[index];
    if (!first.isImage || _hasCaption(first)) {
      groups.add(MessageGroup([first]));
      index++;
      continue;
    }
    final images = <ChatEntry>[first];
    while (images.length < 4 && index + images.length < messages.length) {
      final next = messages[index + images.length];
      final gap = next.time.difference(images.last.time);
      if (!next.isImage ||
          _hasCaption(next) ||
          next.sender != first.sender ||
          gap.isNegative ||
          gap > const Duration(minutes: 5)) {
        break;
      }
      images.add(next);
    }
    groups.add(MessageGroup(images));
    index += images.length;
  }
  return groups;
}
