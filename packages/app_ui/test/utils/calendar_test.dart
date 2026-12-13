import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('dayOf drops the time', () {
    expect(Calendar.dayOf(DateTime(2026, 3, 9, 23, 59)), DateTime(2026, 3, 9));
  });

  test('addDays counts calendar days across months and years', () {
    expect(Calendar.addDays(DateTime(2026, 12, 31, 8), 1), DateTime(2027));
    expect(Calendar.addDays(DateTime(2026, 3), -1), DateTime(2026, 2, 28));
  });

  test('startOfWeek is the Monday of the week', () {
    final monday = DateTime(2026, 12, 7);

    expect(Calendar.startOfWeek(monday), monday);
    expect(Calendar.startOfWeek(DateTime(2026, 12, 13, 22)), monday);
  });

  test('sameDay ignores the time', () {
    expect(
      Calendar.sameDay(DateTime(2026, 5, 1, 1), DateTime(2026, 5, 1, 23)),
      isTrue,
    );
    expect(Calendar.sameDay(DateTime(2026, 5), DateTime(2025, 5)), isFalse);
  });
}
