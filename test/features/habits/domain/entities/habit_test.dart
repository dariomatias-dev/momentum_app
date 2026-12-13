import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';

void main() {
  final today = DateTime(2026, 12, 2); // A Wednesday.
  DateTime day(int offset) => Dates.addDays(today, offset);

  Habit counter() => Habit(
    id: 'h',
    name: 'Water',
    target: 3,
    unit: 'glasses',
    createdAt: day(-30),
  );

  test('the stored habits are written back unchanged', () {
    final source = File('test/fixtures/v1/habits.json').readAsStringSync();
    final habits = [
      for (final item in jsonDecode(source) as List<Object?>)
        Habit.fromJson(item! as Map<String, Object?>),
    ];

    expect(jsonEncode([for (final habit in habits) habit.toJson()]), source);
  });

  test('missing fields take defaults', () {
    final habit = Habit.fromJson({
      'id': 'h',
      'name': 'x',
      'createdAt': today.toIso8601String(),
    });

    expect(habit.iconKey, 'star');
    expect(habit.hue, 255);
    expect(habit.shapeKey, 'cookie9');
    expect(habit.target, 1);
    expect(habit.isCounter, isFalse);
    // Unlike a new habit, stored data without weekdays has none.
    expect(habit.weekdays, isEmpty);
    expect(habit.completions, isEmpty);
    expect(habit.progress, isEmpty);
    expect(habit.reminder, isNull);
  });

  test('is due on its weekdays unless taken off', () {
    final habit = Habit(
      id: 'h',
      name: 'x',
      weekdays: const {DateTime.wednesday},
      createdAt: day(-10),
    );

    expect(habit.isScheduledOn(today), isTrue);
    expect(habit.isDueOn(day(1)), isFalse);
    expect(habit.skipToggled(today).isDueOn(today), isFalse);
    expect(habit.skipToggled(today).skipToggled(today).isDueOn(today), isTrue);
  });

  test('toggling completes and clears a day', () {
    final done = Habit(id: 'h', name: 'x', createdAt: today).toggled(today);

    expect(done.isDoneOn(today), isTrue);
    expect(done.toggled(today).isDoneOn(today), isFalse);
  });

  test('counter reaches the goal and starts over', () {
    var habit = counter().incremented(today).incremented(today);

    expect(habit.isCounter, isTrue);
    expect(habit.countOn(today), 2);
    expect(habit.isDoneOn(today), isFalse);
    expect(habit.ratioOn(today), closeTo(2 / 3, 1e-9));
    habit = habit.incremented(today);
    expect(habit.isDoneOn(today), isTrue);
    expect(habit.progress, isEmpty);
    habit = habit.incremented(today);
    expect(habit.countOn(today), 0);
  });

  test('a count stays within the target and ends a day off', () {
    final off = counter().skipToggled(today);

    expect(off.withCount(today, 9).countOn(today), 3);
    expect(off.withCount(today, 1).isSkippedOn(today), isFalse);
    expect(off.withCount(today, -1).isSkippedOn(today), isTrue);
    expect(counter().incremented(today).skipToggled(today).countOn(today), 0);
  });

  test('json keeps the optional fields', () {
    final habit = counter()
        .incremented(today)
        .skipToggled(day(-1))
        .copyWith(reminder: 480);

    final back = Habit.fromJson(habit.toJson());

    expect(back, habit);
  });
}
