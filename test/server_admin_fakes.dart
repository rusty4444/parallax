// Shared fake backend implementing ServerAdminApi for widget tests.
import 'package:parallax/features/server_admin/server_admin_api.dart';
import 'package:parallax/features/server_admin/server_admin_models.dart';

import 'home_fakes.dart';

const adminUserId = '@admin:example.org';
const aliceUserId = '@alice:example.org';
const bobUserId = '@bob:example.org';
const bridgeUserId = '@telegram_42:example.org';
const sampleRoomId = '!lobby:example.org';
const sampleSpaceId = '!teamspace:example.org';
const sampleEventId = r'$ev1:example.org';

class FakeServerAdminBackend extends HomeFakeBackend implements ServerAdminApi {
  FakeServerAdminBackend({this.adminFlag = true}) {
    currentUserId = adminUserId;
  }

  bool adminFlag;
  ServerVersion version = const ServerVersion(
    serverVersion: '1.151.0',
    pythonVersion: '3.12.8',
  );
  SystemManagedMatcher managedMatcher = SystemManagedMatcher(const [
    r'^@telegram_[0-9]+:example\.org$',
  ]);

  /// If non-null, thrown by list/read methods to test error & unsupported states.
  Object? nextError;

  final Map<String, AdminUser> users = {
    adminUserId: const AdminUser(
      name: adminUserId,
      displayname: 'Server Admin',
      admin: true,
      creationTsMs: 1700000000000,
    ),
    aliceUserId: const AdminUser(
      name: aliceUserId,
      displayname: 'Alice Example',
      creationTsMs: 1700001000000,
      threepids: [UserThreepid(medium: 'email', address: 'alice@example.org')],
      externalIds: [
        UserExternalId(authProvider: 'oidc', externalId: 'alice-sub'),
      ],
    ),
    bobUserId: const AdminUser(
      name: bobUserId,
      displayname: 'Bob Example',
      userType: 'bot',
      creationTsMs: 1700002000000,
    ),
    bridgeUserId: const AdminUser(
      name: bridgeUserId,
      displayname: 'Telegram Puppet',
      creationTsMs: 1700003000000,
      appserviceId: 'telegram',
    ),
  };

  List<AdminUser> extraUsersPage2 = const [
    AdminUser(
      name: '@carol:example.org',
      displayname: 'Carol PageTwo',
      creationTsMs: 1700004000000,
    ),
  ];

  bool paginateUsers = false;

  final Map<String, AdminRoom> adminRooms = {
    sampleRoomId: const AdminRoom(
      roomId: sampleRoomId,
      name: 'General Lobby',
      canonicalAlias: '#lobby:example.org',
      topic: 'Welcome to example.org',
      joinedMembers: 12,
      joinedLocalMembers: 8,
      joinedLocalDevices: 14,
      version: '11',
      creator: adminUserId,
      encryption: 'm.megolm.v1.aes-sha2',
      federatable: true,
      public: true,
      joinRules: 'public',
      guestAccess: 'forbidden',
      historyVisibility: 'shared',
      stateEvents: 42,
    ),
    sampleSpaceId: const AdminRoom(
      roomId: sampleSpaceId,
      name: 'Engineering Space',
      joinedMembers: 5,
      joinedLocalMembers: 5,
      version: '11',
      creator: adminUserId,
      federatable: true,
      public: false,
      joinRules: 'invite',
      historyVisibility: 'invited',
      stateEvents: 10,
      roomType: 'm.space',
    ),
  };

  final Set<String> blockedRooms = {};
  final List<RegistrationToken> tokens = [
    const RegistrationToken(
      token: 'INVITE-2026',
      usesAllowed: 10,
      completed: 2,
      pending: 1,
      expiryTimeMs: 1900000000000,
    ),
  ];

  final List<EventReport> eventReports = [
    const EventReport(
      id: 101,
      receivedTsMs: 1700010000000,
      roomId: sampleRoomId,
      name: 'General Lobby',
      eventId: sampleEventId,
      userId: aliceUserId,
      sender: bobUserId,
      reason: 'Unwanted automated posts',
      score: -50,
      eventJson: {
        'event_id': sampleEventId,
        'type': 'm.room.message',
        'sender': bobUserId,
        'content': {'body': 'Spam message'},
      },
    ),
  ];

  final List<UserReport> userReports = [
    const UserReport(
      id: 202,
      receivedTsMs: 1700020000000,
      userId: aliceUserId,
      targetUserId: bobUserId,
      reason: 'Repeated unsolicited invites',
    ),
  ];

  MediaInfo mediaInfo = const MediaInfo(
    mediaOrigin: 'example.org',
    mediaId: 'media123',
    mediaType: 'image/png',
    mediaLength: 4096,
    uploadName: 'screenshot.png',
    createdTsMs: 1700000000000,
    lastAccessTsMs: 1700005000000,
    userId: aliceUserId,
  );

  AdminClientConfig clientConfig = const AdminClientConfig(
    returnSoftFailedEvents: true,
    returnPolicyServerSpammyEvents: false,
    unknownFields: {'custom': true},
  );

  void _maybeThrow() {
    final err = nextError;
    if (err != null) throw err;
  }

  @override
  String? get homeserverName => 'example.org';

  @override
  Future<bool> isServerAdmin({bool forceRefresh = false}) async {
    calls.add('isServerAdmin:$forceRefresh');
    return adminFlag;
  }

  @override
  Future<bool> isUserAdmin(String userId) async =>
      users[userId]?.admin ?? false;

  @override
  Future<ServerVersion> getServerVersion() async {
    _maybeThrow();
    return version;
  }

  @override
  Future<SystemManagedMatcher> getSystemManagedMatcher({
    bool forceRefresh = false,
  }) async => managedMatcher;

  @override
  Future<UserListPage> listUsers([
    UserListQuery query = const UserListQuery(),
  ]) async {
    _maybeThrow();
    calls.add('listUsers:${query.from ?? '0'}:${query.name ?? ''}');
    if (paginateUsers && query.from == 'next_1') {
      return UserListPage(
        users: extraUsersPage2,
        total: users.length + extraUsersPage2.length,
      );
    }
    var list = users.values.toList();
    if (query.name != null && query.name!.isNotEmpty) {
      final q = query.name!.toLowerCase();
      list = [
        for (final u in list)
          if (u.name.toLowerCase().contains(q) ||
              (u.displayname ?? '').toLowerCase().contains(q))
            u,
      ];
    }
    return UserListPage(
      users: list,
      nextToken: paginateUsers ? 'next_1' : null,
      total: paginateUsers ? list.length + extraUsersPage2.length : list.length,
    );
  }

  @override
  Future<AdminUser> getUser(String userId) async {
    _maybeThrow();
    final u = users[userId];
    if (u == null) {
      throw const ServerAdminException(
        statusCode: 404,
        errcode: 'M_NOT_FOUND',
        error: 'User not found',
      );
    }
    return u;
  }

  @override
  Future<AdminUser> upsertUser(String userId, UserUpsertPayload payload) async {
    calls.add('upsertUser:$userId');
    final existing = users[userId] ?? AdminUser(name: userId);
    final updated = AdminUser(
      name: userId,
      displayname: payload.displayname ?? existing.displayname,
      avatarUrl: payload.avatarUrl ?? existing.avatarUrl,
      admin: payload.admin ?? existing.admin,
      deactivated: payload.deactivated ?? existing.deactivated,
      locked: payload.locked ?? existing.locked,
      suspended: existing.suspended,
      shadowBanned: existing.shadowBanned,
      userType: payload.clearUserType
          ? null
          : (payload.userType ?? existing.userType),
      threepids: payload.threepids ?? existing.threepids,
      externalIds: payload.externalIds ?? existing.externalIds,
    );
    users[userId] = updated;
    return updated;
  }

  @override
  Future<UserWhois> getUserWhois(String userId) async => UserWhois(
    userId: userId,
    connections: const [
      WhoisConnection(
        deviceId: 'DEV1',
        ip: '203.0.113.5',
        lastSeenMs: 1700010000000,
        userAgent: 'Parallax/1.8',
      ),
    ],
  );

  @override
  Future<void> deactivateUser(String userId, {bool erase = false}) async {
    calls.add('deactivate:$userId:$erase');
    final u = users[userId];
    if (u != null) {
      users[userId] = AdminUser(
        name: u.name,
        displayname: u.displayname,
        deactivated: true,
        erased: erase,
      );
    }
  }

  @override
  Future<void> setUserSuspended(String userId, {required bool suspend}) async {
    calls.add('suspend:$userId:$suspend');
  }

  @override
  Future<void> resetPassword(
    String userId,
    String newPassword, {
    bool logoutDevices = true,
  }) async {
    calls.add('resetPassword:$userId:$logoutDevices');
  }

  @override
  Future<List<String>> getUserJoinedRooms(String userId) async => const [
    sampleRoomId,
  ];

  @override
  Future<List<UserRoomMembership>> getUserMemberships(String userId) async =>
      const [UserRoomMembership(roomId: sampleRoomId, membership: 'join')];

  @override
  Future<UserMediaPage> listUserMedia(
    String userId, {
    int? from,
    int? limit,
    String? orderBy,
    String? dir,
  }) async => const UserMediaPage(
    media: [
      UserMediaItem(
        mediaId: 'media123',
        mediaType: 'image/png',
        mediaLength: 4096,
        uploadName: 'photo.png',
        createdTsMs: 1700000000000,
      ),
    ],
    total: 1,
  );

  @override
  Future<DeleteMediaResult> deleteUserMedia(String userId) async {
    calls.add('deleteUserMedia:$userId');
    return const DeleteMediaResult(deletedMedia: ['media123'], total: 1);
  }

  @override
  Future<UserAccountData> getUserAccountData(String userId) async =>
      const UserAccountData(
        global: {'m.direct': {}},
        rooms: {
          sampleRoomId: {'m.tag': {}},
        },
      );

  @override
  Future<List<AdminPusher>> getUserPushers(String userId) async => const [
    AdminPusher(
      appId: 'net.samrussell.parallax',
      pushkey: 'pk-1',
      appDisplayName: 'Parallax',
      deviceDisplayName: 'Phone',
      kind: 'http',
    ),
  ];

  @override
  Future<UserRateLimit> getUserRateLimit(String userId) async =>
      const UserRateLimit(messagesPerSecond: 10, burstCount: 20);

  @override
  Future<UserRateLimit> setUserRateLimit(
    String userId,
    UserRateLimit limit,
  ) async {
    calls.add('setRateLimit:$userId');
    return limit;
  }

  @override
  Future<void> deleteUserRateLimit(String userId) async {
    calls.add('deleteRateLimit:$userId');
  }

  @override
  Future<LoginAsUserResult> loginAsUser(
    String userId, {
    int? validUntilMs,
  }) async {
    calls.add('loginAsUser:$userId');
    return LoginAsUserResult(
      accessToken: 'syt_fake_impersonation_token',
      userId: userId,
    );
  }

  @override
  Future<void> shadowBanUser(String userId) async =>
      calls.add('shadowBan:$userId');

  @override
  Future<void> unshadowBanUser(String userId) async =>
      calls.add('unshadowBan:$userId');

  @override
  Future<int?> allowCrossSigningReplacement(String userId) async =>
      1800000000000;

  @override
  Future<int> getSentInviteCount(String userId, {int fromTs = 0}) async => 3;

  @override
  Future<int> getCumulativeJoinedRoomCount(
    String userId, {
    int fromTs = 0,
  }) async => 9;

  @override
  Future<UsernameAvailability> checkUsernameAvailable(String username) async =>
      UsernameAvailability(
        available: !users.containsKey('@$username:example.org'),
      );

  @override
  Future<String> findUserByAuthProvider(
    String provider,
    String externalId,
  ) async => aliceUserId;

  @override
  Future<String> findUserByThreepid(String medium, String address) async =>
      aliceUserId;

  @override
  Future<String> redactUserEvents(
    String userId, {
    List<String> rooms = const [],
    int? limit,
    String? reason,
  }) async {
    calls.add('redactUser:$userId');
    return 'red-1';
  }

  @override
  Future<RedactStatus> getRedactStatus(String redactId) async =>
      RedactStatus(redactId: redactId, status: 'complete');

  @override
  Future<Map<String, bool>> getExperimentalFeatures(String userId) async =>
      const {'msc3881': true, 'msc3575': false};

  @override
  Future<void> setExperimentalFeatures(
    String userId,
    Map<String, bool> features,
  ) async => calls.add('setExpFeatures:$userId');

  @override
  Future<int?> renewAccountValidity(
    String userId, {
    int? expirationTs,
    bool enableRenewalEmails = true,
  }) async => expirationTs ?? 1900000000000;

  @override
  Future<List<AdminDevice>> listUserDevices(String userId) async => [
    AdminDevice(
      deviceId: 'DEV1',
      userId: userId,
      displayName: 'Parallax Phone',
      lastSeenIp: '203.0.113.5',
      lastSeenTsMs: 1700010000000,
    ),
  ];

  @override
  Future<void> createUserDevice(String userId, String deviceId) async =>
      calls.add('createDevice:$userId:$deviceId');

  @override
  Future<void> updateUserDevice(
    String userId,
    String deviceId,
    String displayName,
  ) async => calls.add('updateDevice:$userId:$deviceId');

  @override
  Future<void> deleteUserDevice(String userId, String deviceId) async =>
      calls.add('deleteDevice:$userId:$deviceId');

  @override
  Future<void> deleteUserDevices(String userId, List<String> deviceIds) async =>
      calls.add('deleteDevices:$userId:${deviceIds.join(',')}');

  @override
  Future<RoomListPage> listRooms([
    RoomListQuery query = const RoomListQuery(),
  ]) async {
    _maybeThrow();
    return RoomListPage(
      rooms: adminRooms.values.toList(),
      totalRooms: adminRooms.length,
    );
  }

  @override
  Future<AdminRoom> getRoom(String roomId) async {
    _maybeThrow();
    return adminRooms[roomId] ?? AdminRoom(roomId: roomId, name: roomId);
  }

  @override
  Future<List<String>> getRoomMembers(String roomId) async => const [
    adminUserId,
    aliceUserId,
  ];

  @override
  Future<List<RoomEventRecord>> getRoomState(String roomId) async => const [
    RoomEventRecord(
      eventId: r'$state1:example.org',
      type: 'm.room.name',
      sender: adminUserId,
      stateKey: '',
      originServerTsMs: 1700000000000,
      content: {'name': 'General Lobby'},
      raw: {
        'type': 'm.room.name',
        'content': {'name': 'General Lobby'},
      },
    ),
  ];

  @override
  Future<RoomMessagesPage> getRoomMessages(
    String roomId, {
    required String from,
    String? to,
    int? limit,
    String dir = 'b',
    String? filter,
  }) async => const RoomMessagesPage(
    start: 's1',
    end: 'e1',
    chunk: [
      RoomEventRecord(
        eventId: sampleEventId,
        type: 'm.room.message',
        sender: aliceUserId,
        roomId: sampleRoomId,
        originServerTsMs: 1700005000000,
        content: {'body': 'Hello from example.org'},
        raw: {'event_id': sampleEventId, 'type': 'm.room.message'},
      ),
    ],
  );

  @override
  Future<TimestampToEventResult> getEventByTimestamp(
    String roomId, {
    required int ts,
    String dir = 'f',
  }) async => const TimestampToEventResult(
    eventId: sampleEventId,
    originServerTsMs: 1700005000000,
  );

  @override
  Future<EventContextResult> getEventContext(
    String roomId,
    String eventId, {
    int limit = 5,
  }) async => const EventContextResult(
    event: RoomEventRecord(
      eventId: sampleEventId,
      type: 'm.room.message',
      sender: aliceUserId,
      content: {'body': 'Hello from example.org'},
      raw: {'event_id': sampleEventId},
    ),
    start: 'cs1',
    end: 'ce1',
  );

  @override
  Future<RoomHierarchyPage> getRoomHierarchy(
    String roomId, {
    String? from,
    int? limit,
    int? maxDepth,
  }) async => const RoomHierarchyPage(
    rooms: [
      RoomHierarchyRoom(
        roomId: sampleSpaceId,
        name: 'Engineering Space',
        roomType: 'm.space',
        numJoinedMembers: 5,
        joinRule: 'invite',
      ),
      RoomHierarchyRoom(
        roomId: sampleRoomId,
        name: 'General Lobby',
        numJoinedMembers: 12,
        joinRule: 'public',
      ),
    ],
  );

  @override
  Future<bool> getRoomBlockStatus(String roomId) async =>
      blockedRooms.contains(roomId);

  @override
  Future<void> setRoomBlocked(String roomId, {required bool block}) async {
    calls.add('blockRoom:$roomId:$block');
    if (block) {
      blockedRooms.add(roomId);
    } else {
      blockedRooms.remove(roomId);
    }
  }

  @override
  Future<String> deleteRoom(
    String roomId, [
    RoomDeleteOptions options = const RoomDeleteOptions(),
  ]) async {
    calls.add('deleteRoom:$roomId');
    return 'del-1';
  }

  @override
  Future<RoomDeleteStatus> getRoomDeleteStatus(String deleteId) async =>
      RoomDeleteStatus(deleteId: deleteId, status: 'complete');

  @override
  Future<void> makeRoomAdmin(String roomIdOrAlias, String userId) async =>
      calls.add('makeRoomAdmin:$roomIdOrAlias:$userId');

  @override
  Future<ForwardExtremitiesResult> getForwardExtremities(
    String roomIdOrAlias,
  ) async => const ForwardExtremitiesResult(
    count: 1,
    results: [
      ForwardExtremity(
        eventId: sampleEventId,
        stateGroup: 12,
        depth: 50,
        receivedTsMs: 1700005000000,
      ),
    ],
  );

  @override
  Future<int> deleteForwardExtremities(String roomIdOrAlias) async {
    calls.add('deleteExtremities:$roomIdOrAlias');
    return 1;
  }

  @override
  Future<void> joinUserToRoom(String roomIdOrAlias, String userId) async =>
      calls.add('joinUser:$roomIdOrAlias:$userId');

  @override
  Future<String> purgeHistory(
    String roomId, {
    String? eventId,
    int? purgeUpToTs,
    bool deleteLocalEvents = false,
  }) async {
    calls.add('purgeHistory:$roomId');
    return 'purge-1';
  }

  @override
  Future<PurgeHistoryStatus> getPurgeHistoryStatus(String purgeId) async =>
      PurgeHistoryStatus(purgeId: purgeId, status: 'complete');

  @override
  Future<RoomEventRecord> fetchEvent(String eventId) async {
    _maybeThrow();
    return RoomEventRecord(
      eventId: eventId,
      type: 'm.room.message',
      sender: aliceUserId,
      roomId: sampleRoomId,
      originServerTsMs: 1700005000000,
      content: const {'body': 'Fetched content'},
      raw: {'event_id': eventId, 'type': 'm.room.message'},
    );
  }

  @override
  Future<PublicRoomsPage> listPublicRooms({
    String? since,
    int? limit,
    String? server,
  }) async {
    _maybeThrow();
    return const PublicRoomsPage(
      totalRoomCountEstimate: 1,
      chunk: [
        PublicRoomEntry(
          roomId: sampleRoomId,
          name: 'General Lobby',
          canonicalAlias: '#lobby:example.org',
          numJoinedMembers: 12,
        ),
      ],
    );
  }

  @override
  Future<void> setRoomDirectoryVisibility(
    String roomId, {
    required bool public,
  }) async => calls.add('dirVis:$roomId:$public');

  @override
  Future<EventReportsPage> listEventReports({
    int? from,
    int? limit,
    String dir = 'b',
    String? userId,
    String? roomId,
  }) async {
    _maybeThrow();
    return EventReportsPage(
      eventReports: List.of(eventReports),
      total: eventReports.length,
    );
  }

  @override
  Future<EventReport> getEventReport(int reportId) async =>
      eventReports.firstWhere((r) => r.id == reportId);

  @override
  Future<void> deleteEventReport(int reportId) async {
    calls.add('deleteEventReport:$reportId');
    eventReports.removeWhere((r) => r.id == reportId);
  }

  @override
  Future<UserReportsPage> listUserReports({
    int? from,
    int? limit,
    String dir = 'b',
    String? userId,
    String? targetUserId,
  }) async {
    _maybeThrow();
    return UserReportsPage(
      userReports: List.of(userReports),
      total: userReports.length,
    );
  }

  @override
  Future<UserReport> getUserReport(int reportId) async =>
      userReports.firstWhere((r) => r.id == reportId);

  @override
  Future<void> deleteUserReport(int reportId) async {
    calls.add('deleteUserReport:$reportId');
    userReports.removeWhere((r) => r.id == reportId);
  }

  @override
  Future<List<RegistrationToken>> listRegistrationTokens({bool? valid}) async {
    _maybeThrow();
    return List.of(tokens);
  }

  @override
  Future<RegistrationToken> getRegistrationToken(String token) async =>
      tokens.firstWhere((t) => t.token == token);

  @override
  Future<RegistrationToken> createRegistrationToken({
    String? token,
    int? length,
    int? usesAllowed,
    int? expiryTimeMs,
  }) async {
    final created = RegistrationToken(
      token: token ?? 'NEW-TOKEN',
      usesAllowed: usesAllowed,
      expiryTimeMs: expiryTimeMs,
    );
    tokens.add(created);
    return created;
  }

  @override
  Future<RegistrationToken> updateRegistrationToken(
    String token, {
    int? usesAllowed,
    bool clearUsesAllowed = false,
    int? expiryTimeMs,
    bool clearExpiryTime = false,
  }) async {
    final updated = RegistrationToken(
      token: token,
      usesAllowed: clearUsesAllowed ? null : usesAllowed,
      expiryTimeMs: clearExpiryTime ? null : expiryTimeMs,
    );
    tokens.removeWhere((t) => t.token == token);
    tokens.add(updated);
    return updated;
  }

  @override
  Future<void> deleteRegistrationToken(String token) async {
    calls.add('deleteToken:$token');
    tokens.removeWhere((t) => t.token == token);
  }

  @override
  Future<RoomMediaList> getRoomMedia(String roomId) async =>
      const RoomMediaList(
        local: ['mxc://example.org/media123'],
        remote: ['mxc://remote.example.org/ext99'],
      );

  @override
  Future<MediaInfo> getMediaInfo(String serverName, String mediaId) async {
    _maybeThrow();
    return mediaInfo;
  }

  @override
  Future<DeleteMediaResult> deleteMediaById(
    String serverName,
    String mediaId,
  ) async {
    calls.add('deleteMedia:$serverName/$mediaId');
    return DeleteMediaResult(deletedMedia: [mediaId], total: 1);
  }

  @override
  Future<DeleteMediaResult> deleteLocalMedia({
    required int beforeTs,
    int sizeGt = 0,
    bool keepProfiles = true,
  }) async {
    calls.add('deleteLocalMedia:$sizeGt:$keepProfiles');
    return const DeleteMediaResult(deletedMedia: ['m1', 'm2'], total: 2);
  }

  @override
  Future<int> purgeRemoteMediaCache({required int beforeTs}) async {
    calls.add('purgeRemoteMedia');
    return 4;
  }

  @override
  Future<void> quarantineMedia(String serverName, String mediaId) async =>
      calls.add('quarantine:$serverName/$mediaId');

  @override
  Future<void> unquarantineMedia(String serverName, String mediaId) async =>
      calls.add('unquarantine:$serverName/$mediaId');

  @override
  Future<int> quarantineRoomMedia(String roomId) async => 2;

  @override
  Future<int> quarantineUserMedia(String userId) async => 1;

  @override
  Future<void> protectMedia(String mediaId) async =>
      calls.add('protect:$mediaId');

  @override
  Future<void> unprotectMedia(String mediaId) async =>
      calls.add('unprotect:$mediaId');

  @override
  Future<UserMediaStatsPage> listUserMediaStatistics({
    int? from,
    int? limit,
    String? orderBy,
    String? dir,
    String? searchTerm,
    int? fromTs,
    int? untilTs,
  }) async {
    _maybeThrow();
    return const UserMediaStatsPage(
      total: 1,
      users: [
        UserMediaStatistic(
          userId: aliceUserId,
          displayname: 'Alice Example',
          mediaCount: 5,
          mediaLength: 102400,
        ),
      ],
    );
  }

  @override
  Future<List<DatabaseRoomStatistic>> listDatabaseRoomStatistics() async {
    _maybeThrow();
    return const [
      DatabaseRoomStatistic(roomId: sampleRoomId, estimatedSize: 5242880),
    ];
  }

  @override
  Future<FederationDestinationsPage> listFederationDestinations({
    int? from,
    int? limit,
    String? destination,
    String? orderBy,
    String? dir,
  }) async {
    _maybeThrow();
    return const FederationDestinationsPage(
      total: 2,
      destinations: [
        FederationDestination(
          destination: 'remote.example.org',
          failureTsMs: 1700010000000,
          retryLastTsMs: 1700012000000,
          retryIntervalMs: 60000,
          lastSuccessfulStreamOrdering: 900,
        ),
        FederationDestination(
          destination: 'healthy.example.org',
          lastSuccessfulStreamOrdering: 1200,
        ),
      ],
    );
  }

  @override
  Future<FederationDestination> getFederationDestination(
    String destination,
  ) async => FederationDestination(
    destination: destination,
    failureTsMs: destination == 'remote.example.org' ? 1700010000000 : null,
    retryLastTsMs: destination == 'remote.example.org' ? 1700012000000 : null,
    retryIntervalMs: 60000,
    lastSuccessfulStreamOrdering: 900,
  );

  @override
  Future<DestinationRoomsPage> listDestinationRooms(
    String destination, {
    int? from,
    int? limit,
    String? dir,
  }) async => const DestinationRoomsPage(
    total: 1,
    rooms: [DestinationRoom(roomId: sampleRoomId, streamOrdering: 900)],
  );

  @override
  Future<void> resetDestinationConnection(String destination) async =>
      calls.add('resetConn:$destination');

  @override
  Future<List<ScheduledTask>> listScheduledTasks({
    String? actionName,
    String? resourceId,
    String? status,
    int? maxTimestamp,
  }) async {
    _maybeThrow();
    return const [
      ScheduledTask(
        id: 'task-1',
        action: 'purge_history',
        status: 'complete',
        timestampMs: 1700010000000,
        resourceId: sampleRoomId,
        result: {'deleted': 42},
      ),
    ];
  }

  @override
  Future<String> sendServerNotice(
    String userId,
    String body, {
    String? txnId,
  }) async {
    calls.add('notice:$userId:$body');
    return r'$notice_ev:example.org';
  }

  @override
  Future<AdminClientConfig> getAdminClientConfig() async {
    _maybeThrow();
    return clientConfig;
  }

  @override
  Future<void> setAdminClientConfig(AdminClientConfig config) async {
    calls.add('setClientConfig:${config.returnSoftFailedEvents}');
    clientConfig = config;
  }
}
