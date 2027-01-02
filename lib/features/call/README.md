# Element Call module

Voice and video calls in Parallax run [Element Call](https://github.com/element-hq/element-call)
in a WebView, driven by a Dart implementation of the Matrix widget API.
Reference: Element X Android v26.11.0 (`features/call`, matrix-rust-sdk
`widget` driver).

## Pieces

| File | Role |
|---|---|
| `call_widget_url.dart` | Builds the widget URL like the Rust SDK (`#?` fragment params, `intent`, `perParticipantE2EE`, `confineToRoom`, `appPrompt=false`, `preload=false`, `header=none`/`hideHeader`, `hideScreensharing`, `fontScale`). |
| `widget_capabilities.dart` | Element X's capability allow-list; grants the requested subset only; declares MatrixRTC membership, ring (`m.rtc.notification`, `org.matrix.msc4075.rtc.notification`, `m.call.notify`, `org.matrix.msc4075.call.notify`) and decline types. |
| `widget_driver.dart` | Widget API host: versions, capabilities, `content_loaded`, `get_openid`, `send_event` (incl. MSC4140 delayed state), `update_delayed_event`, `read_events`, `send_to_device`, live `send_event` / `update_state` / `send_to_device` pushes, Element join/hang-up/close and `io.element.device_mute` sync. |
| `matrix_call_features.dart` | Matrix implementation over `MatrixSdkAccess` + `RoomEventFeatures`, MSC4075 / `m.call.notify` ring filtering (respecting muted rooms and Chat Lock), and MSC4310 remote decline tracking. |
| `call_web_host.dart`, `windows_call_web_host.dart` | WebView / WebView2 host, injected `postMessage` listener (`elementX` channel), same-origin navigation, camera/mic permission gate. |
| `call_screen.dart` | Full-screen call, permission prompt, wake lock, hang-up grace, Android ongoing-call service and Telecom lifecycle, Picture-in-Picture (auto-enter on home/back, Mute/Hang-up actions, chrome collapse/restore), and live audio routing sheet (`AudioOutputSheet`). |
| `call_integration.dart` | Dart MethodChannel bridge to Android `CallIntegration.kt` (CallStyle incoming notification, lock-screen `IncomingCallActivity`, DND-aware ringtone/vibration, self-managed Telecom `ParallaxConnectionService`, `OngoingCallService`, PiP, and audio routing). |
| `call_ui.dart` | Header button, ongoing-call banner, timeline items. |
| `incoming_call_overlay.dart`, `call_ringer.dart` | Foreground and background ringing coordinator, DND/ringer-mode awareness, locked-chat redaction + unlock gate, Android native handoff, and iOS/macOS/Windows background local notifications. |
| `call_strings.dart` | Localised call strings (en, es, fr, de, pt, it, nl, ja, zh, ru) for call controls, audio routing, PiP and native notifications. |
| `call_settings_section.dart` | Element Call URL override and MatrixRTC status. |

## Security notes

- Message-like events go through `RoomEventFeatures.sendRoomEvent` (trust
  approval, fail-closed encryption). Delayed *message* events are refused for
  that reason; only own call-membership **state** may be delayed.
- The widget can write only this device's own `call.member` state keys and
  read only call-related state and side-channel events, never messages.
- In encrypted rooms to-device call keys are always Olm-encrypted, and
  cleartext incoming to-device keys are dropped. Keys addressed to another
  room are dropped.
- Redactions are limited to the user's own events.
- The OpenID token is handed to the widget (Element Call needs it for its
  LiveKit JWT service) and never logged.
- Locked chats (`ChatLockStore`) never reveal caller or room names on incoming
  call notifications, the Android lock-screen incoming-call screen or the
  in-app overlay, and require unlock before joining.

## Known gaps

- iOS, macOS and Windows do not support ringing while the app is closed
  (CallKit / PushKit are not yet integrated; ringing works while the app is
  running in the background through local notifications).
- Picture-in-picture and in-app audio output routing are Android-only
  (`WKWebView` on iOS/macOS and WebView2 on Windows use the system default
  audio output and do not expose a native WebRTC PiP layer).
- Closed-app Firebase Cloud Messaging (FCM) pushes run in the plugin's
  headless Flutter engine where custom app MethodChannels are not attached, so
  they fall back to `flutter_local_notifications` (`CATEGORY_CALL`, full-screen
  intent, Answer/Decline actions, ringtone audio usage and lifetime timeout)
  rather than `CallStyle` + Telecom; built-in foreground-service sync,
  UnifiedPush, and FCM with a live engine use the full native `CallStyle` +
  Telecom path.
- Screen sharing is hidden (Android WebView has no `getDisplayMedia`).
- MSC4039 file download and MSC4533 LiveKit token delegation are not offered;
  Element Call falls back to OpenID. Call servers are looked up for it
  (MSC4515), because current Element Call no longer reads `.well-known`
  itself.
- Element X bundles Element Call; Parallax loads the hosted build
  (`https://call.element.io` by default, overridable in Settings → Advanced →
  Calls or by `.well-known` `io.element.call.url`).
- Live interoperability (two devices, LiveKit focus, real Android Telecom /
  Bluetooth headset / lock-screen hardware) has not been live-tested here.
