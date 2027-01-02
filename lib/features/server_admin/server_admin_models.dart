// Immutable models for Synapse Server management (Ketesa parity).
//
// All `fromJson` factories are lenient: they never throw on missing, extra, or
// unexpectedly typed fields. Records that are written back preserve unknown
// keys so round-trips do not drop server fields we do not display.
import 'package:flutter/foundation.dart';

// ---------------------------------------------------------------------------
// Lenient JSON helpers
// ---------------------------------------------------------------------------

Map<String, Object?> asJsonMap(Object? value) {
  if (value is Map<String, Object?>) return value;
  if (value is Map) {
    return {
      for (final entry in value.entries)
        if (entry.key is String) entry.key as String: entry.value,
    };
  }
  return const {};
}

List<Object?> asJsonList(Object? value) =>
    value is List ? List<Object?>.unmodifiable(value) : const [];

String? asString(Object? value) {
  if (value is String) return value;
  return null;
}

String asStringOr(Object? value, [String fallback = '']) =>
    value is String ? value : fallback;

int? asInt(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value.trim());
  return null;
}

double? asDouble(Object? value) {
  if (value is double) return value;
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value.trim());
  return null;
}

bool asBool(Object? value, {bool fallback = false}) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  if (value is String) {
    final lower = value.trim().toLowerCase();
    if (lower == 'true' || lower == '1') return true;
    if (lower == 'false' || lower == '0') return false;
  }
  return fallback;
}

bool? asNullableBool(Object? value) {
  if (value == null) return null;
  if (value is bool) return value;
  if (value is num) return value != 0;
  if (value is String) {
    final lower = value.trim().toLowerCase();
    if (lower == 'true' || lower == '1') return true;
    if (lower == 'false' || lower == '0') return false;
  }
  return null;
}

/// Normalises a Synapse timestamp that may be expressed in Unix seconds (10
/// digits) or milliseconds (13 digits) into epoch milliseconds. Returns null
/// for null or non-positive values.
int? normalizeEpochMs(Object? value) {
  final raw = asInt(value);
  if (raw == null || raw <= 0) return null;
  // Timestamps below 100_000_000_000 (~year 5138 in seconds, ~1973 in ms)
  // are Unix seconds in Synapse (e.g. `creation_ts` on v2/v3 users).
  return raw < 100000000000 ? raw * 1000 : raw;
}

String? serverNameOfMxid(String? id) {
  if (id == null) return null;
  final colon = id.indexOf(':');
  if (colon <= 1 || colon >= id.length - 1) return null;
  return id.substring(colon + 1);
}

String localpartOfMxid(String id) {
  if (!id.startsWith('@')) return id;
  final colon = id.indexOf(':');
  if (colon <= 1) return id.substring(1);
  return id.substring(1, colon);
}

String toFullMxid(String input, String? homeserverName) {
  final trimmed = input.trim();
  if (trimmed.isEmpty) return trimmed;
  if (trimmed.startsWith('@') && trimmed.contains(':')) return trimmed;
  final local = trimmed.startsWith('@') ? trimmed.substring(1) : trimmed;
  if (homeserverName == null || homeserverName.isEmpty) return '@$local';
  return '@$local:$homeserverName';
}

bool isValidMxid(String input) {
  final trimmed = input.trim();
  if (!trimmed.startsWith('@')) return false;
  final colon = trimmed.indexOf(':');
  return colon > 1 && colon < trimmed.length - 1 && !trimmed.contains(' ');
}

/// Parses either `mxc://server/mediaId` or a bare media ID (defaulting to
/// [defaultServerName]) into `(serverName, mediaId)`. Returns null if invalid.
({String serverName, String mediaId})? parseMxcOrMediaId(
  String input, {
  String? defaultServerName,
}) {
  final trimmed = input.trim();
  if (trimmed.isEmpty) return null;
  if (trimmed.startsWith('mxc://')) {
    final rest = trimmed.substring('mxc://'.length);
    final slash = rest.indexOf('/');
    if (slash <= 0 || slash >= rest.length - 1) return null;
    final server = rest.substring(0, slash).trim();
    final mediaId = rest.substring(slash + 1).trim();
    if (server.isEmpty || mediaId.isEmpty || mediaId.contains('/')) return null;
    return (serverName: server, mediaId: mediaId);
  }
  if (trimmed.contains('/')) {
    final slash = trimmed.indexOf('/');
    final server = trimmed.substring(0, slash).trim();
    final mediaId = trimmed.substring(slash + 1).trim();
    if (server.isEmpty || mediaId.isEmpty || mediaId.contains('/')) return null;
    return (serverName: server, mediaId: mediaId);
  }
  if (defaultServerName == null || defaultServerName.isEmpty) return null;
  return (serverName: defaultServerName, mediaId: trimmed);
}

// ---------------------------------------------------------------------------
// Exception
// ---------------------------------------------------------------------------

@immutable
class ServerAdminException implements Exception {
  const ServerAdminException({
    this.statusCode,
    this.errcode,
    this.error,
    this.isTimeout = false,
    this.isOversize = false,
  });

  final int? statusCode;
  final String? errcode;
  final String? error;
  final bool isTimeout;
  final bool isOversize;

  bool get isUnauthorized => statusCode == 401 || statusCode == 403;

  bool get isUnsupported => statusCode == 404 || errcode == 'M_UNRECOGNIZED';

  bool get isRateLimited => statusCode == 429 || errcode == 'M_LIMIT_EXCEEDED';

  /// Verbatim server error (`errcode: error`) when present, with clear
  /// fallbacks for unauthorised, unsupported, timeout and oversize errors.
  String get displayMessage {
    if (isTimeout) return 'The request timed out.';
    if (isOversize) return 'The server response exceeded the size limit.';
    if (errcode != null && errcode!.isNotEmpty) {
      if (error != null && error!.isNotEmpty) return '$errcode: $error';
      return errcode!;
    }
    if (isUnauthorized) {
      return error != null && error!.isNotEmpty
          ? 'Not a server administrator ($error)'
          : 'Not a server administrator.';
    }
    if (isUnsupported) {
      return error != null && error!.isNotEmpty
          ? 'Not supported by this server ($error)'
          : 'Not supported by this server.';
    }
    if (error != null && error!.isNotEmpty) return error!;
    if (statusCode != null) return 'Server error (HTTP $statusCode).';
    return 'Request failed.';
  }

  @override
  String toString() => 'ServerAdminException($statusCode, $errcode, $error)';
}

// ---------------------------------------------------------------------------
// Server version
// ---------------------------------------------------------------------------

@immutable
class ServerVersion {
  const ServerVersion({required this.serverVersion, this.pythonVersion});

  final String serverVersion;
  final String? pythonVersion;

  factory ServerVersion.fromJson(Object? json) {
    final map = asJsonMap(json);
    return ServerVersion(
      serverVersion: asStringOr(map['server_version']),
      pythonVersion: asString(map['python_version']),
    );
  }
}

// ---------------------------------------------------------------------------
// System-managed users & role badges
// ---------------------------------------------------------------------------

@immutable
class SystemManagedMatcher {
  SystemManagedMatcher(List<String> patterns)
    : rawPatterns = List<String>.unmodifiable(patterns),
      _regexes = [for (final pattern in patterns) ?_tryCompile(pattern)];

  static const empty = SystemManagedMatcher._empty();
  const SystemManagedMatcher._empty()
    : rawPatterns = const [],
      _regexes = const [];

  final List<String> rawPatterns;
  final List<RegExp> _regexes;

  bool get isEmpty => _regexes.isEmpty;
  bool get isNotEmpty => _regexes.isNotEmpty;

  bool matches(String userId) {
    if (_regexes.isEmpty) return false;
    for (final re in _regexes) {
      if (re.hasMatch(userId)) return true;
    }
    return false;
  }

  static RegExp? _tryCompile(String pattern) {
    if (pattern.isEmpty) return null;
    try {
      return RegExp(pattern);
    } catch (_) {
      return null;
    }
  }

  /// Extracts `asManagedUsers` from a `/.well-known/matrix/client` JSON body,
  /// checking `cc.etke.ketesa` first and falling back to legacy
  /// `cc.etke.synapse-admin`.
  factory SystemManagedMatcher.fromWellKnown(Object? json) {
    final map = asJsonMap(json);
    final section = map.containsKey('cc.etke.ketesa')
        ? asJsonMap(map['cc.etke.ketesa'])
        : asJsonMap(map['cc.etke.synapse-admin']);
    final list = asJsonList(section['asManagedUsers']);
    final patterns = <String>[
      for (final item in list)
        if (item is String && item.isNotEmpty) item,
    ];
    return patterns.isEmpty ? empty : SystemManagedMatcher(patterns);
  }
}

enum UserRoleKind {
  you,
  systemManaged,
  admin,
  federated,
  bot,
  support,
  regular,
}

@immutable
class UserRoleBadge {
  const UserRoleBadge({
    required this.kind,
    required this.label,
    required this.tooltip,
  });

  final UserRoleKind kind;
  final String label;
  final String tooltip;
}

/// Computes the highest-priority user badge (matching Ketesa's priority order:
/// You > System-managed > Admin > Federated > Bot > Support > Regular).
UserRoleBadge userRoleBadgeFor({
  required String userId,
  required String? currentUserId,
  required String? homeserverName,
  bool isAdmin = false,
  String? userType,
  bool isSystemManaged = false,
}) {
  final baseRole = _underlyingRole(
    userId: userId,
    homeserverName: homeserverName,
    isAdmin: isAdmin,
    userType: userType,
  );
  if (currentUserId != null && userId == currentUserId) {
    final suffix = baseRole.kind == UserRoleKind.regular
        ? ''
        : ' (${baseRole.label})';
    return UserRoleBadge(
      kind: UserRoleKind.you,
      label: 'You',
      tooltip: 'You$suffix',
    );
  }
  if (isSystemManaged) {
    final suffix = baseRole.kind == UserRoleKind.regular
        ? ''
        : ' (${baseRole.label})';
    return UserRoleBadge(
      kind: UserRoleKind.systemManaged,
      label: 'System',
      tooltip: 'System-managed$suffix',
    );
  }
  return baseRole;
}

UserRoleBadge _underlyingRole({
  required String userId,
  required String? homeserverName,
  required bool isAdmin,
  required String? userType,
}) {
  if (isAdmin) {
    return const UserRoleBadge(
      kind: UserRoleKind.admin,
      label: 'Admin',
      tooltip: 'Admin',
    );
  }
  final server = serverNameOfMxid(userId);
  if (homeserverName != null &&
      homeserverName.isNotEmpty &&
      server != null &&
      server != homeserverName) {
    return const UserRoleBadge(
      kind: UserRoleKind.federated,
      label: 'Federated',
      tooltip: 'Federated',
    );
  }
  if (userType == 'bot') {
    return const UserRoleBadge(
      kind: UserRoleKind.bot,
      label: 'Bot',
      tooltip: 'Bot',
    );
  }
  if (userType == 'support') {
    return const UserRoleBadge(
      kind: UserRoleKind.support,
      label: 'Support',
      tooltip: 'Support',
    );
  }
  return const UserRoleBadge(
    kind: UserRoleKind.regular,
    label: 'User',
    tooltip: 'Regular user',
  );
}

// ---------------------------------------------------------------------------
// Users
// ---------------------------------------------------------------------------

@immutable
class UserThreepid {
  const UserThreepid({
    required this.medium,
    required this.address,
    this.addedAt,
    this.validatedAt,
  });

  final String medium;
  final String address;
  final int? addedAt;
  final int? validatedAt;

  factory UserThreepid.fromJson(Object? json) {
    final map = asJsonMap(json);
    return UserThreepid(
      medium: asStringOr(map['medium']),
      address: asStringOr(map['address']),
      addedAt: normalizeEpochMs(map['added_at']),
      validatedAt: normalizeEpochMs(map['validated_at']),
    );
  }

  Map<String, Object?> toJson() => {'medium': medium, 'address': address};
}

@immutable
class UserExternalId {
  const UserExternalId({required this.authProvider, required this.externalId});

  final String authProvider;
  final String externalId;

  factory UserExternalId.fromJson(Object? json) {
    final map = asJsonMap(json);
    return UserExternalId(
      authProvider: asStringOr(map['auth_provider']),
      externalId: asStringOr(map['external_id']),
    );
  }

  Map<String, Object?> toJson() => {
    'auth_provider': authProvider,
    'external_id': externalId,
  };
}

@immutable
class AdminUser {
  const AdminUser({
    required this.name,
    this.displayname,
    this.avatarUrl,
    this.isGuest = false,
    this.admin = false,
    this.deactivated = false,
    this.erased = false,
    this.shadowBanned = false,
    this.locked = false,
    this.suspended = false,
    this.creationTsMs,
    this.lastSeenTsMs,
    this.appserviceId,
    this.consentServerNoticeSent,
    this.consentVersion,
    this.consentTsMs,
    this.userType,
    this.threepids = const [],
    this.externalIds = const [],
    this.unknownFields = const {},
  });

  final String name;
  final String? displayname;
  final String? avatarUrl;
  final bool isGuest;
  final bool admin;
  final bool deactivated;
  final bool erased;
  final bool shadowBanned;
  final bool locked;
  final bool suspended;
  final int? creationTsMs;
  final int? lastSeenTsMs;
  final String? appserviceId;
  final String? consentServerNoticeSent;
  final String? consentVersion;
  final int? consentTsMs;
  final String? userType;
  final List<UserThreepid> threepids;
  final List<UserExternalId> externalIds;
  final Map<String, Object?> unknownFields;

  String get displayLabel =>
      (displayname != null && displayname!.trim().isNotEmpty)
      ? displayname!
      : localpartOfMxid(name);

  static const _knownKeys = {
    'name',
    'displayname',
    'avatar_url',
    'is_guest',
    'admin',
    'deactivated',
    'erased',
    'shadow_banned',
    'locked',
    'suspended',
    'creation_ts',
    'last_seen_ts',
    'appservice_id',
    'consent_server_notice_sent',
    'consent_version',
    'consent_ts',
    'user_type',
    'threepids',
    'external_ids',
  };

  factory AdminUser.fromJson(Object? json) {
    final map = asJsonMap(json);
    final unknown = <String, Object?>{
      for (final entry in map.entries)
        if (!_knownKeys.contains(entry.key)) entry.key: entry.value,
    };
    return AdminUser(
      name: asStringOr(map['name']),
      displayname: asString(map['displayname']),
      avatarUrl: asString(map['avatar_url']),
      isGuest: asBool(map['is_guest']),
      admin: asBool(map['admin']),
      deactivated: asBool(map['deactivated']),
      erased: asBool(map['erased']),
      shadowBanned: asBool(map['shadow_banned']),
      locked: asBool(map['locked']),
      suspended: asBool(map['suspended']),
      creationTsMs: normalizeEpochMs(map['creation_ts']),
      lastSeenTsMs: normalizeEpochMs(map['last_seen_ts']),
      appserviceId: asString(map['appservice_id']),
      consentServerNoticeSent: asString(map['consent_server_notice_sent']),
      consentVersion: asString(map['consent_version']),
      consentTsMs: normalizeEpochMs(map['consent_ts']),
      userType: asString(map['user_type']),
      threepids: List<UserThreepid>.unmodifiable([
        for (final item in asJsonList(map['threepids']))
          UserThreepid.fromJson(item),
      ]),
      externalIds: List<UserExternalId>.unmodifiable([
        for (final item in asJsonList(map['external_ids']))
          UserExternalId.fromJson(item),
      ]),
      unknownFields: Map<String, Object?>.unmodifiable(unknown),
    );
  }
}

@immutable
class UserListPage {
  const UserListPage({required this.users, this.nextToken, this.total = 0});

  final List<AdminUser> users;
  final String? nextToken;
  final int total;

  factory UserListPage.fromJson(Object? json) {
    final map = asJsonMap(json);
    final list = asJsonList(map['users']);
    final nextRaw = map['next_token'];
    final nextToken = nextRaw == null
        ? null
        : (nextRaw is String ? nextRaw : nextRaw.toString());
    return UserListPage(
      users: List<AdminUser>.unmodifiable([
        for (final item in list) AdminUser.fromJson(item),
      ]),
      nextToken: (nextToken == null || nextToken.isEmpty) ? null : nextToken,
      total: asInt(map['total']) ?? list.length,
    );
  }
}

@immutable
class UserListQuery {
  const UserListQuery({
    this.from,
    this.limit = 50,
    this.name,
    this.userId,
    this.guests,
    this.deactivated,
    this.locked,
    this.suspended,
    this.admins,
    this.userType,
    this.orderBy = 'name',
    this.dir = 'f',
  });

  final String? from;
  final int limit;
  final String? name;
  final String? userId;
  final bool? guests;
  final bool? deactivated;
  final bool? locked;
  final bool? suspended;
  final bool? admins;
  final String? userType;
  final String orderBy;
  final String dir;

  Map<String, String> toQueryParameters({bool isV2Fallback = false}) {
    final params = <String, String>{
      'limit': limit.toString(),
      if (from != null && from!.isNotEmpty) 'from': from!,
      if (name != null && name!.isNotEmpty) 'name': name!,
      if (userId != null && userId!.isNotEmpty) 'user_id': userId!,
      if (guests != null) 'guests': guests!.toString(),
      if (deactivated != null) 'deactivated': deactivated!.toString(),
      if (locked != null) 'locked': locked!.toString(),
      if (!isV2Fallback && suspended != null)
        'suspended': suspended!.toString(),
      if (!isV2Fallback && admins != null) 'admins': admins!.toString(),
      if (!isV2Fallback && userType != null && userType!.isNotEmpty)
        'user_type': userType!,
      if (orderBy.isNotEmpty) 'order_by': orderBy,
      if (dir.isNotEmpty) 'dir': dir,
    };
    return params;
  }
}

/// Payload for `PUT /_synapse/admin/v2/users/<user_id>`. Only explicitly set
/// fields are serialised. Setting [clearUserType] sends `"user_type": null`.
@immutable
class UserUpsertPayload {
  const UserUpsertPayload({
    this.password,
    this.displayname,
    this.avatarUrl,
    this.admin,
    this.deactivated,
    this.locked,
    this.userType,
    this.clearUserType = false,
    this.threepids,
    this.externalIds,
    this.logoutDevices,
    this.extraFields = const {},
  });

  final String? password;
  final String? displayname;
  final String? avatarUrl;
  final bool? admin;
  final bool? deactivated;
  final bool? locked;
  final String? userType;
  final bool clearUserType;
  final List<UserThreepid>? threepids;
  final List<UserExternalId>? externalIds;
  final bool? logoutDevices;
  final Map<String, Object?> extraFields;

  Map<String, Object?> toJson() {
    final map = <String, Object?>{...extraFields};
    if (password != null) map['password'] = password;
    if (displayname != null) map['displayname'] = displayname;
    if (avatarUrl != null) map['avatar_url'] = avatarUrl;
    if (admin != null) map['admin'] = admin;
    if (deactivated != null) map['deactivated'] = deactivated;
    if (locked != null) map['locked'] = locked;
    if (clearUserType) {
      map['user_type'] = null;
    } else if (userType != null) {
      map['user_type'] = userType;
    }
    if (threepids != null) {
      map['threepids'] = [for (final t in threepids!) t.toJson()];
    }
    if (externalIds != null) {
      map['external_ids'] = [for (final e in externalIds!) e.toJson()];
    }
    if (logoutDevices != null) map['logout_devices'] = logoutDevices;
    return map;
  }
}

@immutable
class WhoisConnection {
  const WhoisConnection({
    required this.deviceId,
    required this.ip,
    this.lastSeenMs,
    this.userAgent,
  });

  final String deviceId;
  final String ip;
  final int? lastSeenMs;
  final String? userAgent;
}

@immutable
class UserWhois {
  const UserWhois({required this.userId, required this.connections});

  final String userId;
  final List<WhoisConnection> connections;

  factory UserWhois.fromJson(Object? json) {
    final map = asJsonMap(json);
    final userId = asStringOr(map['user_id']);
    final devices = asJsonMap(map['devices']);
    final out = <WhoisConnection>[];
    for (final entry in devices.entries) {
      final deviceId = entry.key;
      final sessions = asJsonList(asJsonMap(entry.value)['sessions']);
      for (final session in sessions) {
        final conns = asJsonList(asJsonMap(session)['connections']);
        for (final conn in conns) {
          final c = asJsonMap(conn);
          out.add(
            WhoisConnection(
              deviceId: deviceId,
              ip: asStringOr(c['ip']),
              lastSeenMs: normalizeEpochMs(c['last_seen']),
              userAgent: asString(c['user_agent']),
            ),
          );
        }
      }
    }
    return UserWhois(
      userId: userId,
      connections: List<WhoisConnection>.unmodifiable(out),
    );
  }
}

@immutable
class AdminDevice {
  const AdminDevice({
    required this.deviceId,
    required this.userId,
    this.displayName,
    this.lastSeenIp,
    this.lastSeenUserAgent,
    this.lastSeenTsMs,
    this.dehydrated = false,
  });

  final String deviceId;
  final String userId;
  final String? displayName;
  final String? lastSeenIp;
  final String? lastSeenUserAgent;
  final int? lastSeenTsMs;
  final bool dehydrated;

  factory AdminDevice.fromJson(Object? json) {
    final map = asJsonMap(json);
    return AdminDevice(
      deviceId: asStringOr(map['device_id']),
      userId: asStringOr(map['user_id']),
      displayName: asString(map['display_name']),
      lastSeenIp: asString(map['last_seen_ip']),
      lastSeenUserAgent: asString(map['last_seen_user_agent']),
      lastSeenTsMs: normalizeEpochMs(map['last_seen_ts']),
      dehydrated: asBool(map['dehydrated']),
    );
  }
}

@immutable
class UserRoomMembership {
  const UserRoomMembership({required this.roomId, required this.membership});

  final String roomId;
  final String membership;
}

@immutable
class UserMediaItem {
  const UserMediaItem({
    required this.mediaId,
    required this.mediaType,
    required this.mediaLength,
    this.uploadName,
    this.createdTsMs,
    this.lastAccessTsMs,
    this.quarantinedBy,
    this.safeFromQuarantine = false,
  });

  final String mediaId;
  final String mediaType;
  final int mediaLength;
  final String? uploadName;
  final int? createdTsMs;
  final int? lastAccessTsMs;
  final String? quarantinedBy;
  final bool safeFromQuarantine;

  bool get isQuarantined => quarantinedBy != null && quarantinedBy!.isNotEmpty;

  factory UserMediaItem.fromJson(Object? json) {
    final map = asJsonMap(json);
    return UserMediaItem(
      mediaId: asStringOr(map['media_id']),
      mediaType: asStringOr(map['media_type']),
      mediaLength: asInt(map['media_length']) ?? 0,
      uploadName: asString(map['upload_name']),
      createdTsMs: normalizeEpochMs(map['created_ts']),
      lastAccessTsMs: normalizeEpochMs(map['last_access_ts']),
      quarantinedBy: asString(map['quarantined_by']),
      safeFromQuarantine: asBool(map['safe_from_quarantine']),
    );
  }
}

@immutable
class UserMediaPage {
  const UserMediaPage({required this.media, this.nextToken, this.total = 0});

  final List<UserMediaItem> media;
  final String? nextToken;
  final int total;

  factory UserMediaPage.fromJson(Object? json) {
    final map = asJsonMap(json);
    final list = asJsonList(map['media']);
    final rawNext = map['next_token'];
    final nextToken = rawNext?.toString();
    return UserMediaPage(
      media: List<UserMediaItem>.unmodifiable([
        for (final item in list) UserMediaItem.fromJson(item),
      ]),
      nextToken: (nextToken == null || nextToken.isEmpty) ? null : nextToken,
      total: asInt(map['total']) ?? list.length,
    );
  }
}

@immutable
class AdminPusher {
  const AdminPusher({
    required this.appId,
    required this.pushkey,
    this.appDisplayName,
    this.deviceDisplayName,
    this.kind,
    this.lang,
    this.profileTag,
    this.url,
    this.format,
    this.data = const {},
  });

  final String appId;
  final String pushkey;
  final String? appDisplayName;
  final String? deviceDisplayName;
  final String? kind;
  final String? lang;
  final String? profileTag;
  final String? url;
  final String? format;
  final Map<String, Object?> data;

  factory AdminPusher.fromJson(Object? json) {
    final map = asJsonMap(json);
    final data = asJsonMap(map['data']);
    return AdminPusher(
      appId: asStringOr(map['app_id']),
      pushkey: asStringOr(map['pushkey']),
      appDisplayName: asString(map['app_display_name']),
      deviceDisplayName: asString(map['device_display_name']),
      kind: asString(map['kind']),
      lang: asString(map['lang']),
      profileTag: asString(map['profile_tag']),
      url: asString(map['url']) ?? asString(data['url']),
      format: asString(map['format']) ?? asString(data['format']),
      data: Map<String, Object?>.unmodifiable(data),
    );
  }
}

@immutable
class UserRateLimit {
  const UserRateLimit({this.messagesPerSecond, this.burstCount});

  final int? messagesPerSecond;
  final int? burstCount;

  bool get isEmpty => messagesPerSecond == null && burstCount == null;

  factory UserRateLimit.fromJson(Object? json) {
    final map = asJsonMap(json);
    return UserRateLimit(
      messagesPerSecond: asInt(map['messages_per_second']),
      burstCount: asInt(map['burst_count']),
    );
  }

  Map<String, Object?> toJson() => {
    if (messagesPerSecond != null) 'messages_per_second': messagesPerSecond,
    if (burstCount != null) 'burst_count': burstCount,
  };
}

@immutable
class UserAccountData {
  const UserAccountData({required this.global, required this.rooms});

  final Map<String, Object?> global;
  final Map<String, Object?> rooms;

  factory UserAccountData.fromJson(Object? json) {
    final map = asJsonMap(json);
    final accountData = asJsonMap(map['account_data']);
    return UserAccountData(
      global: Map<String, Object?>.unmodifiable(
        asJsonMap(accountData['global']),
      ),
      rooms: Map<String, Object?>.unmodifiable(asJsonMap(accountData['rooms'])),
    );
  }
}

@immutable
class UsernameAvailability {
  const UsernameAvailability({
    required this.available,
    this.errcode,
    this.error,
  });

  final bool available;
  final String? errcode;
  final String? error;

  factory UsernameAvailability.fromJson(Object? json) {
    final map = asJsonMap(json);
    return UsernameAvailability(
      available: asBool(map['available']),
      errcode: asString(map['errcode']),
      error: asString(map['error']),
    );
  }
}

@immutable
class LoginAsUserResult {
  const LoginAsUserResult({
    required this.accessToken,
    this.userId,
    this.homeServer,
    this.deviceId,
  });

  final String accessToken;
  final String? userId;
  final String? homeServer;
  final String? deviceId;

  factory LoginAsUserResult.fromJson(Object? json) {
    final map = asJsonMap(json);
    return LoginAsUserResult(
      accessToken: asStringOr(map['access_token']),
      userId: asString(map['user_id']),
      homeServer: asString(map['home_server']),
      deviceId: asString(map['device_id']),
    );
  }
}

@immutable
class RedactStatus {
  const RedactStatus({
    required this.redactId,
    required this.status,
    this.failedRedactions = const {},
    this.error,
  });

  final String redactId;
  final String status;
  final Map<String, String> failedRedactions;
  final String? error;

  bool get isActive => status == 'active';
  bool get isComplete => status == 'complete';
  bool get isFailed => status == 'failed';

  factory RedactStatus.fromJson(String redactId, Object? json) {
    final map = asJsonMap(json);
    final rawFailed = asJsonMap(map['failed_redactions']);
    return RedactStatus(
      redactId: redactId,
      status: asStringOr(map['status'], 'unknown'),
      failedRedactions: Map<String, String>.unmodifiable({
        for (final entry in rawFailed.entries)
          entry.key: entry.value?.toString() ?? '',
      }),
      error: asString(map['error']),
    );
  }
}

// ---------------------------------------------------------------------------
// Rooms
// ---------------------------------------------------------------------------

@immutable
class AdminRoom {
  const AdminRoom({
    required this.roomId,
    this.name,
    this.canonicalAlias,
    this.avatarUrl,
    this.topic,
    this.joinedMembers = 0,
    this.joinedLocalMembers = 0,
    this.joinedLocalDevices,
    this.version,
    this.creator,
    this.encryption,
    this.federatable = false,
    this.public = false,
    this.joinRules,
    this.guestAccess,
    this.historyVisibility,
    this.stateEvents = 0,
    this.roomType,
  });

  final String roomId;
  final String? name;
  final String? canonicalAlias;
  final String? avatarUrl;
  final String? topic;
  final int joinedMembers;
  final int joinedLocalMembers;
  final int? joinedLocalDevices;
  final String? version;
  final String? creator;
  final String? encryption;
  final bool federatable;
  final bool public;
  final String? joinRules;
  final String? guestAccess;
  final String? historyVisibility;
  final int stateEvents;
  final String? roomType;

  bool get isEncrypted => encryption != null && encryption!.isNotEmpty;
  bool get isSpace => roomType == 'm.space';

  String get displayLabel {
    if (name != null && name!.trim().isNotEmpty) return name!;
    if (canonicalAlias != null && canonicalAlias!.trim().isNotEmpty) {
      return canonicalAlias!;
    }
    return roomId;
  }

  factory AdminRoom.fromJson(Object? json) {
    final map = asJsonMap(json);
    final rawVersion = map['version'];
    return AdminRoom(
      roomId: asStringOr(map['room_id']),
      name: asString(map['name']),
      canonicalAlias: asString(map['canonical_alias']),
      avatarUrl: asString(map['avatar_url']) ?? asString(map['avatar']),
      topic: asString(map['topic']),
      joinedMembers: asInt(map['joined_members']) ?? 0,
      joinedLocalMembers: asInt(map['joined_local_members']) ?? 0,
      joinedLocalDevices: asInt(map['joined_local_devices']),
      version: rawVersion?.toString(),
      creator: asString(map['creator']),
      encryption: asString(map['encryption']),
      federatable: asBool(map['federatable']),
      public: asBool(map['public']),
      joinRules: asString(map['join_rules']),
      guestAccess: asString(map['guest_access']),
      historyVisibility: asString(map['history_visibility']),
      stateEvents: asInt(map['state_events']) ?? 0,
      roomType: asString(map['room_type']),
    );
  }
}

@immutable
class RoomListPage {
  const RoomListPage({
    required this.rooms,
    this.nextBatch,
    this.prevBatch,
    this.offset = 0,
    this.totalRooms = 0,
  });

  final List<AdminRoom> rooms;
  final int? nextBatch;
  final int? prevBatch;
  final int offset;
  final int totalRooms;

  factory RoomListPage.fromJson(Object? json) {
    final map = asJsonMap(json);
    final list = asJsonList(map['rooms']);
    return RoomListPage(
      rooms: List<AdminRoom>.unmodifiable([
        for (final item in list) AdminRoom.fromJson(item),
      ]),
      nextBatch: asInt(map['next_batch']),
      prevBatch: asInt(map['prev_batch']),
      offset: asInt(map['offset']) ?? 0,
      totalRooms: asInt(map['total_rooms']) ?? list.length,
    );
  }
}

@immutable
class RoomListQuery {
  const RoomListQuery({
    this.from,
    this.limit = 50,
    this.searchTerm,
    this.orderBy = 'name',
    this.dir = 'f',
    this.publicRooms,
    this.emptyRooms,
  });

  final int? from;
  final int limit;
  final String? searchTerm;
  final String orderBy;
  final String dir;
  final bool? publicRooms;
  final bool? emptyRooms;

  Map<String, String> toQueryParameters() => {
    'limit': limit.toString(),
    if (from != null) 'from': from!.toString(),
    if (searchTerm != null && searchTerm!.isNotEmpty)
      'search_term': searchTerm!,
    if (orderBy.isNotEmpty) 'order_by': orderBy,
    if (dir.isNotEmpty) 'dir': dir,
    if (publicRooms != null) 'public_rooms': publicRooms!.toString(),
    if (emptyRooms != null) 'empty_rooms': emptyRooms!.toString(),
  };
}

@immutable
class RoomEventRecord {
  const RoomEventRecord({
    required this.eventId,
    required this.type,
    required this.sender,
    this.roomId,
    this.stateKey,
    this.originServerTsMs,
    this.content = const {},
    this.unsigned = const {},
    this.raw = const {},
  });

  final String eventId;
  final String type;
  final String sender;
  final String? roomId;
  final String? stateKey;
  final int? originServerTsMs;
  final Map<String, Object?> content;
  final Map<String, Object?> unsigned;
  final Map<String, Object?> raw;

  factory RoomEventRecord.fromJson(Object? json) {
    final map = asJsonMap(json);
    return RoomEventRecord(
      eventId: asStringOr(map['event_id']),
      type: asStringOr(map['type']),
      sender: asStringOr(map['sender'], asStringOr(map['user_id'])),
      roomId: asString(map['room_id']),
      stateKey: asString(map['state_key']),
      originServerTsMs: normalizeEpochMs(map['origin_server_ts']),
      content: Map<String, Object?>.unmodifiable(asJsonMap(map['content'])),
      unsigned: Map<String, Object?>.unmodifiable(asJsonMap(map['unsigned'])),
      raw: Map<String, Object?>.unmodifiable(map),
    );
  }
}

@immutable
class RoomMessagesPage {
  const RoomMessagesPage({
    required this.chunk,
    required this.start,
    this.end,
    this.state = const [],
  });

  final List<RoomEventRecord> chunk;
  final String start;
  final String? end;
  final List<RoomEventRecord> state;

  factory RoomMessagesPage.fromJson(Object? json) {
    final map = asJsonMap(json);
    return RoomMessagesPage(
      chunk: List<RoomEventRecord>.unmodifiable([
        for (final item in asJsonList(map['chunk']))
          RoomEventRecord.fromJson(item),
      ]),
      start: asStringOr(map['start']),
      end: asString(map['end']),
      state: List<RoomEventRecord>.unmodifiable([
        for (final item in asJsonList(map['state']))
          RoomEventRecord.fromJson(item),
      ]),
    );
  }
}

@immutable
class TimestampToEventResult {
  const TimestampToEventResult({required this.eventId, this.originServerTsMs});

  final String eventId;
  final int? originServerTsMs;

  factory TimestampToEventResult.fromJson(Object? json) {
    final map = asJsonMap(json);
    return TimestampToEventResult(
      eventId: asStringOr(map['event_id']),
      originServerTsMs: normalizeEpochMs(map['origin_server_ts']),
    );
  }
}

@immutable
class EventContextResult {
  const EventContextResult({
    required this.event,
    this.eventsBefore = const [],
    this.eventsAfter = const [],
    this.start,
    this.end,
    this.state = const [],
  });

  final RoomEventRecord event;
  final List<RoomEventRecord> eventsBefore;
  final List<RoomEventRecord> eventsAfter;
  final String? start;
  final String? end;
  final List<RoomEventRecord> state;

  factory EventContextResult.fromJson(Object? json) {
    final map = asJsonMap(json);
    return EventContextResult(
      event: RoomEventRecord.fromJson(map['event']),
      eventsBefore: List<RoomEventRecord>.unmodifiable([
        for (final item in asJsonList(map['events_before']))
          RoomEventRecord.fromJson(item),
      ]),
      eventsAfter: List<RoomEventRecord>.unmodifiable([
        for (final item in asJsonList(map['events_after']))
          RoomEventRecord.fromJson(item),
      ]),
      start: asString(map['start']),
      end: asString(map['end']),
      state: List<RoomEventRecord>.unmodifiable([
        for (final item in asJsonList(map['state']))
          RoomEventRecord.fromJson(item),
      ]),
    );
  }
}

@immutable
class RoomHierarchyChild {
  const RoomHierarchyChild({
    required this.roomId,
    this.via = const [],
    this.suggested = false,
    this.order,
  });

  final String roomId;
  final List<String> via;
  final bool suggested;
  final String? order;

  factory RoomHierarchyChild.fromJson(Object? json) {
    final map = asJsonMap(json);
    final content = asJsonMap(map['content']);
    return RoomHierarchyChild(
      roomId: asStringOr(map['state_key']),
      via: List<String>.unmodifiable([
        for (final v in asJsonList(content['via']))
          if (v is String) v,
      ]),
      suggested: asBool(content['suggested']),
      order: asString(content['order']),
    );
  }
}

@immutable
class RoomHierarchyRoom {
  const RoomHierarchyRoom({
    required this.roomId,
    this.name,
    this.topic,
    this.canonicalAlias,
    this.avatarUrl,
    this.roomType,
    this.numJoinedMembers = 0,
    this.joinRule,
    this.guestCanJoin = false,
    this.worldReadable = false,
    this.childrenState = const [],
  });

  final String roomId;
  final String? name;
  final String? topic;
  final String? canonicalAlias;
  final String? avatarUrl;
  final String? roomType;
  final int numJoinedMembers;
  final String? joinRule;
  final bool guestCanJoin;
  final bool worldReadable;
  final List<RoomHierarchyChild> childrenState;

  bool get isSpace => roomType == 'm.space';

  String get displayLabel => (name != null && name!.trim().isNotEmpty)
      ? name!
      : (canonicalAlias != null && canonicalAlias!.trim().isNotEmpty)
      ? canonicalAlias!
      : roomId;

  factory RoomHierarchyRoom.fromJson(Object? json) {
    final map = asJsonMap(json);
    return RoomHierarchyRoom(
      roomId: asStringOr(map['room_id']),
      name: asString(map['name']),
      topic: asString(map['topic']),
      canonicalAlias: asString(map['canonical_alias']),
      avatarUrl: asString(map['avatar_url']),
      roomType: asString(map['room_type']),
      numJoinedMembers: asInt(map['num_joined_members']) ?? 0,
      joinRule: asString(map['join_rule']),
      guestCanJoin: asBool(map['guest_can_join']),
      worldReadable: asBool(map['world_readable']),
      childrenState: List<RoomHierarchyChild>.unmodifiable([
        for (final item in asJsonList(map['children_state']))
          RoomHierarchyChild.fromJson(item),
      ]),
    );
  }
}

@immutable
class RoomHierarchyPage {
  const RoomHierarchyPage({required this.rooms, this.nextBatch});

  final List<RoomHierarchyRoom> rooms;
  final String? nextBatch;

  factory RoomHierarchyPage.fromJson(Object? json) {
    final map = asJsonMap(json);
    return RoomHierarchyPage(
      rooms: List<RoomHierarchyRoom>.unmodifiable([
        for (final item in asJsonList(map['rooms']))
          RoomHierarchyRoom.fromJson(item),
      ]),
      nextBatch: asString(map['next_batch']),
    );
  }
}

@immutable
class RoomMediaList {
  const RoomMediaList({required this.local, required this.remote});

  final List<String> local;
  final List<String> remote;

  factory RoomMediaList.fromJson(Object? json) {
    final map = asJsonMap(json);
    return RoomMediaList(
      local: List<String>.unmodifiable([
        for (final item in asJsonList(map['local']))
          if (item is String) item,
      ]),
      remote: List<String>.unmodifiable([
        for (final item in asJsonList(map['remote']))
          if (item is String) item,
      ]),
    );
  }
}

@immutable
class ForwardExtremity {
  const ForwardExtremity({
    required this.eventId,
    this.stateGroup,
    this.depth,
    this.receivedTsMs,
  });

  final String eventId;
  final int? stateGroup;
  final int? depth;
  final int? receivedTsMs;

  factory ForwardExtremity.fromJson(Object? json) {
    final map = asJsonMap(json);
    return ForwardExtremity(
      eventId: asStringOr(map['event_id']),
      stateGroup: asInt(map['state_group']),
      depth: asInt(map['depth']),
      receivedTsMs: normalizeEpochMs(map['received_ts']),
    );
  }
}

@immutable
class ForwardExtremitiesResult {
  const ForwardExtremitiesResult({required this.count, required this.results});

  final int count;
  final List<ForwardExtremity> results;

  factory ForwardExtremitiesResult.fromJson(Object? json) {
    final map = asJsonMap(json);
    final list = asJsonList(map['results']);
    return ForwardExtremitiesResult(
      count: asInt(map['count']) ?? list.length,
      results: List<ForwardExtremity>.unmodifiable([
        for (final item in list) ForwardExtremity.fromJson(item),
      ]),
    );
  }
}

@immutable
class RoomDeleteOptions {
  const RoomDeleteOptions({
    this.block = false,
    this.purge = true,
    this.forcePurge = false,
    this.message,
    this.newRoomUserId,
    this.roomName,
  });

  final bool block;
  final bool purge;
  final bool forcePurge;
  final String? message;
  final String? newRoomUserId;
  final String? roomName;

  Map<String, Object?> toJson() => {
    'block': block,
    'purge': purge,
    'force_purge': purge && forcePurge,
    if (message != null && message!.trim().isNotEmpty)
      'message': message!.trim(),
    if (newRoomUserId != null && newRoomUserId!.trim().isNotEmpty)
      'new_room_user_id': newRoomUserId!.trim(),
    if (roomName != null && roomName!.trim().isNotEmpty)
      'room_name': roomName!.trim(),
  };
}

@immutable
class RoomDeleteStatus {
  const RoomDeleteStatus({
    required this.deleteId,
    required this.status,
    this.error,
    this.kickedUsers = const [],
    this.failedToKickUsers = const [],
    this.localAliases = const [],
    this.newRoomId,
  });

  final String deleteId;
  final String status;
  final String? error;
  final List<String> kickedUsers;
  final List<String> failedToKickUsers;
  final List<String> localAliases;
  final String? newRoomId;

  bool get isActive => status == 'shutting_down' || status == 'purging';
  bool get isComplete => status == 'complete';
  bool get isFailed => status == 'failed';

  factory RoomDeleteStatus.fromJson(String deleteId, Object? json) {
    final map = asJsonMap(json);
    final shutdown = asJsonMap(map['shutdown_room']);
    return RoomDeleteStatus(
      deleteId: deleteId,
      status: asStringOr(map['status'], 'unknown'),
      error: asString(map['error']),
      kickedUsers: List<String>.unmodifiable([
        for (final u in asJsonList(shutdown['kicked_users']))
          if (u is String) u,
      ]),
      failedToKickUsers: List<String>.unmodifiable([
        for (final u in asJsonList(shutdown['failed_to_kick_users']))
          if (u is String) u,
      ]),
      localAliases: List<String>.unmodifiable([
        for (final a in asJsonList(shutdown['local_aliases']))
          if (a is String) a,
      ]),
      newRoomId: asString(shutdown['new_room_id']),
    );
  }
}

@immutable
class PurgeHistoryStatus {
  const PurgeHistoryStatus({
    required this.purgeId,
    required this.status,
    this.error,
  });

  final String purgeId;
  final String status;
  final String? error;

  bool get isActive => status == 'active';
  bool get isComplete => status == 'complete';
  bool get isFailed => status == 'failed';

  factory PurgeHistoryStatus.fromJson(String purgeId, Object? json) {
    final map = asJsonMap(json);
    return PurgeHistoryStatus(
      purgeId: purgeId,
      status: asStringOr(map['status'], 'unknown'),
      error: asString(map['error']),
    );
  }
}

// ---------------------------------------------------------------------------
// Room directory
// ---------------------------------------------------------------------------

@immutable
class PublicRoomEntry {
  const PublicRoomEntry({
    required this.roomId,
    this.name,
    this.topic,
    this.canonicalAlias,
    this.avatarUrl,
    this.numJoinedMembers = 0,
    this.worldReadable = false,
    this.guestCanJoin = false,
    this.roomType,
  });

  final String roomId;
  final String? name;
  final String? topic;
  final String? canonicalAlias;
  final String? avatarUrl;
  final int numJoinedMembers;
  final bool worldReadable;
  final bool guestCanJoin;
  final String? roomType;

  String get displayLabel => (name != null && name!.trim().isNotEmpty)
      ? name!
      : (canonicalAlias != null && canonicalAlias!.trim().isNotEmpty)
      ? canonicalAlias!
      : roomId;

  factory PublicRoomEntry.fromJson(Object? json) {
    final map = asJsonMap(json);
    return PublicRoomEntry(
      roomId: asStringOr(map['room_id']),
      name: asString(map['name']),
      topic: asString(map['topic']),
      canonicalAlias: asString(map['canonical_alias']),
      avatarUrl: asString(map['avatar_url']),
      numJoinedMembers: asInt(map['num_joined_members']) ?? 0,
      worldReadable: asBool(map['world_readable']),
      guestCanJoin: asBool(map['guest_can_join']),
      roomType: asString(map['room_type']),
    );
  }
}

@immutable
class PublicRoomsPage {
  const PublicRoomsPage({
    required this.chunk,
    this.nextBatch,
    this.totalRoomCountEstimate,
  });

  final List<PublicRoomEntry> chunk;
  final String? nextBatch;
  final int? totalRoomCountEstimate;

  factory PublicRoomsPage.fromJson(Object? json) {
    final map = asJsonMap(json);
    return PublicRoomsPage(
      chunk: List<PublicRoomEntry>.unmodifiable([
        for (final item in asJsonList(map['chunk']))
          PublicRoomEntry.fromJson(item),
      ]),
      nextBatch: asString(map['next_batch']),
      totalRoomCountEstimate: asInt(map['total_room_count_estimate']),
    );
  }
}

// ---------------------------------------------------------------------------
// Reports
// ---------------------------------------------------------------------------

@immutable
class EventReport {
  const EventReport({
    required this.id,
    this.receivedTsMs,
    required this.roomId,
    this.name,
    required this.eventId,
    required this.userId,
    this.reason,
    this.score,
    required this.sender,
    this.canonicalAlias,
    this.eventJson,
  });

  final int id;
  final int? receivedTsMs;
  final String roomId;
  final String? name;
  final String eventId;
  final String userId;
  final String? reason;
  final int? score;
  final String sender;
  final String? canonicalAlias;
  final Map<String, Object?>? eventJson;

  factory EventReport.fromJson(Object? json) {
    final map = asJsonMap(json);
    final rawEvent = map['event_json'];
    return EventReport(
      id: asInt(map['id']) ?? 0,
      receivedTsMs: normalizeEpochMs(map['received_ts']),
      roomId: asStringOr(map['room_id']),
      name: asString(map['name']),
      eventId: asStringOr(map['event_id']),
      userId: asStringOr(map['user_id']),
      reason: asString(map['reason']),
      score: asInt(map['score']),
      sender: asStringOr(map['sender']),
      canonicalAlias: asString(map['canonical_alias']),
      eventJson: rawEvent is Map
          ? Map<String, Object?>.unmodifiable(asJsonMap(rawEvent))
          : null,
    );
  }
}

@immutable
class EventReportsPage {
  const EventReportsPage({
    required this.eventReports,
    this.nextToken,
    this.total = 0,
  });

  final List<EventReport> eventReports;
  final int? nextToken;
  final int total;

  factory EventReportsPage.fromJson(Object? json) {
    final map = asJsonMap(json);
    final list = asJsonList(map['event_reports']);
    return EventReportsPage(
      eventReports: List<EventReport>.unmodifiable([
        for (final item in list) EventReport.fromJson(item),
      ]),
      nextToken: asInt(map['next_token']),
      total: asInt(map['total']) ?? list.length,
    );
  }
}

@immutable
class UserReport {
  const UserReport({
    required this.id,
    this.receivedTsMs,
    required this.userId,
    required this.targetUserId,
    this.reason,
  });

  final int id;
  final int? receivedTsMs;
  final String userId;
  final String targetUserId;
  final String? reason;

  factory UserReport.fromJson(Object? json) {
    final map = asJsonMap(json);
    return UserReport(
      id: asInt(map['id']) ?? 0,
      receivedTsMs: normalizeEpochMs(map['received_ts']),
      userId: asStringOr(map['user_id']),
      targetUserId: asStringOr(map['target_user_id']),
      reason: asString(map['reason']),
    );
  }
}

@immutable
class UserReportsPage {
  const UserReportsPage({
    required this.userReports,
    this.nextToken,
    this.total = 0,
  });

  final List<UserReport> userReports;
  final int? nextToken;
  final int total;

  factory UserReportsPage.fromJson(Object? json) {
    final map = asJsonMap(json);
    final list = asJsonList(map['user_reports']);
    return UserReportsPage(
      userReports: List<UserReport>.unmodifiable([
        for (final item in list) UserReport.fromJson(item),
      ]),
      nextToken: asInt(map['next_token']),
      total: asInt(map['total']) ?? list.length,
    );
  }
}

// ---------------------------------------------------------------------------
// Registration tokens
// ---------------------------------------------------------------------------

@immutable
class RegistrationToken {
  const RegistrationToken({
    required this.token,
    this.usesAllowed,
    this.pending = 0,
    this.completed = 0,
    this.expiryTimeMs,
  });

  final String token;
  final int? usesAllowed;
  final int pending;
  final int completed;
  final int? expiryTimeMs;

  bool isValidAt(int nowMs) {
    if (usesAllowed != null && completed + pending >= usesAllowed!) {
      return false;
    }
    if (expiryTimeMs != null && expiryTimeMs! <= nowMs) return false;
    return true;
  }

  factory RegistrationToken.fromJson(Object? json) {
    final map = asJsonMap(json);
    return RegistrationToken(
      token: asStringOr(map['token']),
      usesAllowed: asInt(map['uses_allowed']),
      pending: asInt(map['pending']) ?? 0,
      completed: asInt(map['completed']) ?? 0,
      expiryTimeMs: normalizeEpochMs(map['expiry_time']),
    );
  }
}

// ---------------------------------------------------------------------------
// Media tools & statistics
// ---------------------------------------------------------------------------

@immutable
class MediaInfo {
  const MediaInfo({
    required this.mediaOrigin,
    required this.mediaId,
    required this.mediaType,
    required this.mediaLength,
    this.uploadName,
    this.createdTsMs,
    this.lastAccessTsMs,
    this.quarantinedBy,
    this.safeFromQuarantine = false,
    this.userId,
    this.sha256,
    this.raw = const {},
  });

  final String mediaOrigin;
  final String mediaId;
  final String mediaType;
  final int mediaLength;
  final String? uploadName;
  final int? createdTsMs;
  final int? lastAccessTsMs;
  final String? quarantinedBy;
  final bool safeFromQuarantine;
  final String? userId;
  final String? sha256;
  final Map<String, Object?> raw;

  bool get isQuarantined => quarantinedBy != null && quarantinedBy!.isNotEmpty;

  factory MediaInfo.fromJson(Object? json) {
    final root = asJsonMap(json);
    final map = root.containsKey('media_info')
        ? asJsonMap(root['media_info'])
        : root;
    return MediaInfo(
      mediaOrigin: asStringOr(map['media_origin']),
      mediaId: asStringOr(map['media_id']),
      mediaType: asStringOr(map['media_type']),
      mediaLength: asInt(map['media_length']) ?? 0,
      uploadName: asString(map['upload_name']),
      createdTsMs: normalizeEpochMs(map['created_ts']),
      lastAccessTsMs: normalizeEpochMs(map['last_access_ts']),
      quarantinedBy: asString(map['quarantined_by']),
      safeFromQuarantine: asBool(map['safe_from_quarantine']),
      userId: asString(map['user_id']),
      sha256: asString(map['sha256']),
      raw: Map<String, Object?>.unmodifiable(map),
    );
  }
}

@immutable
class DeleteMediaResult {
  const DeleteMediaResult({required this.deletedMedia, required this.total});

  final List<String> deletedMedia;
  final int total;

  factory DeleteMediaResult.fromJson(Object? json) {
    final map = asJsonMap(json);
    final list = [
      for (final item in asJsonList(map['deleted_media']))
        if (item != null) item.toString(),
    ];
    return DeleteMediaResult(
      deletedMedia: List<String>.unmodifiable(list),
      total: asInt(map['total']) ?? list.length,
    );
  }
}

@immutable
class UserMediaStatistic {
  const UserMediaStatistic({
    required this.userId,
    this.displayname,
    this.mediaCount = 0,
    this.mediaLength = 0,
  });

  final String userId;
  final String? displayname;
  final int mediaCount;
  final int mediaLength;

  factory UserMediaStatistic.fromJson(Object? json) {
    final map = asJsonMap(json);
    return UserMediaStatistic(
      userId: asStringOr(map['user_id']),
      displayname: asString(map['displayname']),
      mediaCount: asInt(map['media_count']) ?? 0,
      mediaLength: asInt(map['media_length']) ?? 0,
    );
  }
}

@immutable
class UserMediaStatsPage {
  const UserMediaStatsPage({
    required this.users,
    this.nextToken,
    this.total = 0,
  });

  final List<UserMediaStatistic> users;
  final int? nextToken;
  final int total;

  factory UserMediaStatsPage.fromJson(Object? json) {
    final map = asJsonMap(json);
    final list = asJsonList(map['users']);
    return UserMediaStatsPage(
      users: List<UserMediaStatistic>.unmodifiable([
        for (final item in list) UserMediaStatistic.fromJson(item),
      ]),
      nextToken: asInt(map['next_token']),
      total: asInt(map['total']) ?? list.length,
    );
  }
}

@immutable
class DatabaseRoomStatistic {
  const DatabaseRoomStatistic({
    required this.roomId,
    required this.estimatedSize,
  });

  final String roomId;
  final int estimatedSize;

  factory DatabaseRoomStatistic.fromJson(Object? json) {
    final map = asJsonMap(json);
    return DatabaseRoomStatistic(
      roomId: asStringOr(map['room_id']),
      estimatedSize: asInt(map['estimated_size']) ?? 0,
    );
  }
}

// ---------------------------------------------------------------------------
// Federation
// ---------------------------------------------------------------------------

@immutable
class FederationDestination {
  const FederationDestination({
    required this.destination,
    this.retryLastTsMs,
    this.retryIntervalMs = 0,
    this.failureTsMs,
    this.lastSuccessfulStreamOrdering,
  });

  final String destination;
  final int? retryLastTsMs;
  final int retryIntervalMs;
  final int? failureTsMs;
  final int? lastSuccessfulStreamOrdering;

  bool get isFailing => (failureTsMs ?? 0) > 0 || (retryLastTsMs ?? 0) > 0;
  bool get canResetConnection => (failureTsMs ?? 0) > 0;

  factory FederationDestination.fromJson(Object? json) {
    final map = asJsonMap(json);
    return FederationDestination(
      destination: asStringOr(map['destination']),
      retryLastTsMs: normalizeEpochMs(map['retry_last_ts']),
      retryIntervalMs: asInt(map['retry_interval']) ?? 0,
      failureTsMs: normalizeEpochMs(map['failure_ts']),
      lastSuccessfulStreamOrdering: asInt(
        map['last_successful_stream_ordering'],
      ),
    );
  }
}

@immutable
class FederationDestinationsPage {
  const FederationDestinationsPage({
    required this.destinations,
    this.nextToken,
    this.total = 0,
  });

  final List<FederationDestination> destinations;
  final String? nextToken;
  final int total;

  factory FederationDestinationsPage.fromJson(Object? json) {
    final map = asJsonMap(json);
    final list = asJsonList(map['destinations']);
    final rawNext = map['next_token'];
    final nextToken = rawNext?.toString();
    return FederationDestinationsPage(
      destinations: List<FederationDestination>.unmodifiable([
        for (final item in list) FederationDestination.fromJson(item),
      ]),
      nextToken: (nextToken == null || nextToken.isEmpty) ? null : nextToken,
      total: asInt(map['total']) ?? list.length,
    );
  }
}

@immutable
class DestinationRoom {
  const DestinationRoom({required this.roomId, this.streamOrdering});

  final String roomId;
  final int? streamOrdering;

  factory DestinationRoom.fromJson(Object? json) {
    final map = asJsonMap(json);
    return DestinationRoom(
      roomId: asStringOr(map['room_id']),
      streamOrdering: asInt(map['stream_ordering']),
    );
  }
}

@immutable
class DestinationRoomsPage {
  const DestinationRoomsPage({
    required this.rooms,
    this.nextToken,
    this.total = 0,
  });

  final List<DestinationRoom> rooms;
  final String? nextToken;
  final int total;

  factory DestinationRoomsPage.fromJson(Object? json) {
    final map = asJsonMap(json);
    final list = asJsonList(map['rooms']);
    final rawNext = map['next_token'];
    final nextToken = rawNext?.toString();
    return DestinationRoomsPage(
      rooms: List<DestinationRoom>.unmodifiable([
        for (final item in list) DestinationRoom.fromJson(item),
      ]),
      nextToken: (nextToken == null || nextToken.isEmpty) ? null : nextToken,
      total: asInt(map['total']) ?? list.length,
    );
  }
}

// ---------------------------------------------------------------------------
// Scheduled tasks
// ---------------------------------------------------------------------------

@immutable
class ScheduledTask {
  const ScheduledTask({
    required this.id,
    required this.action,
    required this.status,
    this.timestampMs,
    this.resourceId,
    this.result,
    this.error,
  });

  final String id;
  final String action;
  final String status;
  final int? timestampMs;
  final String? resourceId;
  final Object? result;
  final String? error;

  factory ScheduledTask.fromJson(Object? json) {
    final map = asJsonMap(json);
    return ScheduledTask(
      id: map['id']?.toString() ?? '',
      action: asStringOr(map['action']),
      status: asStringOr(map['status']),
      timestampMs: normalizeEpochMs(map['timestamp_ms']),
      resourceId: asString(map['resource_id']),
      result: map['result'],
      error: asString(map['error']),
    );
  }
}

// ---------------------------------------------------------------------------
// Admin client config (account data)
// ---------------------------------------------------------------------------

@immutable
class AdminClientConfig {
  const AdminClientConfig({
    this.returnSoftFailedEvents = false,
    this.returnPolicyServerSpammyEvents = false,
    this.unknownFields = const {},
  });

  static const eventType = 'io.element.synapse.admin_client_config';

  final bool returnSoftFailedEvents;
  final bool returnPolicyServerSpammyEvents;
  final Map<String, Object?> unknownFields;

  AdminClientConfig copyWith({
    bool? returnSoftFailedEvents,
    bool? returnPolicyServerSpammyEvents,
  }) => AdminClientConfig(
    returnSoftFailedEvents:
        returnSoftFailedEvents ?? this.returnSoftFailedEvents,
    returnPolicyServerSpammyEvents:
        returnPolicyServerSpammyEvents ?? this.returnPolicyServerSpammyEvents,
    unknownFields: unknownFields,
  );

  factory AdminClientConfig.fromJson(Object? json) {
    final map = asJsonMap(json);
    final unknown = <String, Object?>{
      for (final entry in map.entries)
        if (entry.key != 'return_soft_failed_events' &&
            entry.key != 'return_policy_server_spammy_events')
          entry.key: entry.value,
    };
    return AdminClientConfig(
      returnSoftFailedEvents: asBool(map['return_soft_failed_events']),
      returnPolicyServerSpammyEvents: asBool(
        map['return_policy_server_spammy_events'],
      ),
      unknownFields: Map<String, Object?>.unmodifiable(unknown),
    );
  }

  /// Preserves any unknown keys read from the server when writing back.
  Map<String, Object?> toJson() => {
    ...unknownFields,
    'return_soft_failed_events': returnSoftFailedEvents,
    'return_policy_server_spammy_events': returnPolicyServerSpammyEvents,
  };
}
