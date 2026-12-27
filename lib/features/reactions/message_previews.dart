import '../../chat_backend.dart';
import '../../l10n/app_localizations.dart';

const _previewLimit = 200;
final _whitespace = RegExp(r'\s+');

/// One-line plain-text preview of a message (pinned banner, forward lists).
String messagePreviewText(ChatEntry entry, [ParallaxLocalizations? l10n]) {
  final t = l10n ?? ParallaxLocalizations.current;
  final body = entry.body.replaceAll(_whitespace, ' ').trim();
  String withBody(String label) =>
      body.isEmpty || body == label ? label : '$label: $body';
  final text = switch (entry.kind) {
    EntryKind.redacted => t.t('common_message_removed'),
    EntryKind.undecryptable => t.t('reactions_preview_undecryptable'),
    EntryKind.image => t.t('reactions_preview_image'),
    EntryKind.video => t.t('reactions_preview_video'),
    EntryKind.audio => withBody(t.t('reactions_preview_audio')),
    EntryKind.voice => t.t('reactions_preview_voice'),
    EntryKind.file => withBody(t.t('reactions_preview_file')),
    EntryKind.sticker => t.t('reactions_preview_sticker'),
    EntryKind.location => t.t('reactions_preview_location'),
    EntryKind.poll => withBody(t.t('reactions_preview_poll')),
    EntryKind.emote => '* ${entry.senderLabel} $body',
    _ => body,
  };
  final runes = text.runes;
  return runes.length > _previewLimit
      ? '${String.fromCharCodes(runes.take(_previewLimit))}…'
      : text;
}
