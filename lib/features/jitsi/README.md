# Jitsi calls module

Joins legacy Matrix room Jitsi call widgets (`im.vector.modular.widgets` and
`m.widget` with `type` `jitsi` or `m.jitsi`) in an in-app WebView without
adding a Jitsi SDK dependency.

## Pieces

| File | Role |
|---|---|
| `jitsi_widget.dart` | Validates Jitsi widget state events, `domain`, `conferenceId`, builds the conference `#config...&userInfo.displayName=...` URL, and checks allowed navigation targets. |
| `jitsi_features.dart`, `matrix_jitsi_features.dart` | `JitsiFeatures` interface and Matrix implementation reusing `WidgetsFeatures`. |
| `jitsi_trust_store.dart` | Persists Jitsi server domains the user has confirmed joining (`SharedPreferences`). |
| `jitsi_web_host.dart`, `windows_jitsi_web_host.dart` | Sandboxed WebView host (`webview_flutter` on Android/iOS/macOS, `webview_windows` on Windows) with domain navigation confinement and mic/camera permission gating. |
| `jitsi_call_screen.dart` | Full-screen call host with wake lock, permission checks, hang-up/back leave confirmation, clean WebView disposal, and "Open in browser" fallback. |
| `jitsi_join.dart` | Coordinates first-join domain confirmation, JWT fallback prompt, and opening `JitsiCallScreen`. |
| `jitsi_banner.dart`, `jitsi_hooks.dart` | Room banner matching `OngoingCallBanner`, registered via `lib/hooks/registry.dart`. |
| `jitsi_strings.dart` | Localised strings (en, es, fr, de, pt, it, nl, ja, zh, ru) keyed by `ParallaxLocalizations`. |

## Security notes

- HTTPS only. Plain host names only for `domain` (no scheme, userinfo, path,
  query, fragment, port, IPv6 literals, `.local`/`.localhost`, or private/reserved
  IPv4 ranges).
- `conferenceId` is restricted to URL-safe single-segment characters
  (`[A-Za-z0-9._~-]+`, rejecting `.` and `..`).
- First join on each Jitsi domain requires explicit user confirmation naming
  the domain.
- WebView navigation stays strictly on `https://<domain>` (no off-domain
  redirects, no popup windows, no file/content/geolocation access on Android).
- Widgets with `auth: openidtoken-jwt` do not receive OpenID tokens or Matrix
  access tokens; Parallax states sign-in is unsupported and offers "Open in
  browser".
- Matrix access tokens are never passed to the WebView or URL.

## Known gaps

- Creating new Jitsi calls is out of scope (Element Call remains Parallax's call
  creator).
- `auth: openidtoken-jwt` Jitsi deployments cannot authenticate inside the
  in-app WebView and fall back to opening in the external browser.
- Live calls against a production Jitsi server on physical Android, iOS, macOS,
  and Windows devices are built but not live-tested in this environment.
