import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/features/widgets_host/widgets_host.dart';

void main() {
  final widgetUrl = Uri.parse('https://widgets.example.org:8443/etherpad?x=1');

  test('the widget may move within its own origin', () {
    expect(
      widgetNavigationAllowed(
        Uri.parse('https://WIDGETS.example.org:8443/other#frag'),
        widgetUrl,
      ),
      isTrue,
    );
  });

  test('another site, scheme, port or credentials leaves the view', () {
    for (final target in [
      'https://evil.example.com/etherpad',
      'http://widgets.example.org:8443/etherpad',
      'https://widgets.example.org/etherpad',
      'https://user@widgets.example.org:8443/etherpad',
      'javascript:alert(1)',
      'file:///etc/hosts',
    ]) {
      expect(
        widgetNavigationAllowed(Uri.parse(target), widgetUrl),
        isFalse,
        reason: target,
      );
    }
  });
}
