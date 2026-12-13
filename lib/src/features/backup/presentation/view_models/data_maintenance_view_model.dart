import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/database/seeds/sample_data.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/features/backup/data/providers/backup_data_providers.dart';
import 'package:momentum/src/features/backup/domain/backup_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'data_maintenance_view_model.g.dart';

/// What acts on the whole of the data: backups, example data and erasing.
/// The settings are left alone by all of them.
@Riverpod(keepAlive: true)
class DataMaintenanceViewModel extends _$DataMaintenanceViewModel {
  @override
  void build() {}

  /// Saves a backup. Returns false when the user gives up.
  Future<bool> exportBackup({required String dialogTitle}) => ref
      .read(backupRepositoryProvider)
      .save(
        tasks: ref.read(allTasksProvider),
        habits: ref.read(allHabitsProvider),
        now: ref.read(clockProvider)(),
        dialogTitle: dialogTitle,
      );

  /// Reads the backup the user picks, to be confirmed before [restore].
  Future<BackupData?> pickBackup({required String dialogTitle}) => ref
      .read(backupRepositoryProvider)
      .open(now: ref.read(clockProvider)(), dialogTitle: dialogTitle);

  /// Replaces every task and habit with those of [data].
  void restore(BackupData data) {
    ref.read(taskActionsProvider).replaceAll(data.tasks);
    ref.read(habitActionsProvider).replaceAll(data.habits);
  }

  /// Adds the example data to what is there.
  void loadSample(SampleTexts texts) => ref.read(sampleLoaderProvider)(texts);

  /// Removes every task and habit.
  void eraseAll() {
    ref.read(taskActionsProvider).replaceAll(const []);
    ref.read(habitActionsProvider).replaceAll(const []);
  }
}
