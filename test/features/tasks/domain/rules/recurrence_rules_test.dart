import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';
import 'package:momentum/src/features/tasks/domain/rules/recurrence_rules.dart';

void main() {
  final today = DateTime(2026, 12, 2); // A Wednesday.
  DateTime day(int offset) => Dates.addDays(today, offset);

  test('daily, weekly and monthly next dates', () {
    expect(const Recurrence.daily().nextAfter(today), day(1));
    expect(
      const Recurrence.weekly({1}).nextAfter(today),
      DateTime(2026, 12, 7),
    );
    expect(const Recurrence.weekly({3}).nextAfter(today), day(7));
    expect(const Recurrence.monthly(5).nextAfter(today), DateTime(2026, 12, 5));
    expect(
      const Recurrence.monthly(31).nextAfter(DateTime(2027, 1, 31)),
      DateTime(2027, 2, 28),
    );
  });

  test('a short month uses its last day', () {
    const monthly = Recurrence.monthly(31);

    expect(monthly.nextAfter(DateTime(2028, 1, 31)), DateTime(2028, 2, 29));
    expect(monthly.nextAfter(DateTime(2027, 2, 27)), DateTime(2027, 2, 28));
    expect(monthly.nextAfter(DateTime(2027, 2, 28)), DateTime(2027, 3, 31));
    expect(monthly.nextAfter(DateTime(2026, 12, 31)), DateTime(2027, 1, 31));
  });

  test('a weekly recurrence without weekdays repeats in a week', () {
    expect(const Recurrence.weekly({}).nextAfter(today), day(7));
  });

  test('completing a recurring task creates the next one', () {
    final task = Task(
      id: 'a',
      title: 'Pay the bill',
      notes: 'Online',
      priority: Priority.high,
      category: TaskCategory.errands,
      due: today,
      time: 600,
      recurrence: const Recurrence.monthly(2),
      subtasks: const [Subtask(id: 's', title: 'Slip', done: true)],
      remind: true,
      position: 3,
      createdAt: today,
      completedAt: today,
    );

    final next = task.nextOccurrence('b', day(1))!;

    expect(
      next,
      Task(
        id: 'b',
        title: 'Pay the bill',
        notes: 'Online',
        priority: Priority.high,
        category: TaskCategory.errands,
        due: DateTime(2027, 1, 2),
        time: 600,
        recurrence: const Recurrence.monthly(2),
        seriesId: 'a',
        subtasks: const [Subtask(id: 's', title: 'Slip')],
        remind: true,
        createdAt: day(1),
      ),
    );
    expect(next.nextOccurrence('c', day(2))!.seriesId, 'a');
  });

  test('without a due day it counts from now', () {
    final task = Task(
      id: 'a',
      title: 'x',
      recurrence: const Recurrence.daily(),
      createdAt: today,
    );

    expect(task.nextOccurrence('b', DateTime(2026, 12, 2, 18))!.due, day(1));
  });

  test('a task that does not repeat has no next one', () {
    final task = Task(id: 'a', title: 'x', createdAt: today);

    expect(task.nextOccurrence('b', today), isNull);
  });
}
