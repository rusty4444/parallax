import 'package:flutter/foundation.dart';

/// Parsed and validated Matrix Jitsi conference widget (`jitsi` / `m.jitsi`).
@immutable
class JitsiWidget {
  const JitsiWidget({
    required this.id,
    required this.name,
    required this.domain,
    required this.conferenceId,
    this.isAudioOnly = false,
    this.auth,
    this.stateType = 'im.vector.modular.widgets',
  });

  final String id;
  final String name;
  final String domain;
  final String conferenceId;
  final bool isAudioOnly;
  final String? auth;
  final String stateType;

  /// Whether this widget requires OpenID JWT sign-in (unsupported in-app).
  bool get requiresJwtAuth => auth?.toLowerCase() == 'openidtoken-jwt';

  /// Base conference URL (`https://<domain>/<conferenceId>`).
  Uri get conferenceBaseUrl =>
      Uri(scheme: 'https', host: domain, pathSegments: [conferenceId]);

  @override
  bool operator ==(Object other) =>
      other is JitsiWidget &&
      other.id == id &&
      other.name == name &&
      other.domain == domain &&
      other.conferenceId == conferenceId &&
      other.isAudioOnly == isAudioOnly &&
      other.auth == auth &&
      other.stateType == stateType;

  @override
  int get hashCode =>
      Object.hash(id, name, domain, conferenceId, isAudioOnly, auth, stateType);

  /// Reconstructs a validated [JitsiWidget] from a parsed Matrix widget map.
  static JitsiWidget? fromFields({
    required String id,
    required String type,
    required Map<String, Object?> data,
    String? name,
    String stateType = 'im.vector.modular.widgets',
  }) {
    if (!isJitsiWidgetType(type)) return null;
    final domain = parseJitsiDomain(data['domain']);
    final conferenceId = parseJitsiConferenceId(data['conferenceId']);
    if (domain == null || conferenceId == null) return null;
    final rawAuth = data['auth'];
    final auth = rawAuth is String && rawAuth.trim().isNotEmpty
        ? rawAuth.trim()
        : null;
    final cleanName = name != null && name.trim().isNotEmpty
        ? name.trim()
        : domain;
    return JitsiWidget(
      id: id,
      name: cleanName,
      domain: domain,
      conferenceId: conferenceId,
      isAudioOnly: data['isAudioOnly'] == true,
      auth: auth,
      stateType: stateType,
    );
  }
}

/// Whether a Matrix widget `type` identifies a Jitsi conference widget.
bool isJitsiWidgetType(Object? type) =>
    type is String && (type == 'jitsi' || type == 'm.jitsi');

final _hostnameLabelPattern = RegExp(r'^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$');
final _digitsOnlyPattern = RegExp(r'^[0-9]+$');
final _tldPattern = RegExp(r'^(?:[a-z]{2,63}|xn--[a-z0-9-]{1,59})$');
final _conferenceIdPattern = RegExp(r'^[A-Za-z0-9._~-]+$');

/// Validates a Jitsi server `domain` as a plain HTTPS host name.
///
/// Rejects schemes, userinfo, paths, queries, fragments, ports, IPv6 literals,
/// local/reserved hostnames, malformed numeric hosts, and private/reserved IPv4
/// ranges. Returns the normalised lowercase host name or `null`.
String? parseJitsiDomain(Object? raw) {
  if (raw is! String) return null;
  final host = raw.trim().toLowerCase();
  if (host.isEmpty || host.length > 253) return null;
  if (host.startsWith('.') || host.endsWith('.')) return null;

  final labels = host.split('.');
  if (labels.length < 2) return null;
  for (final label in labels) {
    if (!_hostnameLabelPattern.hasMatch(label)) return null;
  }

  if (host == 'localhost' ||
      host.endsWith('.localhost') ||
      host.endsWith('.localdomain') ||
      host.endsWith('.local') ||
      host.endsWith('.internal') ||
      host == 'home.arpa' ||
      host.endsWith('.home.arpa')) {
    return null;
  }

  if (labels.every(_digitsOnlyPattern.hasMatch)) {
    if (!_isPublicIpv4(labels)) return null;
  } else if (!_tldPattern.hasMatch(labels.last)) {
    // Reject numeric and hex-IPv4 TLD tricks such as 0x7f.0.0.1,
    // 0x7f.0x0.0x0.0x1, or foo.123.
    return null;
  }

  final uri = Uri.tryParse('https://$host');
  if (uri == null ||
      uri.scheme != 'https' ||
      uri.host != host ||
      uri.userInfo.isNotEmpty ||
      uri.hasPort) {
    return null;
  }
  return host;
}

bool _isPublicIpv4(List<String> labels) {
  if (labels.length != 4) return false;
  final octets = <int>[];
  for (final label in labels) {
    if (label.length > 1 && label.startsWith('0')) return false;
    final value = int.tryParse(label);
    if (value == null || value < 0 || value > 255) return false;
    octets.add(value);
  }
  final a = octets[0];
  final b = octets[1];
  final c = octets[2];
  if (a == 0) return false; // 0.0.0.0/8
  if (a == 10) return false; // 10.0.0.0/8
  if (a == 100 && b >= 64 && b <= 127) return false; // 100.64.0.0/10 CGNAT
  if (a == 127) return false; // 127.0.0.0/8 loopback
  if (a == 169 && b == 254) return false; // 169.254.0.0/16 link-local
  if (a == 172 && b >= 16 && b <= 31) return false; // 172.16.0.0/12 private
  if (a == 192 && b == 0 && c == 0) return false; // 192.0.0.0/24
  if (a == 192 && b == 0 && c == 2) return false; // 192.0.2.0/24 TEST-NET-1
  if (a == 192 && b == 168) return false; // 192.168.0.0/16 private
  if (a == 198 && (b == 18 || b == 19)) return false; // 198.18.0.0/15
  if (a == 198 && b == 51 && c == 100) return false; // 198.51.100.0/24
  if (a == 203 && b == 0 && c == 113) return false; // 203.0.113.0/24
  if (a >= 224) return false; // 224.0.0.0/4 multicast + 240.0.0.0/4 reserved
  return true;
}

/// Validates a Jitsi `conferenceId` as a single URL-safe path segment.
String? parseJitsiConferenceId(Object? raw) {
  if (raw is! String) return null;
  final id = raw.trim();
  if (id.isEmpty || id.length > 256) return null;
  if (id == '.' || id.contains('..')) return null;
  if (!_conferenceIdPattern.hasMatch(id)) return null;
  return id;
}

/// Parses a room widget state event `content` into a validated [JitsiWidget].
///
/// Returns `null` when content is empty (ended/removed), not a Jitsi widget,
/// or fails domain/conference/URL safety validation.
JitsiWidget? parseJitsiWidget(
  String id,
  Object? content, {
  String stateType = 'im.vector.modular.widgets',
}) {
  if (content is! Map || content.isEmpty) return null;
  final type = content['type'];
  if (!isJitsiWidgetType(type)) return null;

  final rawUrl = content['url'];
  if (rawUrl is String && rawUrl.trim().isNotEmpty) {
    final uri = Uri.tryParse(rawUrl.trim());
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty) {
      return null;
    }
  } else if (rawUrl != null && rawUrl is! String) {
    return null;
  }

  final data = content['data'];
  if (data is! Map) return null;
  final rawName = content['name'];
  return JitsiWidget.fromFields(
    id: id,
    type: type as String,
    data: Map<String, Object?>.from(data),
    name: rawName is String ? rawName : null,
    stateType: stateType,
  );
}

/// Builds the conference HTTPS URL with Jitsi config fragment parameters.
///
/// Never places Matrix access tokens or OpenID tokens in the URL.
Uri buildJitsiConferenceUrl(
  JitsiWidget widget, {
  String displayName = '',
  bool prejoinEnabled = false,
  bool? audioOnlyOverride,
  bool startWithVideoMuted = false,
}) {
  final audioOnly = audioOnlyOverride ?? widget.isAudioOnly;
  final trimmedName = displayName.trim();
  final params = <(String, String)>[
    ('config.prejoinConfig.enabled', prejoinEnabled ? 'true' : 'false'),
    ('config.disableDeepLinking', 'true'),
    ('config.startAudioOnly', audioOnly ? 'true' : 'false'),
    if (startWithVideoMuted && !audioOnly)
      ('config.startWithVideoMuted', 'true'),
    if (trimmedName.isNotEmpty) ('userInfo.displayName', trimmedName),
  ];
  final fragment = params
      .map((e) => '${e.$1}=${Uri.encodeComponent(e.$2)}')
      .join('&');
  return Uri.parse('${widget.conferenceBaseUrl}#$fragment');
}

/// Reads Jitsi URL fragment key/value pairs back (for tests and diagnostics).
Map<String, String> jitsiFragmentParams(Uri url) {
  final fragment = url.fragment;
  if (fragment.isEmpty) return const {};
  return {
    for (final part in fragment.split('&'))
      if (part.isNotEmpty)
        Uri.decodeComponent(part.split('=').first): Uri.decodeComponent(
          part.contains('=') ? part.substring(part.indexOf('=') + 1) : '',
        ),
  };
}

/// Whether WebView navigation to [uri] is permitted for a call on
/// [allowedDomain].
///
/// Main-frame navigation is confined strictly to HTTPS on [allowedDomain]
/// without userinfo or non-default ports. Sub-frame navigation (when permitted)
/// must also be HTTPS on [allowedDomain].
bool isAllowedJitsiNavigation(Uri uri, String allowedDomain) {
  final normalized = parseJitsiDomain(allowedDomain);
  if (normalized == null) return false;
  if (uri.scheme != 'https') return false;
  if (uri.userInfo.isNotEmpty) return false;
  if (uri.host.toLowerCase() != normalized) return false;
  if (uri.hasPort && uri.port != 443) return false;
  return true;
}

/// Whether [uri] looks like Jitsi Meet's post-hangup close page.
bool isJitsiHangupRedirect(Uri uri, String allowedDomain) =>
    isAllowedJitsiNavigation(uri, allowedDomain) &&
    uri.path.startsWith('/static/close');
