import 'package:momentum/src/features/backup/domain/backup_data.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// Backup files on the device.
abstract interface class BackupRepository {
  /// Saves [tasks] and [habits] where the user chooses. Returns false when
  /// the user gives up.
  Future<bool> save({
    required List<Task> tasks,
    required List<Habit> habits,
    required DateTime now,
    required String dialogTitle,
  });

  /// Reads the file the user picks, without changing anything. Returns null
  /// when the user gives up.
  Future<BackupData?> open({
    required DateTime now,
    required String dialogTitle,
  });
}
