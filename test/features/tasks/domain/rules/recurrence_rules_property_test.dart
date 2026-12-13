import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/rules/recurrence_rules.dart';

/// Whether [recurrence] happens on [day].
bool _happensOn(Recurrence recurrence, DateTime day) => switch (recurrence) {
  DailyRecurrence() => true,
  WeeklyRecurrence(:final weekdays) => weekdays.contains(day.weekday),
  MonthlyRecurrence(:final monthDay) =>
    day.day == min(monthDay, DateTime(day.year, day.month + 1, 0).day),
};

Recurrence _any(Random random) => switch (random.nextInt(3)) {
  0 => const Recurrence.daily(),
  1 => Recurrence.weekly({
    for (var i = 0; i <= random.nextInt(7); i++) 1 + random.nextInt(7),
  }),
  _ => Recurrence.monthly(1 + random.nextInt(31)),
};

void main() {
  // The range covers year turns, leap days and daylight saving changes.
  test('the next date is the first later day the recurrence happens on', () {
    final random = Random(2026);
    for (var i = 0; i < 1000; i++) {
      final from = Dates.addDays(DateTime(2015), random.nextInt(6000));
      final recurrence = _any(random);
      final next = recurrence.nextAfter(from);
      final reason = '$recurrence after $from gave $next';

      expect(Dates.daysBetween(from, next), greaterThan(0), reason: reason);
      expect(_happensOn(recurrence, next), isTrue, reason: reason);
      for (var day = 1; day < Dates.daysBetween(from, next); day++) {
        expect(
          _happensOn(recurrence, Dates.addDays(from, day)),
          isFalse,
          reason: reason,
        );
      }
    }
  });
}
