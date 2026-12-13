import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// Where tasks are kept.
abstract interface class TaskRepository {
  /// Every task.
  Future<List<Task>> loadAll();

  /// Adds [tasks], replacing the ones with the same ids.
  Future<void> upsertAll(List<Task> tasks);

  /// Removes the tasks with [ids].
  Future<void> deleteByIds(Set<String> ids);

  /// Leaves only [tasks].
  Future<void> replaceAll(List<Task> tasks);

  /// Removes every task.
  Future<void> clear();
}
