// The system-bars channel on a real Android device or emulator:
//   flutter test integration_test/system_bars_test.dart -d <device>
//
// The test binding fakes the window insets, so check the effect in logcat:
// `InsetsController: Setting requestedVisibleTypes to 496` (bars hidden)
// then `... to 503` (bars shown). Flutter's SystemChrome immersiveSticky
// followed by edgeToEdge never sends the second line on Android 16, which
// is why the app uses its own channel.
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:parallax/features/media/phone_landscape.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the activity answers hide and show', (tester) async {
    await tester.pumpWidget(const ColoredBox(color: Color(0xff336699)));
    await setSystemBarsHidden(true);
    await Future<void>.delayed(const Duration(seconds: 2));
    await setSystemBarsHidden(false);
    await Future<void>.delayed(const Duration(seconds: 2));
  });
}
