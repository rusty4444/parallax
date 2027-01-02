# Parallax

![Parallax](assets/parallax_icon.png)

Parallax is a messaging app for [Matrix](https://matrix.org), written in Flutter and separate from the Element X fork. It was previously called MatriXpress. One codebase builds the Android, Windows, iPhone, iPad and Mac apps.

- **Android:** [Google Play](https://play.google.com/store/apps/details?id=net.samrussell.parallax)
- **Windows:** [Microsoft Store](https://apps.microsoft.com/detail/9PJW27BX8QH5)
- **iPhone, iPad and Mac:** submitted to the App Store and waiting for review.

The store builds are a small one-off purchase. This repository is the same code, under the AGPL (see [Licence](#licence)). The [Windows port](docs/windows-port.md) notes document the desktop feature mapping and build.

The logo shows three message bubbles offset like layers, in crimson, vermilion and amber, to suggest the parallax effect. The default **Parallax** theme uses those colours on a dark ink background. **Parallax Day** is the light version, and the older Ultraviolet, Afterglow and Daybreak palettes are still available. Settings can switch between the two Parallax themes automatically to follow the system's light or dark mode.

## Features

Parallax covers the features Element X Android v26.11.0 turns on by default, plus its own extras. [docs/element-x-parity.md](docs/element-x-parity.md) is the row-by-row record of what is built, partial or missing.

- **Signing in:** choose matrix.org or another homeserver, then sign in with a password, OIDC/MAS or SSO, or by scanning a QR code from a device that is already signed in. After signing in, confirm your identity with another device or your recovery key.
- **Security:** emoji verification, warnings when someone's identity changes, key storage, recovery key set-up and change, identity reset, and a PIN or biometric app lock.
- **Chat list:** filters for unread, people, rooms, favourites, low priority and invites. Mention badges, a long-press menu (read/unread, favourite, low priority, mute, copy link, leave), a Spaces switcher, and "decline and block" for invites.
- **Timeline:** formatted messages, links and mention pills; sender avatars, day separators, readable room changes, read receipts and typing notifications.
- **Reacting and sharing messages:** reactions in encrypted rooms with a full emoji picker, forwarding, pinned messages, polls, static location sharing, threads with a thread list, and jumping to a specific message.
- **Media:** voice messages with waveforms, inline audio and video, stickers, animated GIF/WebP, a swipeable media viewer, a per-room media gallery, optimised image uploads, and sending or recording videos (compressed to 720p on the phone when they're over 100 MB or the chat's own limit, with a poster frame). PDF, Word, Excel, PowerPoint, Markdown, CSV and text files open in a built-in viewer and show their first lines (for a PDF, the top of its first page) in the timeline.
- **Rooms:** start a chat; create private, ask-to-join or public rooms; join by address. Room info covers editing, per-room notifications, security and privacy, roles and permissions, members, join requests, reporting and leaving. User profiles let you message, verify, block and moderate.
- **Calls:** Element Call embedded in the app, with a call button, an ongoing-call banner, call items in the timeline and ringing while the app is open.
- **Notifications and links:** notifications on by default with no opt-in, through UnifiedPush when a distributor such as ntfy is installed or Parallax's own background connection otherwise (no Google needed), optional Firebase delivery, and global notification settings. Share into Parallax from other apps, with your recent chats suggested in Android's share menu, and open matrix.to or `matrix:` links in Parallax.
- **Android Auto:** message notifications are read aloud in the car with voice Reply and Mark as read, and Parallax's car screen lists your recent chats to play, answer and mark read. Locked chats never reach the car. See [docs/android-auto.md](docs/android-auto.md), including why the car screen is left out of Play production builds.
- **Search:** an on-device search index of your encrypted history alongside server search.
- **Account and settings:** several accounts with a switcher (Settings → Account → Switch or add account), profile, sessions, blocked users, account management, sign out (warns if key backup isn't on) and account deactivation.
- **Spaces and keys:** Space administration (create, add and order rooms) and room key export and import.
- **Parallax extras:** custom emoji and sticker packs, room backgrounds, per-room bubble colours (yours and theirs, with automatic or custom text colour), an app font for every screen (16 bundled fonts or your device's own, in Settings → Appearance), with the theme, font, bubble colours and backgrounds synced to your other devices through your Matrix account, chat themes (colours and a background) shared with the other Parallax users in a chat, message fonts chosen in the compose box (other Parallax users see them; other apps show the default font), Messenger-style reactions on the bubble's bottom edge, photo-grid bubbles, avatar collages, double-tap heart, a durable outbox with retry, a choice of palettes, and encrypted drafts.

Ideas from other messaging apps after parity are in [docs/feature-ideas.md](docs/feature-ideas.md).

## Apple platforms (iPhone, iPad, iPhone Fold, Mac)

The same Dart codebase runs on iOS, iPadOS and macOS, including the shared Windows desktop and Android tablet layout improvements. Android retains its existing platform integrations.

- **Adaptive layout.** The shared tablet/foldable two-pane layout (`lib/two_pane.dart`): windows at least 600 pt wide and 480 pt tall — iPad landscape, the iPhone Fold unfolded, and Mac windows — show the room list beside the open chat, with a drag-resizable divider (persisted width, double-click resets) and hinge-aware splitting on foldables. Folding/unfolding or resizing keeps the open chat on screen, moving it between the detail pane and a full-screen route. iPhone and the Fold's outer screen keep the phone flow.
- **Desktop UX on Mac.** The native title bar is hidden and blended into the theme gradient (traffic lights kept). The wide inbox and embedded chat headers sit flush at the top; narrow windows and secondary screens reserve space below the native controls. The inbox header reflows at narrow pane widths. Right-click opens the message action menu, message text is drag-selectable (Cmd+C copies), Enter sends (Shift+Enter newline) and Cmd+V pastes clipboard images and copied files (several at once) — the same desktop behaviour as the Windows port.
- **Fonts and styling.** Apple uses the same bundled Space Grotesk font, theme typography, larger desktop inbox branding, cutout login logo and continuous background gradient as Windows and Android. No downloaded system font is required.
- **Feature parity.** Sign-in (password/OIDC/SSO), verification and recovery, E2EE (vodozemac builds for iOS and macOS), the timeline, reactions, threads, polls, spaces, media, voice messages, Element Call (WKWebView on both platforms), file previews and the on-device search index all run from the shared code. PDF previews use PDFium through `pdfx` instead of Android's isolated PdfRenderer process, with the same timeouts and pixel caps. Video probing/compression uses AVFoundation behind the same `parallax/video` channel.
- **Notifications.** The built-in delivery shows notifications fetched and decrypted on the device while Parallax is running, with Reply / Mark as read / copy actions. iOS and macOS do not allow Android's persistent foreground-service connection, and UnifiedPush/Firebase delivery are Android-only for now, so notifications do not arrive while the app is fully closed. This is stated in Settings → Notifications on the device.
- **Secure window.** While a recovery secret is shown, iOS covers the app-switcher snapshot with an overlay (screenshots while active cannot be blocked on iOS); macOS excludes the window from screen capture and sharing.
- **Database.** iOS uses sqflite; macOS uses sqlite3 via FFI (`sqflite_common_ffi` + `sqlite3_flutter_libs`). The SDK database is inside the app sandbox (macOS App Sandbox enabled) with no SQLCipher layer, as on Android.

The iPhone, iPad and Mac versions have had less live testing than Android and Windows, and are not on the App Store yet.

## Status and known gaps

Parallax is released on Google Play and the Microsoft Store. It is a one-person project. The automated tests and the store releases are engineering checks, not a security audit, and the [parity ledger](docs/element-x-parity.md) lists the live two-device tests that are still outstanding.

Known gaps:

- **Languages:** only the settings menus are translated, into 10 languages. The rest of the app is in English.
- **Calls:** calls use Element Call, which needs a homeserver with MatrixRTC. Legacy 1:1 Matrix calls and Jitsi conferences are not supported.
- **Apple platforms:** notifications do not arrive while the app is fully closed.
- **Sync:** Parallax uses standard Matrix sync, not sliding sync.

The SDK database relies on Android's app sandbox and device encryption, with app backup disabled; there's no SQLCipher layer on top. The on-device search index is stored the same way, is deleted when you sign out, and can be turned off in Settings. Saved thumbnails stay encrypted for encrypted chats and are deleted when you sign out. See [security and privacy](docs/security-and-privacy.md).

## Code layout

Core screens (room, timeline, room info, settings and the app shell) expose extension points. Each feature lives in its own module under `lib/features/`. Feature modules send timeline events through one guarded path, which applies the encryption and recipient-trust checks. See [docs/parity/architecture.md](docs/parity/architecture.md).

## Source and APKs

The source code is public at <https://github.com/rusty4444/parallax>, with a `vX.Y.Z` tag for every release. Day-to-day development, issues and CI happen on Sam's own Gitea (`http://192.168.68.247:3300/rusty4444/parallax`, git.samprim.net); `main` and the release tags are copied to GitHub. The public history had private test data removed, so its commit hashes don't match Gitea's.

To report a problem, use About → Report a problem in the app, or email <sam@samrusselltech.net>.

`.gitea/workflows/android-apk.yml` checks and builds each push. Pushes to `main` also publish a per-commit prerelease APK (`build-<12-character SHA>`). It runs on Sam's Mac as the self-hosted Gitea Actions runner `sam-mac-parallax` (label `parallax-android`, LaunchAgent `ai.hermes.gitea-runner`), so the Mac needs to be awake for builds to run.

The app ID is **`net.samrussell.parallax`**. Store builds are signed with the release key for each store. The per-commit APKs from CI are test builds signed with a personal debug certificate (SHA-256 `2E:1C:94:…:EF:F7`). They update one another in place, but Android will not install a test build over a store build, or a store build over a test build.

## Build

Requirements: Flutter 3.44.0, JDK 17, Android SDK 36 / NDK 28.2.13676358, and `rustup` with the Android targets (for the encryption plugin).

```sh
export JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home
export PATH="$JAVA_HOME/bin:$HOME/.cargo/bin:$PATH"
flutter pub get
flutter analyze
flutter test
flutter build apk --release --target-platform android-arm64 --split-per-abi --build-number=30010
```

For a visual check without a device, run `PARALLAX_SCREENSHOT_DIR=/tmp/shots flutter test test/visual`. It renders the login, inbox and room screens in both Parallax themes.

To regenerate the launcher and notification icons, run `python3 tools/generate_icon.py` (requires Pillow).

### iOS / macOS

Requirements: Xcode (with the iOS SDK), CocoaPods, and `rustup` with the Apple targets (for the encryption plugin):

```sh
rustup target add aarch64-apple-ios aarch64-apple-ios-sim aarch64-apple-darwin
flutter pub get
(cd ios && pod install)
flutter build ios --release --no-codesign   # device build; sign in Xcode to install
flutter build ios --simulator               # simulator build
flutter build macos --release
```

The bundle ID is `net.samrussell.parallax` on both platforms. The OIDC redirect scheme `net.samrusselltech.parallax` and the `matrix:` link scheme are registered in the runners; native Swift handlers for video tools, permissions, the secure window, link intents and macOS clipboard images live in `apple/ParallaxApple.swift`. Run `bash apple/tests/run_clipboard_tests.sh` for the native clipboard channel regressions; see [the native test guide](apple/tests/README.md).

Verified with Xcode 27.2 / Flutter 3.44: the macOS release build runs (login screen, Matrix client and local storage initialise); the iOS simulator build installs and launches. Two toolchain workarounds are committed: iOS/macOS builds are arm64-only (`ARCHS = arm64` in the runners' xcconfigs) because Xcode 27's `lipo` rejects Flutter 3.44's multi-arch `-verify_arch` call, and the Podfiles raise pod deployment targets to the runners' floors (iOS 15 / macOS 13). Flutter 3.44 integrates the plugins through Swift Package Manager; CocoaPods carries only the engine pod. macOS secure storage uses the login keychain for ad-hoc local builds (see the security doc).

### Windows

On a Windows machine with Visual Studio 2022 (Desktop development with C++ workload), Flutter 3.44.0, Git and Rust (MSVC):

```powershell
flutter pub get
flutter build windows --release
```

The portable app is `build\windows\x64\runner\Release\`. Video compression needs `ffmpeg.exe`/`ffprobe.exe` next to the executable. See [docs/windows-port.md](docs/windows-port.md) for the feature mapping, runtime layout and known gaps.

## Licence

Copyright © 2026 Sam Russell.

Parallax is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version. See [LICENSE](LICENSE).

This applies to every version of Parallax, including releases and commits made before the LICENSE file was added.

Parallax is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU Affero General Public License for more details.

Under section 7(e) of the licence, it grants no rights to the Parallax name or logo. If you publish a modified version, give it a different name and icon.

### Third-party licences

The `matrix` Dart SDK and the `vodozemac` and `flutter_vodozemac` encryption packages are licensed under the AGPL-3.0, which is why Parallax uses the same licence. The other dependencies use the MIT, BSD, Apache-2.0 or (for `dbus`) MPL-2.0 licences; the app's licences page lists them all.

The bundled Space Grotesk font is licensed under the SIL Open Font License 1.1 (`assets/fonts/OFL.txt`). The message fonts (DM Serif Display, Indie Flower, Pacifico, Lobster, Comic Neue, Space Mono, Press Start 2P and Bangers) and the app fonts (Figtree, Outfit, Manrope, Karla, Nunito, Quicksand, Josefin Sans, Atkinson Hyperlegible Next, Lexend, Lora, Libre Baskerville, Bitter, JetBrains Mono and Caveat), taken from the [google/fonts](https://github.com/google/fonts) repository, are also under the SIL Open Font License 1.1. Each family's licence and copyright notice is in `assets/fonts/licenses/` and on the app's licences page. Map tiles are © OpenStreetMap contributors.

Parallax was built with AI-assisted implementation and review. Automated tests and an installable APK are engineering checks, not a security certification or proof that it works with other Matrix clients.
