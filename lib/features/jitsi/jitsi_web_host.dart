import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import 'jitsi_widget.dart';
import 'windows_jitsi_web_host.dart';

/// Platform WebView host for an in-app Jitsi conference call.
abstract interface class JitsiWebHost {
  Widget build(BuildContext context);
  Future<void> load(Uri url);
  void dispose();
}

typedef JitsiWebHostFactory =
    JitsiWebHost Function({
      required Uri page,
      required String allowedDomain,
      required Color background,
      required bool allowCamera,
      required bool allowMicrophone,
      required void Function(String description) onLoadError,
      required void Function() onPageFinished,
      required void Function() onHangup,
    });

/// Creates the platform-appropriate [JitsiWebHost].
JitsiWebHost createPlatformJitsiWebHost({
  required Uri page,
  required String allowedDomain,
  required Color background,
  required bool allowCamera,
  required bool allowMicrophone,
  required void Function(String description) onLoadError,
  required void Function() onPageFinished,
  required void Function() onHangup,
}) {
  if (!kIsWeb && Platform.isWindows) {
    return createWindowsJitsiWebHost(
      page: page,
      allowedDomain: allowedDomain,
      background: background,
      allowCamera: allowCamera,
      allowMicrophone: allowMicrophone,
      onLoadError: onLoadError,
      onPageFinished: onPageFinished,
      onHangup: onHangup,
    );
  }
  return WebViewJitsiHost(
    page: page,
    allowedDomain: allowedDomain,
    background: background,
    allowCamera: allowCamera,
    allowMicrophone: allowMicrophone,
    onLoadError: onLoadError,
    onPageFinished: onPageFinished,
    onHangup: onHangup,
  );
}

/// WebView host backed by `webview_flutter` for Android, iOS and macOS.
class WebViewJitsiHost implements JitsiWebHost {
  WebViewJitsiHost({
    required this.page,
    required this.allowedDomain,
    required Color background,
    required this.allowCamera,
    required this.allowMicrophone,
    required this.onLoadError,
    required this.onPageFinished,
    required this.onHangup,
  }) {
    final PlatformWebViewControllerCreationParams creationParams =
        !kIsWeb &&
            (Platform.isIOS || Platform.isMacOS) &&
            WebViewPlatform.instance is WebKitWebViewPlatform
        ? WebKitWebViewControllerCreationParams(
            allowsInlineMediaPlayback: true,
            mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
          )
        : const PlatformWebViewControllerCreationParams();
    _controller = WebViewController.fromPlatformCreationParams(
      creationParams,
      onPermissionRequest: _onPermissionRequest,
    );
    _ready = _configure(background);
  }

  final Uri page;
  final String allowedDomain;
  final bool allowCamera;
  final bool allowMicrophone;
  final void Function(String description) onLoadError;
  final void Function() onPageFinished;
  final void Function() onHangup;
  late final WebViewController _controller;
  late final Future<void> _ready;
  bool _disposed = false;

  Future<void> _configure(Color background) async {
    await _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    await _controller.setBackgroundColor(background);
    await _controller.setNavigationDelegate(
      NavigationDelegate(
        onPageFinished: (url) {
          if (_disposed) return;
          final uri = Uri.tryParse(url);
          if (uri == null) return;
          if (isJitsiHangupRedirect(uri, allowedDomain)) {
            onHangup();
            return;
          }
          if (isAllowedJitsiNavigation(uri, allowedDomain)) {
            onPageFinished();
          }
        },
        onNavigationRequest: _onNavigationRequest,
        onWebResourceError: (error) {
          if (!_disposed && (error.isForMainFrame ?? false)) {
            onLoadError(error.description);
          }
        },
        onHttpError: (error) {
          final uri = error.request?.uri;
          final status = error.response?.statusCode ?? 0;
          if (!_disposed &&
              uri != null &&
              status >= 400 &&
              isAllowedJitsiNavigation(uri, allowedDomain) &&
              uri.removeFragment() == page.removeFragment()) {
            onLoadError('HTTP $status');
          }
        },
      ),
    );
    final platform = _controller.platform;
    if (platform is AndroidWebViewController) {
      await platform.setMediaPlaybackRequiresUserGesture(false);
      await platform.setAllowFileAccess(false);
      await platform.setAllowContentAccess(false);
      await platform.setGeolocationEnabled(false);
    }
  }

  FutureOr<NavigationDecision> _onNavigationRequest(NavigationRequest request) {
    if (_disposed) {
      return request.url == 'about:blank'
          ? NavigationDecision.navigate
          : NavigationDecision.prevent;
    }
    final uri = Uri.tryParse(request.url);
    if (uri == null) return NavigationDecision.prevent;
    if (request.isMainFrame && isJitsiHangupRedirect(uri, allowedDomain)) {
      onHangup();
      return NavigationDecision.prevent;
    }
    if (!isAllowedJitsiNavigation(uri, allowedDomain)) {
      return NavigationDecision.prevent;
    }
    return NavigationDecision.navigate;
  }

  void _onPermissionRequest(WebViewPermissionRequest request) {
    final allowed = {
      if (allowCamera) WebViewPermissionResourceType.camera,
      if (allowMicrophone) WebViewPermissionResourceType.microphone,
    };
    final grant =
        !_disposed &&
        request.types.isNotEmpty &&
        request.types.every(allowed.contains);
    unawaited(
      (grant ? request.grant() : request.deny()).catchError((Object _) {}),
    );
  }

  @override
  Widget build(BuildContext context) => WebViewWidget(controller: _controller);

  @override
  Future<void> load(Uri url) async {
    await _ready;
    if (_disposed) return;
    await _controller.loadRequest(url);
  }

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    unawaited(
      _controller.loadRequest(Uri.parse('about:blank')).catchError((_) {}),
    );
  }
}
