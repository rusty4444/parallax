import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/rich_message_composer.dart';

void main() {
  test('drops without an open composer are not staged', () async {
    expect(await stageDroppedFiles(['/tmp/example.png']), isFalse);
  });
}
