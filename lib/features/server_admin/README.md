# Server management (Synapse admin, Ketesa parity)

This module adds homeserver administration for plain Synapse homeservers inside Parallax, matching the Synapse functions of [Ketesa](https://github.com/etkecc/ketesa).

## Where users find it

Open **Settings**. When the signed-in account is verified as a Synapse server administrator (`GET /_synapse/admin/v1/users/<me>/admin`), a **Server management** category appears alongside **Advanced**. The row is hidden for non-administrators, non-Synapse servers, and sessions without Matrix SDK access, and is refreshed whenever Settings opens.

## Architecture

- `server_admin_api.dart`: `ServerAdminApi` abstract interface and `serverAdminFeaturesOf(ChatBackend)` resolver (cached via `Expando`, returning the backend directly if it implements `ServerAdminApi`).
- `server_admin_models.dart`: immutable models with lenient `fromJson` factories (missing, extra, or mistyped fields never throw; unknown keys are preserved when writing back).
- `synapse_admin_api.dart`: live HTTP client targeting `<homeserver>/_synapse/admin/...` and client-server extensions over a dedicated `http.Client` (separate from `MatrixSendGuard`). Enforces HTTPS (allowing `http` only for loopback hosts), exact-origin bearer tokens, `followRedirects = false`, percent-encoded path segments, soft-logout and session-pinning checks before and after awaits, timeouts, and an 8 MiB response size cap.
- `server_admin_csv.dart`: hand-written RFC 4180 CSV parser, serialiser, Ketesa-compatible user import validator, and `Random.secure()` password/localpart generators.
- `server_admin_hooks.dart`: Settings hook registered in `lib/hooks/registry.dart`.

## Endpoint coverage

Every ✅ Synapse endpoint from Ketesa's `docs/apis.md` is mapped below:

| Endpoint | Method | API method | Screen |
|---|---|---|---|
| `/_synapse/admin/v1/server_version` | GET | `getServerVersion` | Server management home |
| `/_synapse/admin/v1/users/<user_id>/admin` | GET | `isServerAdmin` / `isUserAdmin` | Settings entry gate |
| `/_synapse/admin/v3/users` (fallback `v2/users`) | GET | `listUsers` | Users list |
| `/_synapse/admin/v2/users/<user_id>` | GET | `getUser` | User detail, CSV import |
| `/_synapse/admin/v2/users/<user_id>` | PUT | `upsertUser` | Create user, User detail, CSV import |
| `/_synapse/admin/v1/whois/<user_id>` | GET | `getUserWhois` | User detail → Devices |
| `/_synapse/admin/v1/deactivate/<user_id>` | POST | `deactivateUser` | User detail → Security, Users bulk |
| `/_synapse/admin/v1/suspend/<user_id>` | PUT | `setUserSuspended` | User detail → Profile |
| `/_synapse/admin/v1/reset_password/<user_id>` | POST | `resetPassword` | User detail → Security |
| `/_synapse/admin/v1/users/<user_id>/joined_rooms` | GET | `getUserJoinedRooms` | User detail → Rooms |
| `/_synapse/admin/v1/users/<user_id>/memberships` | GET | `getUserMemberships` | User detail → Rooms |
| `/_synapse/admin/v1/users/<user_id>/media` | GET | `listUserMedia` | User detail → Media |
| `/_synapse/admin/v1/users/<user_id>/media` | DELETE | `deleteUserMedia` | User detail → Media |
| `/_synapse/admin/v1/users/<user_id>/accountdata` | GET | `getUserAccountData` | User detail → Advanced |
| `/_synapse/admin/v1/users/<user_id>/pushers` | GET | `getUserPushers` | User detail → Advanced |
| `/_synapse/admin/v1/users/<user_id>/override_ratelimit` | GET / POST / DELETE | `getUserRateLimit` / `setUserRateLimit` / `deleteUserRateLimit` | User detail → Advanced |
| `/_synapse/admin/v1/users/<user_id>/login` | POST | `loginAsUser` | User detail → Security (protected by `SecureWindow`) |
| `/_synapse/admin/v1/users/<user_id>/shadow_ban` | POST / DELETE | `shadowBanUser` / `unshadowBanUser` | User detail → Profile |
| `/_synapse/admin/v1/users/<user_id>/_allow_cross_signing_replacement_without_uia` | POST | `allowCrossSigningReplacement` | User detail → Security |
| `/_synapse/admin/v1/users/<user_id>/sent_invite_count` | GET | `getSentInviteCount` | User detail → Profile |
| `/_synapse/admin/v1/users/<user_id>/cumulative_joined_room_count` | GET | `getCumulativeJoinedRoomCount` | User detail → Profile |
| `/_synapse/admin/v1/username_available` | GET | `checkUsernameAvailable` | Create user |
| `/_synapse/admin/v1/auth_providers/<provider>/users/<external_id>` | GET | `findUserByAuthProvider` | Users list → Look up |
| `/_synapse/admin/v1/threepid/<medium>/users/<address>` | GET | `findUserByThreepid` | Users list → Look up |
| `/_synapse/admin/v1/user/<user_id>/redact` | POST | `redactUserEvents` | User detail → Security |
| `/_synapse/admin/v1/user/redact_status/<redact_id>` | GET | `getRedactStatus` | User detail → Security |
| `/_synapse/admin/v2/users/<user_id>/devices` | GET / POST | `listUserDevices` / `createUserDevice` | User detail → Devices |
| `/_synapse/admin/v2/users/<user_id>/devices/<device_id>` | PUT / DELETE | `updateUserDevice` / `deleteUserDevice` | User detail → Devices |
| `/_synapse/admin/v2/users/<user_id>/delete_devices` | POST | `deleteUserDevices` | User detail → Devices |
| `/_synapse/admin/v1/rooms` | GET | `listRooms` | Rooms list |
| `/_synapse/admin/v1/rooms/<room_id>` | GET | `getRoom` | Room detail |
| `/_synapse/admin/v1/rooms/<room_id>/members` | GET | `getRoomMembers` | Room detail → Members |
| `/_synapse/admin/v1/rooms/<room_id>/state` | GET | `getRoomState` | Room detail → State |
| `/_synapse/admin/v1/rooms/<room_id>/messages` | GET | `getRoomMessages` | Room detail → Messages |
| `/_synapse/admin/v1/rooms/<room_id>/timestamp_to_event` | GET | `getEventByTimestamp` | Room detail → Messages (Jump to date) |
| `/_synapse/admin/v1/rooms/<room_id>/context/<event_id>` | GET | `getEventContext` | Room detail → Messages |
| `/_synapse/admin/v1/rooms/<room_id>/hierarchy` | GET | `getRoomHierarchy` | Room detail → Hierarchy (Spaces) |
| `/_synapse/admin/v1/rooms/<room_id>/block` | GET / PUT | `getRoomBlockStatus` / `setRoomBlocked` | Room detail, Rooms list |
| `/_synapse/admin/v2/rooms/<room_id>` | DELETE | `deleteRoom` | Room detail, Rooms bulk |
| `/_synapse/admin/v2/rooms/delete_status/<delete_id>` | GET | `getRoomDeleteStatus` | Room detail |
| `/_synapse/admin/v1/rooms/<room_id_or_alias>/make_room_admin` | POST | `makeRoomAdmin` | Room detail |
| `/_synapse/admin/v1/rooms/<room_id_or_alias>/forward_extremities` | GET / DELETE | `getForwardExtremities` / `deleteForwardExtremities` | Room detail → Extremities |
| `/_synapse/admin/v1/join/<room_id_or_alias>` | POST | `joinUserToRoom` | User detail → Rooms, Room detail |
| `/_synapse/admin/v1/purge_history/<room_id>[/<event_id>]` | POST | `purgeHistory` | Room detail |
| `/_synapse/admin/v1/purge_history_status/<purge_id>` | GET | `getPurgeHistoryStatus` | Room detail |
| `/_synapse/admin/v1/fetch_event/<event_id>` | GET | `fetchEvent` | Fetch event, Event reports |
| `/_synapse/admin/v1/registration_tokens` | GET | `listRegistrationTokens` | Registration tokens |
| `/_synapse/admin/v1/registration_tokens/<token>` | GET / PUT / DELETE | `getRegistrationToken` / `updateRegistrationToken` / `deleteRegistrationToken` | Registration tokens |
| `/_synapse/admin/v1/registration_tokens/new` | POST | `createRegistrationToken` | Registration tokens |
| `/_synapse/admin/v1/room/<room_id>/media` | GET | `getRoomMedia` | Room detail → Media |
| `/_synapse/admin/v1/media/<origin>/<media_id>` | GET | `getMediaInfo` | Media tools |
| `/_synapse/admin/v1/media/<server_name>/<media_id>` | DELETE | `deleteMediaById` | Media tools, User detail → Media, Room detail → Media |
| `/_synapse/admin/v1/media/delete` | POST | `deleteLocalMedia` | Media tools |
| `/_synapse/admin/v1/purge_media_cache` | POST | `purgeRemoteMediaCache` | Media tools |
| `/_synapse/admin/v1/media/quarantine/<server_name>/<media_id>` | POST | `quarantineMedia` | Media tools, User detail → Media |
| `/_synapse/admin/v1/media/unquarantine/<server_name>/<media_id>` | POST | `unquarantineMedia` | Media tools, User detail → Media |
| `/_synapse/admin/v1/room/<room_id>/media/quarantine` | POST | `quarantineRoomMedia` | Room detail → Media |
| `/_synapse/admin/v1/user/<user_id>/media/quarantine` | POST | `quarantineUserMedia` | User detail → Media |
| `/_synapse/admin/v1/media/protect/<media_id>` | POST | `protectMedia` | Media tools, User detail → Media |
| `/_synapse/admin/v1/media/unprotect/<media_id>` | POST | `unprotectMedia` | Media tools, User detail → Media |
| `/_synapse/admin/v1/event_reports` | GET | `listEventReports` | Event reports |
| `/_synapse/admin/v1/event_reports/<report_id>` | GET / DELETE | `getEventReport` / `deleteEventReport` | Event report detail |
| `/_synapse/admin/v1/user_reports` | GET | `listUserReports` | User reports |
| `/_synapse/admin/v1/user_reports/<report_id>` | GET / DELETE | `getUserReport` / `deleteUserReport` | User report detail |
| `/_synapse/admin/v1/send_server_notice/{txnId}` (fallback POST) | PUT / POST | `sendServerNotice` | Server notices, User detail, Users bulk |
| `/_synapse/admin/v1/federation/destinations` | GET | `listFederationDestinations` | Federation |
| `/_synapse/admin/v1/federation/destinations/<destination>` | GET | `getFederationDestination` | Federation detail |
| `/_synapse/admin/v1/federation/destinations/<destination>/rooms` | GET | `listDestinationRooms` | Federation detail |
| `/_synapse/admin/v1/federation/destinations/<destination>/reset_connection` | POST | `resetDestinationConnection` | Federation, Federation detail |
| `/_synapse/admin/v1/experimental_features/<user_id>` | GET / PUT | `getExperimentalFeatures` / `setExperimentalFeatures` | User detail → Advanced |
| `/_synapse/admin/v1/statistics/users/media` | GET | `listUserMediaStatistics` | Statistics → User media |
| `/_synapse/admin/v1/statistics/database/rooms` | GET | `listDatabaseRoomStatistics` | Statistics → Largest rooms |
| `/_synapse/admin/v1/account_validity/validity` | POST | `renewAccountValidity` | User detail → Security |
| `/_synapse/admin/v1/scheduled_tasks` | GET | `listScheduledTasks` | Scheduled tasks |
| `/_matrix/client/v3/user/<user_id>/account_data/io.element.synapse.admin_client_config` | GET / PUT | `getAdminClientConfig` / `setAdminClientConfig` | Admin client config |
| `/_matrix/client/v3/publicRooms` & `/_matrix/client/v3/directory/list/room/<room_id>` | GET / PUT | `listPublicRooms` / `setRoomDirectoryVisibility` | Room directory, Room detail, Rooms bulk |
| `/.well-known/matrix/client` (`cc.etke.ketesa` / `cc.etke.synapse-admin`) | GET | `getSystemManagedMatcher` | Users list & User detail (`asManagedUsers`) |

## Out of scope

- **Matrix Authentication Service (MAS) Admin API**: excluded because the target homeserver runs plain Synapse without MAS, so MAS endpoints cannot be verified.
- **etke.cc hosted-platform screens** (server status, notifications, commands, components, billing, support, white-labelling): specific to the etke.cc managed hosting service rather than plain Synapse.
- **Web-deployment options** (`config.json`, CORS credentials mode, homeserver restriction, login prefill, custom menu, configurable desktop table columns): not applicable to a native mobile/desktop Matrix client.

## Verification limits

All automated tests run against a mock HTTP transport (`MockClient`) and in-memory fakes (`FakeServerAdminBackend`), never a live Synapse homeserver. Request paths, percent-encoding, query parameters, JSON payloads, error/security guards, and narrow-screen widget layouts are verified automatically; live interoperability with a real Synapse deployment must be exercised manually against a test homeserver.
