import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_data.g.dart';

/// Completes when the tasks and habits have been read.
@Riverpod(keepAlive: true)
Future<void> appData(Ref ref) => Future.wait([
  ref.read(tasksViewModelProvider.notifier).load(),
  ref.read(habitsViewModelProvider.notifier).load(),
]);
