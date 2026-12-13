import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// Contents of a backup file.
class BackupData {
  /// A backup.
  const new({
    required this.tasks,
    required this.habits,
    required this.exportedAt,
  });

  /// The tasks.
  final List<Task> tasks;

  /// The habits.
  final List<Habit> habits;

  /// When it was written.
  final DateTime exportedAt;
}
