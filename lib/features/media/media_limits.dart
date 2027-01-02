/// Largest attachment Parallax sends, and the largest it opens or plays.
///
/// Payloads are held in memory while they are encrypted and uploaded, so this
/// is a device limit, not a server one. A chat can allow less: see
/// `room_media_limit.dart`.
const maxAttachmentBytes = 100 * 1024 * 1024;

/// Most attachment data staged or waiting to send at once.
const maxPendingAttachmentBytes = 200 * 1024 * 1024;

/// Largest video accepted for compression. The source stays on disk; only the
/// compressed result has to fit [maxAttachmentBytes].
const maxVideoSourceBytes = 2 * 1024 * 1024 * 1024;

/// Largest document parsed for the built-in viewer.
const maxDocumentBytes = 25 * 1024 * 1024;
