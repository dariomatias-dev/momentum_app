import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// When a recurrence happens.
extension RecurrenceRules on Recurrence {
  /// The first occurrence after [day].
  DateTime nextAfter(DateTime day) {
    final from = Dates.dayOf(day);
    return switch (this) {
      DailyRecurrence() => Dates.addDays(from, 1),
      WeeklyRecurrence(:final weekdays) => _nextWeekday(from, weekdays),
      MonthlyRecurrence(:final monthDay) => _nextMonthDay(from, monthDay),
    };
  }

  static DateTime _nextWeekday(DateTime from, Set<int> weekdays) {
    for (var days = 1; days <= DateTime.daysPerWeek; days++) {
      final next = Dates.addDays(from, days);
      if (weekdays.contains(next.weekday)) return next;
    }
    // Without weekdays it repeats a week later.
    return Dates.addDays(from, DateTime.daysPerWeek);
  }

  // Months too short for the day use their last one.
  static DateTime _nextMonthDay(DateTime from, int monthDay) {
    DateTime inMonth(int month) {
      final last = DateTime(from.year, month + 1, 0).day;
      return DateTime(from.year, month, monthDay > last ? last : monthDay);
    }

    final current = inMonth(from.month);
    return current.isAfter(from) ? current : inMonth(from.month + 1);
  }
}

/// What follows a recurring task.
extension TaskRecurrence on Task {
  /// The occurrence that replaces this one when it is completed, with the
  /// checklist unchecked, or null when it doesn't repeat.
  Task? nextOccurrence(String id, DateTime now) {
    final recurrence = this.recurrence;
    if (recurrence == null) return null;
    return Task(
      id: id,
      title: title,
      notes: notes,
      priority: priority,
      category: category,
      due: recurrence.nextAfter(due ?? now),
      time: time,
      recurrence: recurrence,
      seriesId: seriesId ?? this.id,
      subtasks: [for (final item in subtasks) item.copyWith(done: false)],
      remind: remind,
      createdAt: now,
    );
  }
}
