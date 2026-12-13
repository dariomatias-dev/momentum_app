import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

part 'reminder.freezed.dart';

/// A notification to schedule.
///
/// It says what to remind about; the texts are written where it is shown.
@freezed
sealed class Reminder with _$Reminder {
  const new _();

  /// Weekly, on a day of a habit, at [minutes] after midnight.
  const factory habit({
    required Habit habit,
    required int weekday,
    required int minutes,
  }) = HabitReminder;

  /// Once, for a task due at [at].
  const factory task({required Task task, required DateTime at}) = TaskReminder;

  /// Weekly summary of the week.
  const factory summary({required int weekday, required int minutes}) =
      SummaryReminder;

  /// Stable identity of the notification.
  String get key => switch (this) {
    HabitReminder(:final habit, :final weekday) => 'habit:${habit.id}:$weekday',
    TaskReminder(:final task) => 'task:${task.id}',
    SummaryReminder() => 'summary',
  };
}
