import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Whether a full-screen video should take the whole screen: a phone held
/// sideways. There the screen is only about 360 points tall, so an app bar,
/// the status bar and a row of controls leave a video less than half of it.
/// Tablets and desktop windows keep the ordinary layout.
bool isPhoneLandscape(BuildContext context) {
  if (kIsWeb) return false;
  if (defaultTargetPlatform != TargetPlatform.android &&
      defaultTargetPlatform != TargetPlatform.iOS) {
    return false;
  }
  final media = MediaQuery.of(context);
  return media.orientation == Orientation.landscape &&
      media.size.shortestSide < 600;
}

/// Shows or hides the status and navigation bars.
///
/// Android goes through the app's own channel (`SystemBars.kt`), which uses
/// the window insets controller: Flutter's immersive modes use deprecated
/// visibility flags that edgeToEdge did not reliably clear again, which left
/// the whole app full screen after a video. iOS only hides the status bar.
@visibleForTesting
Future<void> Function(bool hidden) setSystemBarsHidden = _setSystemBarsHidden;

const _channel = MethodChannel('parallax/system_bars');

Future<void> _setSystemBarsHidden(bool hidden) async {
  if (kIsWeb) return;
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      await _channel.invokeMethod<void>('setHidden', {'hidden': hidden});
    case TargetPlatform.iOS:
      await SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: hidden ? const [] : SystemUiOverlay.values,
      );
    default:
      return;
  }
}

int _hiders = 0;

/// Hides the system bars while [active], and puts them back when it turns
/// off or the route closes. Several at once (a route under another) count
/// together: the bars come back only when none is active.
class ImmersiveSystemUi extends StatefulWidget {
  const ImmersiveSystemUi({
    super.key,
    required this.active,
    required this.child,
  });

  final bool active;
  final Widget child;

  @override
  State<ImmersiveSystemUi> createState() => _ImmersiveSystemUiState();
}

class _ImmersiveSystemUiState extends State<ImmersiveSystemUi> {
  bool _hiding = false;

  void _apply(bool hide) {
    if (_hiding == hide) return;
    _hiding = hide;
    final before = _hiders;
    _hiders += hide ? 1 : -1;
    if ((before == 0) != (_hiders == 0)) {
      // A missing platform channel (tests) must never break a route.
      setSystemBarsHidden(_hiders > 0).catchError((Object _) {});
    }
  }

  @override
  void initState() {
    super.initState();
    _apply(widget.active);
  }

  @override
  void didUpdateWidget(ImmersiveSystemUi oldWidget) {
    super.didUpdateWidget(oldWidget);
    _apply(widget.active);
  }

  @override
  void deactivate() {
    // Leaving the tree (route popped): give the bars back straight away
    // rather than after the closing animation.
    _apply(false);
    super.deactivate();
  }

  @override
  void activate() {
    super.activate();
    _apply(widget.active);
  }

  @override
  void dispose() {
    _apply(false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
