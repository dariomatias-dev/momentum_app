import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';

void main() {
  test('json round trip', () {
    for (final recurrence in const [
      Recurrence.daily(),
      Recurrence.weekly({1, 3, 5}),
      Recurrence.monthly(31),
    ]) {
      expect(Recurrence.fromJson(recurrence.toJson()), recurrence);
    }
  });

  test('weekdays are stored in order', () {
    expect(const Recurrence.weekly({5, 1}).toJson()['weekdays'], [1, 5]);
  });

  test('missing or unknown data means no recurrence', () {
    expect(Recurrence.fromJson(null), isNull);
    expect(Recurrence.fromJson({'kind': 'yearly'}), isNull);
  });

  test('missing fields take defaults', () {
    expect(
      Recurrence.fromJson({'kind': 'weekly'}),
      const Recurrence.weekly({}),
    );
    expect(
      Recurrence.fromJson({'kind': 'monthly'}),
      const Recurrence.monthly(1),
    );
  });
}
