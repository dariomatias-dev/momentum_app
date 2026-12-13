import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/repositories/task_repository.dart';

/// In-memory [TaskRepository].
class FakeTaskRepository implements TaskRepository {
  /// Starts with [initial].
  new([List<Task> initial = const []]) : stored = [...initial];

  /// What is stored, in order.
  List<Task> stored;

  @override
  Future<List<Task>> loadAll() async => [...stored];

  @override
  Future<void> upsertAll(List<Task> tasks) async {
    for (final task in tasks) {
      final at = stored.indexWhere((item) => item.id == task.id);
      at < 0 ? stored.add(task) : stored[at] = task;
    }
  }

  @override
  Future<void> deleteByIds(Set<String> ids) async =>
      stored.removeWhere((item) => ids.contains(item.id));

  @override
  Future<void> replaceAll(List<Task> tasks) async => stored = [...tasks];

  @override
  Future<void> clear() async => stored.clear();
}
