// "What's new" dialog: shows the current version's release notes once per
// install on the home screen. Notes are only shipped for versions with
// user-facing highlights; versions without an entry never show a dialog.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/app_localizations.dart';
import 'about_screen.dart' show parallaxVersion;

/// Keep in step with `version:` in pubspec.yaml and CHANGELOG.md.
const whatsNewNotes = <String, List<String>>{
  '1.10.1': [
    'Calls open again instead of stopping at “Something went wrong”.',
    'Videos and files can be up to 100 MB. Longer videos are compressed to '
        'fit, and a video that comes out slightly too big is compressed again '
        'instead of being refused.',
    'In bridged chats, videos are compressed to the size the other network '
        'accepts.',
    'Sending a large video no longer closes the app on some devices.',
    'Synapse server administrators can manage users, rooms, reports and '
        'media in Settings under Server management.',
    'Mentions in bridged groups offer every member.',
    'Jitsi calls, call notifications with Answer and Decline, and more '
        'translations, added since 1.8.13.',
  ],
  '1.10.0': [
    'Videos and files can be up to 100 MB. Longer videos are compressed to '
        'fit, and a video that comes out slightly too big is compressed again '
        'instead of being refused.',
    'In bridged chats, videos are compressed to the size the other network '
        'accepts.',
    'Sending a large video no longer closes the app on some devices.',
    'Synapse server administrators can manage users, rooms, reports and '
        'media in Settings under Server management.',
    'Mentions in bridged groups offer every member.',
    'Jitsi calls, call notifications with Answer and Decline, and more '
        'translations, added since 1.8.13.',
  ],
  '1.9.3': ['Dependency and security updates, including Media3 1.11.2.'],
  '1.9.2': ['Dependency and security updates, including Media3 1.11.2.'],
  '1.9.1': ['Dependency and security updates, including Media3 1.11.2.'],
  '1.9.0': [
    'More of the interface is translated into Spanish, French, German, '
        'Portuguese, Italian, Dutch, Japanese, Chinese and Russian.',
    'Join existing Jitsi calls from a room banner or its widget list. '
        'Calls requiring unsupported sign-in open in your browser.',
    'Android calls gain Answer and Decline notifications, lock-screen '
        'controls, picture-in-picture and an audio output picker.',
  ],
  '1.8.13': [
    'Links shared one after another stay tappable. When someone sends '
        'several posts or videos in a row through a bridge such as '
        'Messenger, each now shows as its own picture with its link '
        'underneath, instead of a photo grid with no links.',
  ],
  '1.8.12': [
    'Dependency and security updates: vodozemac 0.10.0 and the matrix SDK '
        '18.0.0 now keep encrypted message handling current.',
    'Build tooling updates: Gradle 9.9.4, AGP 9.5.3 and Kotlin 2.5.0, with '
        'androidx.car.app 1.8.0.',
  ],
  '1.8.11': [
    'In bridged chats (WhatsApp, Messenger, Google Messages and others), tap '
        'an edited message\u2019s \u201c(edited)\u201d marker to see its edit '
        'history, or tap a deleted message to see what it said before it was '
        'removed.',
    'Earlier versions are kept on your device, so a deleted message can still '
        'be read here even after it is removed elsewhere. Native Matrix chats '
        'are unchanged.',
  ],
  '1.8.10': [
    'A video opened full screen now fills the screen when you turn your '
        'phone sideways. Tap the video to hide or show the controls.',
    'A failed settings change is now retried instead of being lost.',
  ],
  '1.8.8': [
    'On Windows, the Edit and Refresh buttons on Room info and the other '
        'room settings pages no longer sit under the window\'s minimise '
        'and close buttons.',
  ],
  '1.8.7': [
    'A Google Messages invitation now joins the chat it belongs to, so the '
        'conversation shows in your message list instead of only as a '
        'notification.',
  ],
  '1.8.6': [
    'On a computer you can now drag files from your file manager onto the '
        'Parallax window to attach them to the message box.',
    'Drop up to 10 files at once, 20 MB each. If no message box is open, '
        'you can pick which chat to send them to.',
  ],
  '1.8.4': [
    'New chats, including ones from Google Messages, stay in your message '
        'list. Accept or decline them there.',
    'An invitation notification has Accept and Reject. Tapping it opens '
        'that chat, with the same buttons.',
  ],
  '1.8.3': [
    'On a computer you can now paste copied files into a chat: copy videos, '
        'documents or pictures in your file manager, then paste into the '
        'message box to attach them.',
    'Paste several files at once, or keep pasting to add more. Each one '
        'shows in a strip above the message box, where you can remove any '
        'of them before sending.',
  ],
  '1.8.2': [
    'Animated emoji: a new clapperboard button beside the microphone opens '
        'more than 3,000 animated reactions from Google Noto and Microsoft '
        'Fluent, including skin-tone variants.',
    'Search by name or tag, then tap a reaction to send it as an animated '
        'picture. It works offline for everyone — no accounts, keys or '
        'setup — and reactions are encrypted in encrypted chats.',
    'Artwork credits and full licences (Noto CC BY 4.0, Fluent MIT) are '
        'linked at the bottom of the picker.',
  ],
};

const seenVersionKey = 'whatsNewSeenVersion';
bool _showing = false;

/// Opt-in set by real app startup. Test harnesses and embedded screens leave
/// this false so their navigation is never covered by a release-notes dialog.
bool whatsNewAutoShowEnabled = false;

/// Shows the dialog when [parallaxVersion] has notes that this install has
/// not seen yet. Safe to call on every home-screen frame: notes are marked
/// seen after the dialog is dismissed, and overlapping calls are ignored.
Future<void> maybeShowWhatsNew(BuildContext context) async {
  if (_showing) return;
  _showing = true;
  try {
    final notes = whatsNewNotes[parallaxVersion];
    if (notes == null) return;
    final prefs = await SharedPreferences.getInstance();
    if (!context.mounted) return;
    if (prefs.getString(seenVersionKey) == parallaxVersion) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final l10n = ParallaxLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(
            l10n.t('home_whats_new_title', {'version': parallaxVersion}),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final note in notes)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      '•  $note',
                      style: const TextStyle(height: 1.4),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.t('common_got_it')),
            ),
          ],
        );
      },
    );
    await prefs.setString(seenVersionKey, parallaxVersion);
  } catch (_) {
    // Cosmetic release notes: a storage or UI failure stays silent.
  } finally {
    _showing = false;
  }
}
