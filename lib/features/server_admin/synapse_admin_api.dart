// Live Synapse Admin API client over raw HTTP.
//
// Uses its own `http.Client` rather than `client.httpClient` so the app's
// `MatrixSendGuard` (which guards room timeline sends) cannot interfere with
// admin endpoints, and so unit tests can inject a `MockClient`.
//
// Security invariants:
// - URLs are built exclusively from `client.homeserver`.
// - Requires `https`; `http` is permitted only for loopback hosts
//   (`localhost`, `127.0.0.1`, `::1`).
// - Bearer token is sent only to that exact origin (`scheme`, `host`, `port`).
// - `followRedirects = false` on every request so tokens cannot leak on 3xx.
// - Every request calls `await client.ensureNotSoftLoggedOut()`, reads the
//   current `client.accessToken`, and verifies the pinned `(client, userId,
//   deviceId)` before and after every await.
// - Every dynamic path segment is percent-encoded with `Uri.encodeComponent`.
// - Every JSON response is bounded to [maxResponseBytes] (default 8 MiB) and
//   bounded by a request timeout (30 s default, 90 s for long operations).
import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:matrix/matrix.dart' as matrix;

import '../../room_events.dart';
import 'server_admin_api.dart';
import 'server_admin_models.dart';

class SynapseAdminApi implements ServerAdminApi {
  SynapseAdminApi(
    this._sdk, {
    http.Client? httpClient,
    this.defaultTimeout = const Duration(seconds: 30),
    this.longTimeout = const Duration(seconds: 90),
    this.maxResponseBytes = 8 * 1024 * 1024,
  }) : _httpClient = httpClient ?? http.Client();

  final MatrixSdkAccess _sdk;
  final http.Client _httpClient;
  final Duration defaultTimeout;
  final Duration longTimeout;
  final int maxResponseBytes;

  _SessionKey? _adminCacheKey;
  bool? _adminCacheValue;
  _SessionKey? _managedCacheKey;
  SystemManagedMatcher? _managedCacheValue;

  @override
  String? get currentUserId {
    final client = _sdk.sdkClient;
    if (client == null || !_sdk.isSessionCurrent(client)) return null;
    return client.userID;
  }

  @override
  String? get homeserverName => serverNameOfMxid(currentUserId);

  // --- Session & URL guards ------------------------------------------------

  ({matrix.Client client, String userId, String? deviceId, Uri homeserver})
  _pinSession() {
    final client = _sdk.sdkClient;
    if (client == null ||
        !_sdk.isSessionCurrent(client) ||
        !client.isLogged() ||
        client.userID == null ||
        client.homeserver == null) {
      throw const ServerAdminException(
        statusCode: 401,
        error: 'Not signed in.',
      );
    }
    return (
      client: client,
      userId: client.userID!,
      deviceId: client.deviceID,
      homeserver: client.homeserver!,
    );
  }

  void _ensurePinned(
    matrix.Client client,
    String userId,
    String? deviceId,
    Uri homeserver,
  ) {
    if (!_sdk.isSessionCurrent(client) ||
        !client.isLogged() ||
        client.userID != userId ||
        client.deviceID != deviceId ||
        client.homeserver != homeserver) {
      throw StateError('Session changed');
    }
  }

  static bool _isLoopbackHost(String host) {
    final lower = host.toLowerCase();
    return lower == 'localhost' || lower == '127.0.0.1' || lower == '::1';
  }

  static Uri _validateHomeserver(Uri homeserver) {
    final scheme = homeserver.scheme.toLowerCase();
    if (homeserver.host.isEmpty) {
      throw const ServerAdminException(error: 'Homeserver URL has no host.');
    }
    if (scheme == 'https') return homeserver;
    if (scheme == 'http' && _isLoopbackHost(homeserver.host)) {
      return homeserver;
    }
    throw const ServerAdminException(
      error: 'Admin API requires an HTTPS homeserver URL.',
    );
  }

  static bool _sameOrigin(Uri a, Uri b) {
    int effectivePort(Uri u) =>
        u.hasPort ? u.port : (u.scheme.toLowerCase() == 'https' ? 443 : 80);
    return a.scheme.toLowerCase() == b.scheme.toLowerCase() &&
        a.host.toLowerCase() == b.host.toLowerCase() &&
        effectivePort(a) == effectivePort(b);
  }

  static String _originString(Uri uri) {
    final host = uri.host.contains(':') ? '[${uri.host}]' : uri.host;
    final defaultPort = uri.scheme.toLowerCase() == 'https' ? 443 : 80;
    final portPart = uri.hasPort && uri.port != defaultPort
        ? ':${uri.port}'
        : '';
    return '${uri.scheme.toLowerCase()}://$host$portPart';
  }

  static String _encodeSegment(String segment) =>
      Uri.encodeComponent(segment).replaceAll('!', '%21');

  /// Builds a URL under [homeserver] by percent-encoding every dynamic segment
  /// (and preserving any base path prefix configured on [homeserver]).
  static Uri _buildUrl(
    Uri homeserver,
    List<String> pathSegments, {
    Map<String, String>? queryParameters,
    bool includeBasePath = true,
  }) {
    final valid = _validateHomeserver(homeserver);
    final origin = _originString(valid);
    final basePath = includeBasePath
        ? valid.path.replaceAll(RegExp(r'/+$'), '')
        : '';
    final encodedPath = pathSegments.map(_encodeSegment).join('/');
    final query = (queryParameters != null && queryParameters.isNotEmpty)
        ? '?${Uri(queryParameters: queryParameters).query}'
        : '';
    return Uri.parse('$origin$basePath/$encodedPath$query');
  }

  // --- Core HTTP transport -------------------------------------------------

  Future<Object?> _request(
    String method,
    List<String> pathSegments, {
    Map<String, String>? queryParameters,
    Object? jsonBody,
    Duration? timeout,
    bool sendAuth = true,
    bool includeBasePath = true,
  }) async {
    final pinned = _pinSession();
    final homeserver = _validateHomeserver(pinned.homeserver);
    final url = _buildUrl(
      homeserver,
      pathSegments,
      queryParameters: queryParameters,
      includeBasePath: includeBasePath,
    );

    if (sendAuth && !_sameOrigin(url, homeserver)) {
      throw const ServerAdminException(
        error: 'Refusing to send credentials to a different origin.',
      );
    }

    await pinned.client.ensureNotSoftLoggedOut();
    _ensurePinned(
      pinned.client,
      pinned.userId,
      pinned.deviceId,
      pinned.homeserver,
    );

    String? token;
    if (sendAuth) {
      token = pinned.client.accessToken;
      if (token == null || token.isEmpty) {
        throw const ServerAdminException(
          statusCode: 401,
          error: 'No access token available.',
        );
      }
    }

    final request = http.Request(method, url)
      ..followRedirects = false
      ..maxRedirects = 0
      ..headers['Accept'] = 'application/json';
    if (sendAuth && token != null) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    if (jsonBody != null) {
      request.headers['Content-Type'] = 'application/json; charset=utf-8';
      request.body = jsonEncode(jsonBody);
    }

    final effectiveTimeout = timeout ?? defaultTimeout;
    late final Uint8List bytes;
    late final int statusCode;

    try {
      final streamed = await _httpClient
          .send(request)
          .timeout(effectiveTimeout);
      statusCode = streamed.statusCode;
      if (streamed.contentLength != null &&
          streamed.contentLength! > maxResponseBytes) {
        await streamed.stream.drain<void>().catchError((_) {});
        throw const ServerAdminException(isOversize: true);
      }
      bytes = await _readBoundedBytes(streamed.stream, effectiveTimeout);
    } on TimeoutException {
      _ensurePinned(
        pinned.client,
        pinned.userId,
        pinned.deviceId,
        pinned.homeserver,
      );
      throw const ServerAdminException(isTimeout: true);
    } on ServerAdminException {
      _ensurePinned(
        pinned.client,
        pinned.userId,
        pinned.deviceId,
        pinned.homeserver,
      );
      rethrow;
    } catch (error) {
      _ensurePinned(
        pinned.client,
        pinned.userId,
        pinned.deviceId,
        pinned.homeserver,
      );
      throw ServerAdminException(error: error.toString());
    }

    _ensurePinned(
      pinned.client,
      pinned.userId,
      pinned.deviceId,
      pinned.homeserver,
    );

    if (statusCode >= 300 && statusCode < 400) {
      throw ServerAdminException(
        statusCode: statusCode,
        error: 'Unexpected redirect from homeserver (HTTP $statusCode).',
      );
    }

    final text = utf8.decode(bytes, allowMalformed: true);
    if (statusCode < 200 || statusCode >= 300) {
      throw _decodeError(statusCode, text);
    }

    final trimmed = text.trim();
    if (trimmed.isEmpty) return const <String, Object?>{};
    try {
      return jsonDecode(trimmed);
    } on FormatException {
      throw ServerAdminException(
        statusCode: statusCode,
        error: 'Server returned invalid JSON.',
      );
    }
  }

  Future<Uint8List> _readBoundedBytes(
    http.ByteStream stream,
    Duration timeout,
  ) async {
    final builder = BytesBuilder(copy: false);
    final completer = Completer<Uint8List>();
    late final StreamSubscription<List<int>> sub;
    final timer = Timer(timeout, () {
      if (!completer.isCompleted) {
        sub.cancel();
        completer.completeError(TimeoutException('Response body timed out'));
      }
    });
    sub = stream.listen(
      (chunk) {
        if (builder.length + chunk.length > maxResponseBytes) {
          timer.cancel();
          sub.cancel();
          if (!completer.isCompleted) {
            completer.completeError(
              const ServerAdminException(isOversize: true),
            );
          }
          return;
        }
        builder.add(chunk);
      },
      onDone: () {
        timer.cancel();
        if (!completer.isCompleted) {
          completer.complete(builder.takeBytes());
        }
      },
      onError: (Object error, StackTrace stack) {
        timer.cancel();
        if (!completer.isCompleted) {
          completer.completeError(error, stack);
        }
      },
      cancelOnError: true,
    );
    return completer.future;
  }

  static ServerAdminException _decodeError(int statusCode, String text) {
    final trimmed = text.trim();
    if (trimmed.isNotEmpty) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is Map) {
          final map = asJsonMap(decoded);
          final errcode = asString(map['errcode']);
          final error = asString(map['error']);
          if (errcode != null || error != null) {
            return ServerAdminException(
              statusCode: statusCode,
              errcode: errcode,
              error: error,
            );
          }
        }
      } catch (_) {
        // Fall through to plain-text snippet.
      }
    }
    final snippet = trimmed.length > 200
        ? '${trimmed.substring(0, 200)}…'
        : trimmed;
    return ServerAdminException(
      statusCode: statusCode,
      error: snippet.isEmpty ? null : snippet,
    );
  }

  _SessionKey? _currentSessionKey() {
    final client = _sdk.sdkClient;
    if (client == null ||
        !_sdk.isSessionCurrent(client) ||
        !client.isLogged() ||
        client.userID == null ||
        client.homeserver == null) {
      return null;
    }
    return _SessionKey(
      userId: client.userID!,
      deviceId: client.deviceID,
      homeserver: client.homeserver!,
    );
  }

  // --- Admin detection & discovery -----------------------------------------

  @override
  Future<bool> isServerAdmin({bool forceRefresh = false}) async {
    final key = _currentSessionKey();
    if (key == null) return false;
    if (!forceRefresh && _adminCacheKey == key && _adminCacheValue != null) {
      return _adminCacheValue!;
    }
    try {
      final result = await isUserAdmin(key.userId);
      if (_currentSessionKey() == key) {
        _adminCacheKey = key;
        _adminCacheValue = result;
      }
      return result;
    } on ServerAdminException catch (e) {
      if (e.isUnauthorized || e.isUnsupported) {
        if (_currentSessionKey() == key) {
          _adminCacheKey = key;
          _adminCacheValue = false;
        }
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> isUserAdmin(String userId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      'admin',
    ]);
    return asBool(asJsonMap(json)['admin']);
  }

  @override
  Future<ServerVersion> getServerVersion() async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'server_version',
    ]);
    return ServerVersion.fromJson(json);
  }

  @override
  Future<SystemManagedMatcher> getSystemManagedMatcher({
    bool forceRefresh = false,
  }) async {
    final key = _currentSessionKey();
    if (key == null) return SystemManagedMatcher.empty;
    if (!forceRefresh &&
        _managedCacheKey == key &&
        _managedCacheValue != null) {
      return _managedCacheValue!;
    }
    try {
      final json = await _request(
        'GET',
        ['.well-known', 'matrix', 'client'],
        sendAuth: false,
        includeBasePath: false,
      );
      final matcher = SystemManagedMatcher.fromWellKnown(json);
      if (_currentSessionKey() == key) {
        _managedCacheKey = key;
        _managedCacheValue = matcher;
      }
      return matcher;
    } catch (_) {
      return SystemManagedMatcher.empty;
    }
  }

  // --- Users ---------------------------------------------------------------

  @override
  Future<UserListPage> listUsers([
    UserListQuery query = const UserListQuery(),
  ]) async {
    try {
      final json = await _request('GET', [
        '_synapse',
        'admin',
        'v3',
        'users',
      ], queryParameters: query.toQueryParameters());
      return UserListPage.fromJson(json);
    } on ServerAdminException catch (e) {
      if (!e.isUnsupported) rethrow;
      final json = await _request('GET', [
        '_synapse',
        'admin',
        'v2',
        'users',
      ], queryParameters: query.toQueryParameters(isV2Fallback: true));
      return UserListPage.fromJson(json);
    }
  }

  @override
  Future<AdminUser> getUser(String userId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v2',
      'users',
      userId,
    ]);
    return AdminUser.fromJson(json);
  }

  @override
  Future<AdminUser> upsertUser(String userId, UserUpsertPayload payload) async {
    final json = await _request('PUT', [
      '_synapse',
      'admin',
      'v2',
      'users',
      userId,
    ], jsonBody: payload.toJson());
    return AdminUser.fromJson(json);
  }

  @override
  Future<UserWhois> getUserWhois(String userId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'whois',
      userId,
    ]);
    return UserWhois.fromJson(json);
  }

  @override
  Future<void> deactivateUser(String userId, {bool erase = false}) async {
    await _request(
      'POST',
      ['_synapse', 'admin', 'v1', 'deactivate', userId],
      jsonBody: {'erase': erase},
      timeout: longTimeout,
    );
  }

  @override
  Future<void> setUserSuspended(String userId, {required bool suspend}) async {
    await _request(
      'PUT',
      ['_synapse', 'admin', 'v1', 'suspend', userId],
      jsonBody: {'suspend': suspend},
    );
  }

  @override
  Future<void> resetPassword(
    String userId,
    String newPassword, {
    bool logoutDevices = true,
  }) async {
    await _request(
      'POST',
      ['_synapse', 'admin', 'v1', 'reset_password', userId],
      jsonBody: {'new_password': newPassword, 'logout_devices': logoutDevices},
    );
  }

  @override
  Future<List<String>> getUserJoinedRooms(String userId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      'joined_rooms',
    ]);
    return List<String>.unmodifiable([
      for (final item in asJsonList(asJsonMap(json)['joined_rooms']))
        if (item is String) item,
    ]);
  }

  @override
  Future<List<UserRoomMembership>> getUserMemberships(String userId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      'memberships',
    ]);
    final map = asJsonMap(asJsonMap(json)['memberships']);
    return List<UserRoomMembership>.unmodifiable([
      for (final entry in map.entries)
        UserRoomMembership(
          roomId: entry.key,
          membership: entry.value?.toString() ?? '',
        ),
    ]);
  }

  @override
  Future<UserMediaPage> listUserMedia(
    String userId, {
    int? from,
    int? limit,
    String? orderBy,
    String? dir,
  }) async {
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'users', userId, 'media'],
      queryParameters: {
        if (from != null) 'from': from.toString(),
        if (limit != null) 'limit': limit.toString(),
        if (orderBy != null && orderBy.isNotEmpty) 'order_by': orderBy,
        if (dir != null && dir.isNotEmpty) 'dir': dir,
      },
    );
    return UserMediaPage.fromJson(json);
  }

  @override
  Future<DeleteMediaResult> deleteUserMedia(String userId) async {
    final json = await _request('DELETE', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      'media',
    ], timeout: longTimeout);
    return DeleteMediaResult.fromJson(json);
  }

  @override
  Future<UserAccountData> getUserAccountData(String userId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      'accountdata',
    ]);
    return UserAccountData.fromJson(json);
  }

  @override
  Future<List<AdminPusher>> getUserPushers(String userId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      'pushers',
    ]);
    return List<AdminPusher>.unmodifiable([
      for (final item in asJsonList(asJsonMap(json)['pushers']))
        AdminPusher.fromJson(item),
    ]);
  }

  @override
  Future<UserRateLimit> getUserRateLimit(String userId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      'override_ratelimit',
    ]);
    return UserRateLimit.fromJson(json);
  }

  @override
  Future<UserRateLimit> setUserRateLimit(
    String userId,
    UserRateLimit limit,
  ) async {
    final json = await _request('POST', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      'override_ratelimit',
    ], jsonBody: limit.toJson());
    return UserRateLimit.fromJson(json);
  }

  @override
  Future<void> deleteUserRateLimit(String userId) async {
    await _request('DELETE', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      'override_ratelimit',
    ]);
  }

  @override
  Future<LoginAsUserResult> loginAsUser(
    String userId, {
    int? validUntilMs,
  }) async {
    final json = await _request(
      'POST',
      ['_synapse', 'admin', 'v1', 'users', userId, 'login'],
      jsonBody: {'valid_until_ms': ?validUntilMs},
    );
    return LoginAsUserResult.fromJson(json);
  }

  @override
  Future<void> shadowBanUser(String userId) async {
    await _request('POST', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      'shadow_ban',
    ], jsonBody: const <String, Object?>{});
  }

  @override
  Future<void> unshadowBanUser(String userId) async {
    await _request('DELETE', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      'shadow_ban',
    ]);
  }

  @override
  Future<int?> allowCrossSigningReplacement(String userId) async {
    final json = await _request('POST', [
      '_synapse',
      'admin',
      'v1',
      'users',
      userId,
      '_allow_cross_signing_replacement_without_uia',
    ], jsonBody: const <String, Object?>{});
    return normalizeEpochMs(asJsonMap(json)['updatable_without_uia_before_ms']);
  }

  @override
  Future<int> getSentInviteCount(String userId, {int fromTs = 0}) async {
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'users', userId, 'sent_invite_count'],
      queryParameters: {'from_ts': fromTs.toString()},
    );
    return asInt(asJsonMap(json)['invite_count']) ?? 0;
  }

  @override
  Future<int> getCumulativeJoinedRoomCount(
    String userId, {
    int fromTs = 0,
  }) async {
    final json = await _request(
      'GET',
      [
        '_synapse',
        'admin',
        'v1',
        'users',
        userId,
        'cumulative_joined_room_count',
      ],
      queryParameters: {'from_ts': fromTs.toString()},
    );
    return asInt(asJsonMap(json)['cumulative_joined_room_count']) ?? 0;
  }

  @override
  Future<UsernameAvailability> checkUsernameAvailable(String username) async {
    try {
      final json = await _request(
        'GET',
        ['_synapse', 'admin', 'v1', 'username_available'],
        queryParameters: {'username': username},
      );
      return UsernameAvailability.fromJson(json);
    } on ServerAdminException catch (e) {
      if (e.errcode == 'M_USER_IN_USE' || e.errcode == 'M_INVALID_USERNAME') {
        return UsernameAvailability(
          available: false,
          errcode: e.errcode,
          error: e.error,
        );
      }
      rethrow;
    }
  }

  @override
  Future<String> findUserByAuthProvider(
    String provider,
    String externalId,
  ) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'auth_providers',
      provider,
      'users',
      externalId,
    ]);
    return asStringOr(asJsonMap(json)['user_id']);
  }

  @override
  Future<String> findUserByThreepid(String medium, String address) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'threepid',
      medium,
      'users',
      address,
    ]);
    return asStringOr(asJsonMap(json)['user_id']);
  }

  @override
  Future<String> redactUserEvents(
    String userId, {
    List<String> rooms = const [],
    int? limit,
    String? reason,
  }) async {
    final json = await _request(
      'POST',
      ['_synapse', 'admin', 'v1', 'user', userId, 'redact'],
      jsonBody: {
        'rooms': rooms,
        'limit': ?limit,
        if (reason != null && reason.isNotEmpty) 'reason': reason,
      },
      timeout: longTimeout,
    );
    return asStringOr(asJsonMap(json)['redact_id']);
  }

  @override
  Future<RedactStatus> getRedactStatus(String redactId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'user',
      'redact_status',
      redactId,
    ], timeout: longTimeout);
    return RedactStatus.fromJson(redactId, json);
  }

  @override
  Future<Map<String, bool>> getExperimentalFeatures(String userId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'experimental_features',
      userId,
    ]);
    final features = asJsonMap(asJsonMap(json)['features']);
    return Map<String, bool>.unmodifiable({
      for (final entry in features.entries) entry.key: asBool(entry.value),
    });
  }

  @override
  Future<void> setExperimentalFeatures(
    String userId,
    Map<String, bool> features,
  ) async {
    await _request(
      'PUT',
      ['_synapse', 'admin', 'v1', 'experimental_features', userId],
      jsonBody: {'features': features},
    );
  }

  @override
  Future<int?> renewAccountValidity(
    String userId, {
    int? expirationTs,
    bool enableRenewalEmails = true,
  }) async {
    final json = await _request(
      'POST',
      ['_synapse', 'admin', 'v1', 'account_validity', 'validity'],
      jsonBody: {
        'user_id': userId,
        'enable_renewal_emails': enableRenewalEmails,
        'expiration_ts': ?expirationTs,
      },
    );
    return normalizeEpochMs(asJsonMap(json)['expiration_ts']);
  }

  // --- User devices --------------------------------------------------------

  @override
  Future<List<AdminDevice>> listUserDevices(String userId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v2',
      'users',
      userId,
      'devices',
    ]);
    return List<AdminDevice>.unmodifiable([
      for (final item in asJsonList(asJsonMap(json)['devices']))
        AdminDevice.fromJson(item),
    ]);
  }

  @override
  Future<void> createUserDevice(String userId, String deviceId) async {
    await _request(
      'POST',
      ['_synapse', 'admin', 'v2', 'users', userId, 'devices'],
      jsonBody: {'device_id': deviceId},
    );
  }

  @override
  Future<void> updateUserDevice(
    String userId,
    String deviceId,
    String displayName,
  ) async {
    await _request(
      'PUT',
      ['_synapse', 'admin', 'v2', 'users', userId, 'devices', deviceId],
      jsonBody: {'display_name': displayName},
    );
  }

  @override
  Future<void> deleteUserDevice(String userId, String deviceId) async {
    await _request('DELETE', [
      '_synapse',
      'admin',
      'v2',
      'users',
      userId,
      'devices',
      deviceId,
    ]);
  }

  @override
  Future<void> deleteUserDevices(String userId, List<String> deviceIds) async {
    await _request(
      'POST',
      ['_synapse', 'admin', 'v2', 'users', userId, 'delete_devices'],
      jsonBody: {'devices': deviceIds},
    );
  }

  // --- Rooms ---------------------------------------------------------------

  @override
  Future<RoomListPage> listRooms([
    RoomListQuery query = const RoomListQuery(),
  ]) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'rooms',
    ], queryParameters: query.toQueryParameters());
    return RoomListPage.fromJson(json);
  }

  @override
  Future<AdminRoom> getRoom(String roomId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'rooms',
      roomId,
    ]);
    return AdminRoom.fromJson(json);
  }

  @override
  Future<List<String>> getRoomMembers(String roomId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'rooms',
      roomId,
      'members',
    ]);
    return List<String>.unmodifiable([
      for (final item in asJsonList(asJsonMap(json)['members']))
        if (item is String) item,
    ]);
  }

  @override
  Future<List<RoomEventRecord>> getRoomState(String roomId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'rooms',
      roomId,
      'state',
    ]);
    return List<RoomEventRecord>.unmodifiable([
      for (final item in asJsonList(asJsonMap(json)['state']))
        RoomEventRecord.fromJson(item),
    ]);
  }

  @override
  Future<RoomMessagesPage> getRoomMessages(
    String roomId, {
    required String from,
    String? to,
    int? limit,
    String dir = 'b',
    String? filter,
  }) async {
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'rooms', roomId, 'messages'],
      queryParameters: {
        'from': from,
        if (to != null && to.isNotEmpty) 'to': to,
        if (limit != null) 'limit': limit.toString(),
        if (dir.isNotEmpty) 'dir': dir,
        if (filter != null && filter.isNotEmpty) 'filter': filter,
      },
    );
    return RoomMessagesPage.fromJson(json);
  }

  @override
  Future<TimestampToEventResult> getEventByTimestamp(
    String roomId, {
    required int ts,
    String dir = 'f',
  }) async {
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'rooms', roomId, 'timestamp_to_event'],
      queryParameters: {'ts': ts.toString(), 'dir': dir},
    );
    return TimestampToEventResult.fromJson(json);
  }

  @override
  Future<EventContextResult> getEventContext(
    String roomId,
    String eventId, {
    int limit = 5,
  }) async {
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'rooms', roomId, 'context', eventId],
      queryParameters: {'limit': limit.toString()},
    );
    return EventContextResult.fromJson(json);
  }

  @override
  Future<RoomHierarchyPage> getRoomHierarchy(
    String roomId, {
    String? from,
    int? limit,
    int? maxDepth,
  }) async {
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'rooms', roomId, 'hierarchy'],
      queryParameters: {
        if (from != null && from.isNotEmpty) 'from': from,
        if (limit != null) 'limit': limit.toString(),
        if (maxDepth != null) 'max_depth': maxDepth.toString(),
      },
    );
    return RoomHierarchyPage.fromJson(json);
  }

  @override
  Future<bool> getRoomBlockStatus(String roomId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'rooms',
      roomId,
      'block',
    ]);
    return asBool(asJsonMap(json)['block']);
  }

  @override
  Future<void> setRoomBlocked(String roomId, {required bool block}) async {
    await _request(
      'PUT',
      ['_synapse', 'admin', 'v1', 'rooms', roomId, 'block'],
      jsonBody: {'block': block},
    );
  }

  @override
  Future<String> deleteRoom(
    String roomId, [
    RoomDeleteOptions options = const RoomDeleteOptions(),
  ]) async {
    final json = await _request(
      'DELETE',
      ['_synapse', 'admin', 'v2', 'rooms', roomId],
      jsonBody: options.toJson(),
      timeout: longTimeout,
    );
    return asStringOr(asJsonMap(json)['delete_id']);
  }

  @override
  Future<RoomDeleteStatus> getRoomDeleteStatus(String deleteId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v2',
      'rooms',
      'delete_status',
      deleteId,
    ], timeout: longTimeout);
    return RoomDeleteStatus.fromJson(deleteId, json);
  }

  @override
  Future<void> makeRoomAdmin(String roomIdOrAlias, String userId) async {
    await _request(
      'POST',
      ['_synapse', 'admin', 'v1', 'rooms', roomIdOrAlias, 'make_room_admin'],
      jsonBody: {'user_id': userId},
    );
  }

  @override
  Future<ForwardExtremitiesResult> getForwardExtremities(
    String roomIdOrAlias,
  ) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'rooms',
      roomIdOrAlias,
      'forward_extremities',
    ]);
    return ForwardExtremitiesResult.fromJson(json);
  }

  @override
  Future<int> deleteForwardExtremities(String roomIdOrAlias) async {
    final json = await _request('DELETE', [
      '_synapse',
      'admin',
      'v1',
      'rooms',
      roomIdOrAlias,
      'forward_extremities',
    ]);
    return asInt(asJsonMap(json)['deleted']) ?? 0;
  }

  @override
  Future<void> joinUserToRoom(String roomIdOrAlias, String userId) async {
    await _request(
      'POST',
      ['_synapse', 'admin', 'v1', 'join', roomIdOrAlias],
      jsonBody: {'user_id': userId},
    );
  }

  @override
  Future<String> purgeHistory(
    String roomId, {
    String? eventId,
    int? purgeUpToTs,
    bool deleteLocalEvents = false,
  }) async {
    final segments = [
      '_synapse',
      'admin',
      'v1',
      'purge_history',
      roomId,
      if (eventId != null && eventId.isNotEmpty && purgeUpToTs == null) eventId,
    ];
    final body = <String, Object?>{
      'delete_local_events': deleteLocalEvents,
      'purge_up_to_ts': ?purgeUpToTs,
    };
    final json = await _request(
      'POST',
      segments,
      jsonBody: body,
      timeout: longTimeout,
    );
    return asStringOr(asJsonMap(json)['purge_id']);
  }

  @override
  Future<PurgeHistoryStatus> getPurgeHistoryStatus(String purgeId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'purge_history_status',
      purgeId,
    ], timeout: longTimeout);
    return PurgeHistoryStatus.fromJson(purgeId, json);
  }

  @override
  Future<RoomEventRecord> fetchEvent(String eventId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'fetch_event',
      eventId,
    ]);
    final map = asJsonMap(json);
    return RoomEventRecord.fromJson(map['event'] ?? map);
  }

  // --- Room directory ------------------------------------------------------

  @override
  Future<PublicRoomsPage> listPublicRooms({
    String? since,
    int? limit,
    String? server,
  }) async {
    final json = await _request(
      'GET',
      ['_matrix', 'client', 'v3', 'publicRooms'],
      queryParameters: {
        if (since != null && since.isNotEmpty) 'since': since,
        if (limit != null) 'limit': limit.toString(),
        if (server != null && server.isNotEmpty) 'server': server,
      },
    );
    return PublicRoomsPage.fromJson(json);
  }

  @override
  Future<void> setRoomDirectoryVisibility(
    String roomId, {
    required bool public,
  }) async {
    await _request(
      'PUT',
      ['_matrix', 'client', 'v3', 'directory', 'list', 'room', roomId],
      jsonBody: {'visibility': public ? 'public' : 'private'},
    );
  }

  // --- Reports -------------------------------------------------------------

  @override
  Future<EventReportsPage> listEventReports({
    int? from,
    int? limit,
    String dir = 'b',
    String? userId,
    String? roomId,
  }) async {
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'event_reports'],
      queryParameters: {
        if (from != null) 'from': from.toString(),
        if (limit != null) 'limit': limit.toString(),
        if (dir.isNotEmpty) 'dir': dir,
        if (userId != null && userId.isNotEmpty) 'user_id': userId,
        if (roomId != null && roomId.isNotEmpty) 'room_id': roomId,
      },
    );
    return EventReportsPage.fromJson(json);
  }

  @override
  Future<EventReport> getEventReport(int reportId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'event_reports',
      reportId.toString(),
    ]);
    return EventReport.fromJson(json);
  }

  @override
  Future<void> deleteEventReport(int reportId) async {
    await _request('DELETE', [
      '_synapse',
      'admin',
      'v1',
      'event_reports',
      reportId.toString(),
    ]);
  }

  @override
  Future<UserReportsPage> listUserReports({
    int? from,
    int? limit,
    String dir = 'b',
    String? userId,
    String? targetUserId,
  }) async {
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'user_reports'],
      queryParameters: {
        if (from != null) 'from': from.toString(),
        if (limit != null) 'limit': limit.toString(),
        if (dir.isNotEmpty) 'dir': dir,
        if (userId != null && userId.isNotEmpty) 'user_id': userId,
        if (targetUserId != null && targetUserId.isNotEmpty)
          'target_user_id': targetUserId,
      },
    );
    return UserReportsPage.fromJson(json);
  }

  @override
  Future<UserReport> getUserReport(int reportId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'user_reports',
      reportId.toString(),
    ]);
    return UserReport.fromJson(json);
  }

  @override
  Future<void> deleteUserReport(int reportId) async {
    await _request('DELETE', [
      '_synapse',
      'admin',
      'v1',
      'user_reports',
      reportId.toString(),
    ]);
  }

  // --- Registration tokens -------------------------------------------------

  @override
  Future<List<RegistrationToken>> listRegistrationTokens({bool? valid}) async {
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'registration_tokens'],
      queryParameters: {if (valid != null) 'valid': valid.toString()},
    );
    return List<RegistrationToken>.unmodifiable([
      for (final item in asJsonList(asJsonMap(json)['registration_tokens']))
        RegistrationToken.fromJson(item),
    ]);
  }

  @override
  Future<RegistrationToken> getRegistrationToken(String token) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'registration_tokens',
      token,
    ]);
    return RegistrationToken.fromJson(json);
  }

  @override
  Future<RegistrationToken> createRegistrationToken({
    String? token,
    int? length,
    int? usesAllowed,
    int? expiryTimeMs,
  }) async {
    final json = await _request(
      'POST',
      ['_synapse', 'admin', 'v1', 'registration_tokens', 'new'],
      jsonBody: {
        if (token != null && token.isNotEmpty) 'token': token,
        if ((token == null || token.isEmpty) && length != null)
          'length': length,
        'uses_allowed': ?usesAllowed,
        'expiry_time': ?expiryTimeMs,
      },
    );
    return RegistrationToken.fromJson(json);
  }

  @override
  Future<RegistrationToken> updateRegistrationToken(
    String token, {
    int? usesAllowed,
    bool clearUsesAllowed = false,
    int? expiryTimeMs,
    bool clearExpiryTime = false,
  }) async {
    final body = <String, Object?>{};
    if (clearUsesAllowed) {
      body['uses_allowed'] = null;
    } else if (usesAllowed != null) {
      body['uses_allowed'] = usesAllowed;
    }
    if (clearExpiryTime) {
      body['expiry_time'] = null;
    } else if (expiryTimeMs != null) {
      body['expiry_time'] = expiryTimeMs;
    }
    final json = await _request('PUT', [
      '_synapse',
      'admin',
      'v1',
      'registration_tokens',
      token,
    ], jsonBody: body);
    return RegistrationToken.fromJson(json);
  }

  @override
  Future<void> deleteRegistrationToken(String token) async {
    await _request('DELETE', [
      '_synapse',
      'admin',
      'v1',
      'registration_tokens',
      token,
    ]);
  }

  // --- Media tools ---------------------------------------------------------

  @override
  Future<RoomMediaList> getRoomMedia(String roomId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'room',
      roomId,
      'media',
    ]);
    return RoomMediaList.fromJson(json);
  }

  @override
  Future<MediaInfo> getMediaInfo(String serverName, String mediaId) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'media',
      serverName,
      mediaId,
    ]);
    return MediaInfo.fromJson(json);
  }

  @override
  Future<DeleteMediaResult> deleteMediaById(
    String serverName,
    String mediaId,
  ) async {
    final json = await _request('DELETE', [
      '_synapse',
      'admin',
      'v1',
      'media',
      serverName,
      mediaId,
    ]);
    return DeleteMediaResult.fromJson(json);
  }

  @override
  Future<DeleteMediaResult> deleteLocalMedia({
    required int beforeTs,
    int sizeGt = 0,
    bool keepProfiles = true,
  }) async {
    final json = await _request(
      'POST',
      ['_synapse', 'admin', 'v1', 'media', 'delete'],
      queryParameters: {
        'before_ts': beforeTs.toString(),
        'size_gt': sizeGt.toString(),
        'keep_profiles': keepProfiles.toString(),
      },
      timeout: longTimeout,
    );
    return DeleteMediaResult.fromJson(json);
  }

  @override
  Future<int> purgeRemoteMediaCache({required int beforeTs}) async {
    final json = await _request(
      'POST',
      ['_synapse', 'admin', 'v1', 'purge_media_cache'],
      queryParameters: {'before_ts': beforeTs.toString()},
      timeout: longTimeout,
    );
    return asInt(asJsonMap(json)['deleted']) ?? 0;
  }

  @override
  Future<void> quarantineMedia(String serverName, String mediaId) async {
    await _request('POST', [
      '_synapse',
      'admin',
      'v1',
      'media',
      'quarantine',
      serverName,
      mediaId,
    ], jsonBody: const <String, Object?>{});
  }

  @override
  Future<void> unquarantineMedia(String serverName, String mediaId) async {
    await _request('POST', [
      '_synapse',
      'admin',
      'v1',
      'media',
      'unquarantine',
      serverName,
      mediaId,
    ], jsonBody: const <String, Object?>{});
  }

  @override
  Future<int> quarantineRoomMedia(String roomId) async {
    final json = await _request('POST', [
      '_synapse',
      'admin',
      'v1',
      'room',
      roomId,
      'media',
      'quarantine',
    ], jsonBody: const <String, Object?>{});
    return asInt(asJsonMap(json)['num_quarantined']) ?? 0;
  }

  @override
  Future<int> quarantineUserMedia(String userId) async {
    final json = await _request('POST', [
      '_synapse',
      'admin',
      'v1',
      'user',
      userId,
      'media',
      'quarantine',
    ], jsonBody: const <String, Object?>{});
    return asInt(asJsonMap(json)['num_quarantined']) ?? 0;
  }

  @override
  Future<void> protectMedia(String mediaId) async {
    await _request('POST', [
      '_synapse',
      'admin',
      'v1',
      'media',
      'protect',
      mediaId,
    ], jsonBody: const <String, Object?>{});
  }

  @override
  Future<void> unprotectMedia(String mediaId) async {
    await _request('POST', [
      '_synapse',
      'admin',
      'v1',
      'media',
      'unprotect',
      mediaId,
    ], jsonBody: const <String, Object?>{});
  }

  // --- Statistics ----------------------------------------------------------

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
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'statistics', 'users', 'media'],
      queryParameters: {
        if (from != null) 'from': from.toString(),
        if (limit != null) 'limit': limit.toString(),
        if (orderBy != null && orderBy.isNotEmpty) 'order_by': orderBy,
        if (dir != null && dir.isNotEmpty) 'dir': dir,
        if (searchTerm != null && searchTerm.isNotEmpty)
          'search_term': searchTerm,
        if (fromTs != null) 'from_ts': fromTs.toString(),
        if (untilTs != null) 'until_ts': untilTs.toString(),
      },
    );
    return UserMediaStatsPage.fromJson(json);
  }

  @override
  Future<List<DatabaseRoomStatistic>> listDatabaseRoomStatistics() async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'statistics',
      'database',
      'rooms',
    ]);
    return List<DatabaseRoomStatistic>.unmodifiable([
      for (final item in asJsonList(asJsonMap(json)['rooms']))
        DatabaseRoomStatistic.fromJson(item),
    ]);
  }

  // --- Federation ----------------------------------------------------------

  @override
  Future<FederationDestinationsPage> listFederationDestinations({
    int? from,
    int? limit,
    String? destination,
    String? orderBy,
    String? dir,
  }) async {
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'federation', 'destinations'],
      queryParameters: {
        if (from != null) 'from': from.toString(),
        if (limit != null) 'limit': limit.toString(),
        if (destination != null && destination.isNotEmpty)
          'destination': destination,
        if (orderBy != null && orderBy.isNotEmpty) 'order_by': orderBy,
        if (dir != null && dir.isNotEmpty) 'dir': dir,
      },
    );
    return FederationDestinationsPage.fromJson(json);
  }

  @override
  Future<FederationDestination> getFederationDestination(
    String destination,
  ) async {
    final json = await _request('GET', [
      '_synapse',
      'admin',
      'v1',
      'federation',
      'destinations',
      destination,
    ]);
    return FederationDestination.fromJson(json);
  }

  @override
  Future<DestinationRoomsPage> listDestinationRooms(
    String destination, {
    int? from,
    int? limit,
    String? dir,
  }) async {
    final json = await _request(
      'GET',
      [
        '_synapse',
        'admin',
        'v1',
        'federation',
        'destinations',
        destination,
        'rooms',
      ],
      queryParameters: {
        if (from != null) 'from': from.toString(),
        if (limit != null) 'limit': limit.toString(),
        if (dir != null && dir.isNotEmpty) 'dir': dir,
      },
    );
    return DestinationRoomsPage.fromJson(json);
  }

  @override
  Future<void> resetDestinationConnection(String destination) async {
    await _request('POST', [
      '_synapse',
      'admin',
      'v1',
      'federation',
      'destinations',
      destination,
      'reset_connection',
    ], jsonBody: const <String, Object?>{});
  }

  // --- Scheduled tasks -----------------------------------------------------

  @override
  Future<List<ScheduledTask>> listScheduledTasks({
    String? actionName,
    String? resourceId,
    String? status,
    int? maxTimestamp,
  }) async {
    final json = await _request(
      'GET',
      ['_synapse', 'admin', 'v1', 'scheduled_tasks'],
      queryParameters: {
        if (actionName != null && actionName.isNotEmpty)
          'action_name': actionName,
        if (resourceId != null && resourceId.isNotEmpty)
          'resource_id': resourceId,
        if (status != null && status.isNotEmpty) 'status': status,
        if (maxTimestamp != null) 'max_timestamp': maxTimestamp.toString(),
      },
    );
    return List<ScheduledTask>.unmodifiable([
      for (final item in asJsonList(asJsonMap(json)['scheduled_tasks']))
        ScheduledTask.fromJson(item),
    ]);
  }

  // --- Server notices ------------------------------------------------------

  static String _noticeTxnId(String userId, String body) =>
      sha256.convert(utf8.encode('$userId\u0000$body')).toString();

  @override
  Future<String> sendServerNotice(
    String userId,
    String body, {
    String? txnId,
  }) async {
    final payload = {
      'user_id': userId,
      'content': {'msgtype': 'm.text', 'body': body},
    };
    final effectiveTxnId = (txnId != null && txnId.isNotEmpty)
        ? txnId
        : _noticeTxnId(userId, body);
    try {
      final json = await _request('PUT', [
        '_synapse',
        'admin',
        'v1',
        'send_server_notice',
        effectiveTxnId,
      ], jsonBody: payload);
      return asStringOr(asJsonMap(json)['event_id']);
    } on ServerAdminException catch (e) {
      if (!e.isUnsupported && e.statusCode != 405) rethrow;
      final json = await _request('POST', [
        '_synapse',
        'admin',
        'v1',
        'send_server_notice',
      ], jsonBody: payload);
      return asStringOr(asJsonMap(json)['event_id']);
    }
  }

  // --- Admin client config -------------------------------------------------

  @override
  Future<AdminClientConfig> getAdminClientConfig() async {
    final pinned = _pinSession();
    try {
      final json = await _request('GET', [
        '_matrix',
        'client',
        'v3',
        'user',
        pinned.userId,
        'account_data',
        AdminClientConfig.eventType,
      ]);
      return AdminClientConfig.fromJson(json);
    } on ServerAdminException catch (e) {
      if (e.statusCode == 404 || e.errcode == 'M_NOT_FOUND') {
        return const AdminClientConfig();
      }
      rethrow;
    }
  }

  @override
  Future<void> setAdminClientConfig(AdminClientConfig config) async {
    final pinned = _pinSession();
    await _request('PUT', [
      '_matrix',
      'client',
      'v3',
      'user',
      pinned.userId,
      'account_data',
      AdminClientConfig.eventType,
    ], jsonBody: config.toJson());
  }
}

class _SessionKey {
  const _SessionKey({
    required this.userId,
    required this.deviceId,
    required this.homeserver,
  });

  final String userId;
  final String? deviceId;
  final Uri homeserver;

  @override
  bool operator ==(Object other) =>
      other is _SessionKey &&
      other.userId == userId &&
      other.deviceId == deviceId &&
      other.homeserver == homeserver;

  @override
  int get hashCode => Object.hash(userId, deviceId, homeserver);
}
