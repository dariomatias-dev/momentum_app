import 'package:momentum/src/core/database/seeds/sample_data.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/services/id_generator/id_generator_providers.dart';
import 'package:momentum/src/features/backup/presentation/view_models/data_maintenance_view_model.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_data.g.dart';

/// Completes when the tasks and habits have been read.
@Riverpod(keepAlive: true)
Future<void> appData(Ref ref) => Future.wait([
  ref.read(tasksViewModelProvider.notifier).load(),
  ref.read(habitsViewModelProvider.notifier).load(),
]);

// A feature reads the data of another through these, never through its
// presentation.

/// The tasks, for any feature.
@riverpod
List<Task> allTasks(Ref ref) => ref.watch(tasksViewModelProvider);

/// The habits, for any feature.
@riverpod
List<Habit> allHabits(Ref ref) => ref.watch(habitsViewModelProvider);

/// The settings, for any feature.
@riverpod
AppSettings currentSettings(Ref ref) => ref.watch(settingsViewModelProvider);

/// The intents on tasks, for any feature.
@riverpod
TasksViewModel taskActions(Ref ref) =>
    ref.watch(tasksViewModelProvider.notifier);

/// The intents on habits, for any feature.
@riverpod
HabitsViewModel habitActions(Ref ref) =>
    ref.watch(habitsViewModelProvider.notifier);

/// The intents on the settings, for any feature.
@riverpod
SettingsViewModel settingsActions(Ref ref) =>
    ref.watch(settingsViewModelProvider.notifier);

/// The intents on the whole of the data, for any feature.
@riverpod
DataMaintenanceViewModel backupActions(Ref ref) =>
    ref.watch(dataMaintenanceViewModelProvider.notifier);

/// Adds the example data to what is there: the new tasks first, the new
/// habits last.
@Riverpod(keepAlive: true)
void Function(SampleTexts texts) sampleLoader(Ref ref) => (texts) {
  final sample = SampleData(
    now: ref.read(clockProvider)(),
    ids: ref.read(idGeneratorProvider),
    texts: texts,
  );
  ref.read(tasksViewModelProvider.notifier).replaceAll([
    ...sample.tasks(),
    ...ref.read(tasksViewModelProvider),
  ]);
  ref.read(habitsViewModelProvider.notifier).replaceAll([
    ...ref.read(habitsViewModelProvider),
    ...sample.habits(),
  ]);
};
