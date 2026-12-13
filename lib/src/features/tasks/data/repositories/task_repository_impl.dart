import 'package:momentum/src/core/database/daos/task_dao.dart';
import 'package:momentum/src/core/errors/error_reporter.dart';
import 'package:momentum/src/features/tasks/data/mappers/task_mapper.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/repositories/task_repository.dart';

/// [TaskRepository] on the local database.
class TaskRepositoryImpl implements TaskRepository {
  /// Keeps tasks through [dao].
  const new(this.dao, this.reporter);

  /// The task tables.
  final TaskDao dao;

  /// Where unreadable rows are reported.
  final ErrorReporter reporter;

  @override
  Future<List<Task>> loadAll() async {
    final tasks = <Task>[];
    for (final record in await dao.loadAll()) {
      // One unreadable row must not keep the app from opening.
      try {
        tasks.add(TaskMapper.toEntity(record));
      } on Object catch (error, stackTrace) {
        reporter.report(
          error,
          stackTrace,
          context: 'Reading task ${record.task.id}',
        );
      }
    }
    return tasks;
  }

  @override
  Future<void> upsertAll(List<Task> tasks) =>
      dao.upsertAll([for (final task in tasks) TaskMapper.toRecord(task)]);

  @override
  Future<void> deleteByIds(Set<String> ids) => dao.deleteByIds(ids);

  @override
  Future<void> replaceAll(List<Task> tasks) =>
      dao.replaceAll([for (final task in tasks) TaskMapper.toRecord(task)]);

  @override
  Future<void> clear() => dao.clear();
}
