import 'package:momentum/src/core/database/database_providers.dart';
import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:momentum/src/features/tasks/domain/repositories/task_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'task_data_providers.g.dart';

/// Where the app keeps its tasks.
@Riverpod(keepAlive: true)
TaskRepository taskRepository(Ref ref) => TaskRepositoryImpl(
  ref.watch(appDatabaseProvider).taskDao,
  ref.watch(errorReporterProvider),
);
