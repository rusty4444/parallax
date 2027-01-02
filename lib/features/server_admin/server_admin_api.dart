// Abstract interface for Synapse Server management (Ketesa parity).
//
// Screens resolve this via [serverAdminFeaturesOf]. Test fakes implement
// [ServerAdminApi] directly; the live implementation [SynapseAdminApi] speaks
// raw HTTP to `<homeserver>/_synapse/admin/...` and client-server extensions.
import '../../chat_backend.dart';
import '../../room_events.dart';
import 'server_admin_models.dart';
import 'synapse_admin_api.dart';

abstract interface class ServerAdminApi {
  /// Signed-in administrator's MXID (e.g. `@admin:example.org`), or null.
  String? get currentUserId;

  /// Homeserver name derived from [currentUserId] (e.g. `example.org`).
  String? get homeserverName;

  // --- Admin detection & discovery -----------------------------------------

  /// Checks `GET /_synapse/admin/v1/users/<me>/admin`. Cached per session;
  /// pass [forceRefresh] when Settings opens. Returns false for non-admins,
  /// non-Synapse servers, or errors.
  Future<bool> isServerAdmin({bool forceRefresh = false});

  /// Checks `GET /_synapse/admin/v1/users/<user_id>/admin`.
  Future<bool> isUserAdmin(String userId);

  /// `GET /_synapse/admin/v1/server_version`.
  Future<ServerVersion> getServerVersion();

  /// Reads `cc.etke.ketesa` (or legacy `cc.etke.synapse-admin`)
  /// `asManagedUsers` from `/.well-known/matrix/client` without credentials.
  Future<SystemManagedMatcher> getSystemManagedMatcher({
    bool forceRefresh = false,
  });

  // --- Users ---------------------------------------------------------------

  /// `GET /_synapse/admin/v3/users` (falling back to `v2/users` on 404).
  Future<UserListPage> listUsers([UserListQuery query = const UserListQuery()]);

  /// `GET /_synapse/admin/v2/users/<user_id>`.
  Future<AdminUser> getUser(String userId);

  /// `PUT /_synapse/admin/v2/users/<user_id>`.
  Future<AdminUser> upsertUser(String userId, UserUpsertPayload payload);

  /// `GET /_synapse/admin/v1/whois/<user_id>`.
  Future<UserWhois> getUserWhois(String userId);

  /// `POST /_synapse/admin/v1/deactivate/<user_id>`.
  Future<void> deactivateUser(String userId, {bool erase = false});

  /// `PUT /_synapse/admin/v1/suspend/<user_id>`.
  Future<void> setUserSuspended(String userId, {required bool suspend});

  /// `POST /_synapse/admin/v1/reset_password/<user_id>`.
  Future<void> resetPassword(
    String userId,
    String newPassword, {
    bool logoutDevices = true,
  });

  /// `GET /_synapse/admin/v1/users/<user_id>/joined_rooms`.
  Future<List<String>> getUserJoinedRooms(String userId);

  /// `GET /_synapse/admin/v1/users/<user_id>/memberships`.
  Future<List<UserRoomMembership>> getUserMemberships(String userId);

  /// `GET /_synapse/admin/v1/users/<user_id>/media`.
  Future<UserMediaPage> listUserMedia(
    String userId, {
    int? from,
    int? limit,
    String? orderBy,
    String? dir,
  });

  /// `DELETE /_synapse/admin/v1/users/<user_id>/media`.
  Future<DeleteMediaResult> deleteUserMedia(String userId);

  /// `GET /_synapse/admin/v1/users/<user_id>/accountdata`.
  Future<UserAccountData> getUserAccountData(String userId);

  /// `GET /_synapse/admin/v1/users/<user_id>/pushers`.
  Future<List<AdminPusher>> getUserPushers(String userId);

  /// `GET /_synapse/admin/v1/users/<user_id>/override_ratelimit`.
  Future<UserRateLimit> getUserRateLimit(String userId);

  /// `POST /_synapse/admin/v1/users/<user_id>/override_ratelimit`.
  Future<UserRateLimit> setUserRateLimit(String userId, UserRateLimit limit);

  /// `DELETE /_synapse/admin/v1/users/<user_id>/override_ratelimit`.
  Future<void> deleteUserRateLimit(String userId);

  /// `POST /_synapse/admin/v1/users/<user_id>/login`.
  Future<LoginAsUserResult> loginAsUser(String userId, {int? validUntilMs});

  /// `POST /_synapse/admin/v1/users/<user_id>/shadow_ban`.
  Future<void> shadowBanUser(String userId);

  /// `DELETE /_synapse/admin/v1/users/<user_id>/shadow_ban`.
  Future<void> unshadowBanUser(String userId);

  /// `POST /_synapse/admin/v1/users/<user_id>/_allow_cross_signing_replacement_without_uia`.
  Future<int?> allowCrossSigningReplacement(String userId);

  /// `GET /_synapse/admin/v1/users/<user_id>/sent_invite_count`.
  Future<int> getSentInviteCount(String userId, {int fromTs = 0});

  /// `GET /_synapse/admin/v1/users/<user_id>/cumulative_joined_room_count`.
  Future<int> getCumulativeJoinedRoomCount(String userId, {int fromTs = 0});

  /// `GET /_synapse/admin/v1/username_available`.
  Future<UsernameAvailability> checkUsernameAvailable(String username);

  /// `GET /_synapse/admin/v1/auth_providers/<provider>/users/<external_id>`.
  Future<String> findUserByAuthProvider(String provider, String externalId);

  /// `GET /_synapse/admin/v1/threepid/<medium>/users/<address>`.
  Future<String> findUserByThreepid(String medium, String address);

  /// `POST /_synapse/admin/v1/user/<user_id>/redact`.
  Future<String> redactUserEvents(
    String userId, {
    List<String> rooms = const [],
    int? limit,
    String? reason,
  });

  /// `GET /_synapse/admin/v1/user/redact_status/<redact_id>`.
  Future<RedactStatus> getRedactStatus(String redactId);

  /// `GET /_synapse/admin/v1/experimental_features/<user_id>`.
  Future<Map<String, bool>> getExperimentalFeatures(String userId);

  /// `PUT /_synapse/admin/v1/experimental_features/<user_id>`.
  Future<void> setExperimentalFeatures(
    String userId,
    Map<String, bool> features,
  );

  /// `POST /_synapse/admin/v1/account_validity/validity`.
  Future<int?> renewAccountValidity(
    String userId, {
    int? expirationTs,
    bool enableRenewalEmails = true,
  });

  // --- User devices --------------------------------------------------------

  /// `GET /_synapse/admin/v2/users/<user_id>/devices`.
  Future<List<AdminDevice>> listUserDevices(String userId);

  /// `POST /_synapse/admin/v2/users/<user_id>/devices`.
  Future<void> createUserDevice(String userId, String deviceId);

  /// `PUT /_synapse/admin/v2/users/<user_id>/devices/<device_id>`.
  Future<void> updateUserDevice(
    String userId,
    String deviceId,
    String displayName,
  );

  /// `DELETE /_synapse/admin/v2/users/<user_id>/devices/<device_id>`.
  Future<void> deleteUserDevice(String userId, String deviceId);

  /// `POST /_synapse/admin/v2/users/<user_id>/delete_devices`.
  Future<void> deleteUserDevices(String userId, List<String> deviceIds);

  // --- Rooms ---------------------------------------------------------------

  /// `GET /_synapse/admin/v1/rooms`.
  Future<RoomListPage> listRooms([RoomListQuery query = const RoomListQuery()]);

  /// `GET /_synapse/admin/v1/rooms/<room_id>`.
  Future<AdminRoom> getRoom(String roomId);

  /// `GET /_synapse/admin/v1/rooms/<room_id>/members`.
  Future<List<String>> getRoomMembers(String roomId);

  /// `GET /_synapse/admin/v1/rooms/<room_id>/state`.
  Future<List<RoomEventRecord>> getRoomState(String roomId);

  /// `GET /_synapse/admin/v1/rooms/<room_id>/messages`.
  Future<RoomMessagesPage> getRoomMessages(
    String roomId, {
    required String from,
    String? to,
    int? limit,
    String dir = 'b',
    String? filter,
  });

  /// `GET /_synapse/admin/v1/rooms/<room_id>/timestamp_to_event`.
  Future<TimestampToEventResult> getEventByTimestamp(
    String roomId, {
    required int ts,
    String dir = 'f',
  });

  /// `GET /_synapse/admin/v1/rooms/<room_id>/context/<event_id>`.
  Future<EventContextResult> getEventContext(
    String roomId,
    String eventId, {
    int limit = 5,
  });

  /// `GET /_synapse/admin/v1/rooms/<room_id>/hierarchy`.
  Future<RoomHierarchyPage> getRoomHierarchy(
    String roomId, {
    String? from,
    int? limit,
    int? maxDepth,
  });

  /// `GET /_synapse/admin/v1/rooms/<room_id>/block`.
  Future<bool> getRoomBlockStatus(String roomId);

  /// `PUT /_synapse/admin/v1/rooms/<room_id>/block`.
  Future<void> setRoomBlocked(String roomId, {required bool block});

  /// `DELETE /_synapse/admin/v2/rooms/<room_id>`. Returns `delete_id`.
  Future<String> deleteRoom(
    String roomId, [
    RoomDeleteOptions options = const RoomDeleteOptions(),
  ]);

  /// `GET /_synapse/admin/v2/rooms/delete_status/<delete_id>`.
  Future<RoomDeleteStatus> getRoomDeleteStatus(String deleteId);

  /// `POST /_synapse/admin/v1/rooms/<room_id_or_alias>/make_room_admin`.
  Future<void> makeRoomAdmin(String roomIdOrAlias, String userId);

  /// `GET /_synapse/admin/v1/rooms/<room_id_or_alias>/forward_extremities`.
  Future<ForwardExtremitiesResult> getForwardExtremities(String roomIdOrAlias);

  /// `DELETE /_synapse/admin/v1/rooms/<room_id_or_alias>/forward_extremities`.
  Future<int> deleteForwardExtremities(String roomIdOrAlias);

  /// `POST /_synapse/admin/v1/join/<room_id_or_alias>`.
  Future<void> joinUserToRoom(String roomIdOrAlias, String userId);

  /// `POST /_synapse/admin/v1/purge_history/<room_id>[/<event_id>]`.
  /// Returns `purge_id`.
  Future<String> purgeHistory(
    String roomId, {
    String? eventId,
    int? purgeUpToTs,
    bool deleteLocalEvents = false,
  });

  /// `GET /_synapse/admin/v1/purge_history_status/<purge_id>`.
  Future<PurgeHistoryStatus> getPurgeHistoryStatus(String purgeId);

  /// `GET /_synapse/admin/v1/fetch_event/<event_id>`.
  Future<RoomEventRecord> fetchEvent(String eventId);

  // --- Room directory ------------------------------------------------------

  /// `GET /_matrix/client/v3/publicRooms`.
  Future<PublicRoomsPage> listPublicRooms({
    String? since,
    int? limit,
    String? server,
  });

  /// `PUT /_matrix/client/v3/directory/list/room/<room_id>`.
  Future<void> setRoomDirectoryVisibility(
    String roomId, {
    required bool public,
  });

  // --- Reports -------------------------------------------------------------

  /// `GET /_synapse/admin/v1/event_reports`.
  Future<EventReportsPage> listEventReports({
    int? from,
    int? limit,
    String dir = 'b',
    String? userId,
    String? roomId,
  });

  /// `GET /_synapse/admin/v1/event_reports/<report_id>`.
  Future<EventReport> getEventReport(int reportId);

  /// `DELETE /_synapse/admin/v1/event_reports/<report_id>`.
  Future<void> deleteEventReport(int reportId);

  /// `GET /_synapse/admin/v1/user_reports`.
  Future<UserReportsPage> listUserReports({
    int? from,
    int? limit,
    String dir = 'b',
    String? userId,
    String? targetUserId,
  });

  /// `GET /_synapse/admin/v1/user_reports/<report_id>`.
  Future<UserReport> getUserReport(int reportId);

  /// `DELETE /_synapse/admin/v1/user_reports/<report_id>`.
  Future<void> deleteUserReport(int reportId);

  // --- Registration tokens -------------------------------------------------

  /// `GET /_synapse/admin/v1/registration_tokens`.
  Future<List<RegistrationToken>> listRegistrationTokens({bool? valid});

  /// `GET /_synapse/admin/v1/registration_tokens/<token>`.
  Future<RegistrationToken> getRegistrationToken(String token);

  /// `POST /_synapse/admin/v1/registration_tokens/new`.
  Future<RegistrationToken> createRegistrationToken({
    String? token,
    int? length,
    int? usesAllowed,
    int? expiryTimeMs,
  });

  /// `PUT /_synapse/admin/v1/registration_tokens/<token>`.
  Future<RegistrationToken> updateRegistrationToken(
    String token, {
    int? usesAllowed,
    bool clearUsesAllowed = false,
    int? expiryTimeMs,
    bool clearExpiryTime = false,
  });

  /// `DELETE /_synapse/admin/v1/registration_tokens/<token>`.
  Future<void> deleteRegistrationToken(String token);

  // --- Media tools ---------------------------------------------------------

  /// `GET /_synapse/admin/v1/room/<room_id>/media`.
  Future<RoomMediaList> getRoomMedia(String roomId);

  /// `GET /_synapse/admin/v1/media/<origin>/<media_id>`.
  Future<MediaInfo> getMediaInfo(String serverName, String mediaId);

  /// `DELETE /_synapse/admin/v1/media/<server_name>/<media_id>`.
  Future<DeleteMediaResult> deleteMediaById(String serverName, String mediaId);

  /// `POST /_synapse/admin/v1/media/delete`.
  Future<DeleteMediaResult> deleteLocalMedia({
    required int beforeTs,
    int sizeGt = 0,
    bool keepProfiles = true,
  });

  /// `POST /_synapse/admin/v1/purge_media_cache`.
  Future<int> purgeRemoteMediaCache({required int beforeTs});

  /// `POST /_synapse/admin/v1/media/quarantine/<server_name>/<media_id>`.
  Future<void> quarantineMedia(String serverName, String mediaId);

  /// `POST /_synapse/admin/v1/media/unquarantine/<server_name>/<media_id>`.
  Future<void> unquarantineMedia(String serverName, String mediaId);

  /// `POST /_synapse/admin/v1/room/<room_id>/media/quarantine`.
  Future<int> quarantineRoomMedia(String roomId);

  /// `POST /_synapse/admin/v1/user/<user_id>/media/quarantine`.
  Future<int> quarantineUserMedia(String userId);

  /// `POST /_synapse/admin/v1/media/protect/<media_id>`.
  Future<void> protectMedia(String mediaId);

  /// `POST /_synapse/admin/v1/media/unprotect/<media_id>`.
  Future<void> unprotectMedia(String mediaId);

  // --- Statistics ----------------------------------------------------------

  /// `GET /_synapse/admin/v1/statistics/users/media`.
  Future<UserMediaStatsPage> listUserMediaStatistics({
    int? from,
    int? limit,
    String? orderBy,
    String? dir,
    String? searchTerm,
    int? fromTs,
    int? untilTs,
  });

  /// `GET /_synapse/admin/v1/statistics/database/rooms`.
  Future<List<DatabaseRoomStatistic>> listDatabaseRoomStatistics();

  // --- Federation ----------------------------------------------------------

  /// `GET /_synapse/admin/v1/federation/destinations`.
  Future<FederationDestinationsPage> listFederationDestinations({
    int? from,
    int? limit,
    String? destination,
    String? orderBy,
    String? dir,
  });

  /// `GET /_synapse/admin/v1/federation/destinations/<destination>`.
  Future<FederationDestination> getFederationDestination(String destination);

  /// `GET /_synapse/admin/v1/federation/destinations/<destination>/rooms`.
  Future<DestinationRoomsPage> listDestinationRooms(
    String destination, {
    int? from,
    int? limit,
    String? dir,
  });

  /// `POST /_synapse/admin/v1/federation/destinations/<destination>/reset_connection`.
  Future<void> resetDestinationConnection(String destination);

  // --- Scheduled tasks -----------------------------------------------------

  /// `GET /_synapse/admin/v1/scheduled_tasks`.
  Future<List<ScheduledTask>> listScheduledTasks({
    String? actionName,
    String? resourceId,
    String? status,
    int? maxTimestamp,
  });

  // --- Server notices ------------------------------------------------------

  /// `PUT /_synapse/admin/v1/send_server_notice/<txnId>` (with POST fallback).
  /// Returns the resulting `event_id`.
  Future<String> sendServerNotice(String userId, String body, {String? txnId});

  // --- Admin client config -------------------------------------------------

  /// `GET /_matrix/client/v3/user/<me>/account_data/io.element.synapse.admin_client_config`.
  Future<AdminClientConfig> getAdminClientConfig();

  /// `PUT /_matrix/client/v3/user/<me>/account_data/io.element.synapse.admin_client_config`.
  Future<void> setAdminClientConfig(AdminClientConfig config);
}

final _features = Expando<ServerAdminApi>();

/// Resolves Server management for [backend]; null for backends without Matrix
/// access (such as older test fakes).
ServerAdminApi? serverAdminFeaturesOf(ChatBackend backend) {
  if (backend is ServerAdminApi) return backend as ServerAdminApi;
  if (backend is MatrixSdkAccess) {
    return _features[backend] ??= SynapseAdminApi(backend as MatrixSdkAccess);
  }
  return null;
}
