import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/notifications/notification_payload.dart';

void main() {
  test('goes to text and back', () {
    for (final (payload, text) in [
      (const NotificationPayload.habit('a'), 'habit:a'),
      (const NotificationPayload.task('b'), 'task:b'),
      (const NotificationPayload.summary(), 'summary'),
    ]) {
      expect(payload.encode(), text);
      expect(NotificationPayload.parse(text), payload);
    }
  });

  test('ignores what it does not know', () {
    for (final text in [null, '', 'habit:', 'task', 'other:1']) {
      expect(NotificationPayload.parse(text), isNull, reason: '$text');
    }
  });
}
