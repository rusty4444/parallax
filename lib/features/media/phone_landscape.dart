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

/// Hides the status and navigation bars while [active], and puts them back
/// when it turns off or the route closes.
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
  bool _applied = false;

  void _apply(bool immersive) {
    if (_applied == immersive) return;
    _applied = immersive;
    // A missing platform channel (tests) must never break a route.
    SystemChrome.setEnabledSystemUIMode(
      immersive ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge,
    ).catchError((Object _) {});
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
  void dispose() {
    _apply(false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
