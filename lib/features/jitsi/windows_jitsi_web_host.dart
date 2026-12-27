import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_windows/webview_windows.dart';

import 'jitsi_web_host.dart';
import 'jitsi_widget.dart';

/// Blocks off-origin anchor clicks in WebView2, since WebView2 has no
/// per-navigation veto callback in `webview_windows`.
const _windowsConfinementScript = '''
(function () {
  if (window.__parallaxJitsiConfinement) return;
  window.__parallaxJitsiConfinement = true;
  document.addEventListener('click', function (event) {
    var node = event.target;
    var anchor = node && node.closest ? node.closest('a[href]') : null;
    if (!anchor) return;
    var href = anchor.href || '';
    if (href.indexOf(window.location.origin + '/') === 0 ||
        href === window.location.origin) return;
    event.preventDefault();
  }, true);
})();
''';

Future<void>? _environment;
Future<void> _ensureEnvironment() {
  return _environment ??= () async {
    final local = Platform.environment['LOCALAPPDATA'];
    try {
      await WebviewController.initializeEnvironment(
        userDataPath: local == null ? null : '$local\\Parallax\\WebView2',
      );
    } on PlatformException {
      // Already initialised (e.g. hot restart or Element Call host): keep it.
    }
  }();
}

/// Creates a WebView2 host for Jitsi calls on Windows.
JitsiWebHost createWindowsJitsiWebHost({
  required Uri page,
  required String allowedDomain,
  required Color background,
  required bool allowCamera,
  required bool allowMicrophone,
  required void Function(String description) onLoadError,
  required void Function() onPageFinished,
  required void Function() onHangup,
}) => WindowsJitsiWebHost(
  page: page,
  allowedDomain: allowedDomain,
  background: background,
  allowCamera: allowCamera,
  allowMicrophone: allowMicrophone,
  onLoadError: onLoadError,
  onPageFinished: onPageFinished,
  onHangup: onHangup,
);

/// WebView2 host for Jitsi calls on Windows.
class WindowsJitsiWebHost implements JitsiWebHost {
  WindowsJitsiWebHost({
    required this.page,
    required this.allowedDomain,
    required Color background,
    required this.allowCamera,
    required this.allowMicrophone,
    required this.onLoadError,
    required this.onPageFinished,
    required this.onHangup,
  }) {
    _ready = _configure(background);
  }

  final Uri page;
  final String allowedDomain;
  final bool allowCamera;
  final bool allowMicrophone;
  final void Function(String description) onLoadError;
  final void Function() onPageFinished;
  final void Function() onHangup;

  final WebviewController _controller = WebviewController();
  late final Future<void> _ready;
  final _subscriptions = <StreamSubscription<Object?>>[];
  String _lastUrl = '';
  bool _disposed = false;
  bool _failed = false;

  Future<void> _configure(Color background) async {
    try {
      await _ensureEnvironment();
      await _controller.initialize();
      await _controller.setBackgroundColor(background);
      await _controller.setPopupWindowPolicy(WebviewPopupWindowPolicy.deny);
      await _controller.addScriptToExecuteOnDocumentCreated(
        _windowsConfinementScript,
      );
      _subscriptions.add(
        _controller.url.listen((url) {
          if (_disposed) return;
          _lastUrl = url;
          if (url == 'about:blank' || url.isEmpty) return;
          final uri = Uri.tryParse(url);
          if (uri == null) return;
          if (isJitsiHangupRedirect(uri, allowedDomain)) {
            onHangup();
            return;
          }
          if (!isAllowedJitsiNavigation(uri, allowedDomain)) {
            unawaited(_controller.loadUrl('about:blank').catchError((_) {}));
            onLoadError('Blocked navigation outside $allowedDomain');
          }
        }),
      );
      _subscriptions.add(
        _controller.loadingState.listen((state) {
          if (_disposed || state != LoadingState.navigationCompleted) return;
          final uri = Uri.tryParse(_lastUrl);
          if (uri != null && isAllowedJitsiNavigation(uri, allowedDomain)) {
            onPageFinished();
          }
        }),
      );
      _subscriptions.add(
        _controller.onLoadError.listen((status) {
          if (!_disposed) onLoadError(status.name);
        }),
      );
    } catch (error) {
      _failed = true;
      if (!_disposed) onLoadError('$error');
    }
  }

  Future<WebviewPermissionDecision> _onPermission(
    String url,
    WebviewPermissionKind kind,
    bool isUserInitiated,
  ) async {
    final uri = Uri.tryParse(url);
    if (uri == null || !isAllowedJitsiNavigation(uri, allowedDomain)) {
      return WebviewPermissionDecision.deny;
    }
    final allowed = {
      if (allowCamera) WebviewPermissionKind.camera,
      if (allowMicrophone) WebviewPermissionKind.microphone,
    };
    return !_disposed && allowed.contains(kind)
        ? WebviewPermissionDecision.allow
        : WebviewPermissionDecision.deny;
  }

  @override
  Widget build(BuildContext context) =>
      Webview(_controller, permissionRequested: _onPermission);

  @override
  Future<void> load(Uri url) async {
    await _ready;
    if (_disposed || _failed) return;
    await _controller.loadUrl(url.toString());
  }

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    unawaited(_controller.dispose().catchError((Object _) {}));
  }
}
