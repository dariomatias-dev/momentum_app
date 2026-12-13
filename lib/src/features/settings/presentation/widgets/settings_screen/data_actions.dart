import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/sample_texts.dart';
import 'package:momentum/src/core/services/device_file/device_file_service.dart';
import 'package:momentum/src/features/backup/domain/backup_data.dart';
import 'package:momentum/src/features/backup/domain/backup_format_exception.dart';
import 'package:momentum/src/features/backup/presentation/view_models/data_maintenance_view_model.dart';

/// Saves a backup and says how it went.
Future<void> exportBackup(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  try {
    final saved = await ref
        .read(dataMaintenanceViewModelProvider.notifier)
        .exportBackup(dialogTitle: l10n.backupSaveDialogTitle);
    if (!saved || !context.mounted) return;
    AppToast.show(
      context,
      l10n.backupSaved,
      icon: Icons.cloud_done_rounded,
      tone: ToastTone.success,
    );
  } on Object {
    if (context.mounted) AppToast.error(context, l10n.backupSaveFailed);
  }
}

/// Reads a backup file, confirms what it replaces and restores it.
Future<void> importBackup(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final maintenance = ref.read(dataMaintenanceViewModelProvider.notifier);
  void fail(String message) {
    if (context.mounted) AppToast.error(context, message);
  }

  final BackupData? data;
  try {
    data = await maintenance.pickBackup(
      dialogTitle: l10n.backupOpenDialogTitle,
    );
  } on BackupFormatException catch (error) {
    return fail(switch (error.error) {
      BackupError.notMomentum => l10n.backupErrorNotMomentum,
      BackupError.unsupportedVersion => l10n.backupErrorVersion,
      BackupError.malformed => l10n.backupErrorMalformed,
    });
  } on FileTooLargeException {
    return fail(l10n.backupErrorTooLarge);
  } on Object {
    return fail(l10n.backupOpenFailed);
  }
  if (data == null || !context.mounted) return;

  final confirmed = await confirmDestructive(
    context,
    title: l10n.backupRestoreTitle,
    message: l10n.backupRestoreMessage(l10n.dayMonth(data.exportedAt)),
    confirmLabel: l10n.backupRestore,
    cancelLabel: l10n.commonCancel,
    icon: Icons.settings_backup_restore_rounded,
    details: [
      (
        icon: Icons.task_alt_rounded,
        text: l10n.settingsTasksCount(data.tasks.length),
      ),
      (
        icon: Icons.self_improvement_rounded,
        text: l10n.settingsHabitsCount(data.habits.length),
      ),
    ],
  );
  if (!confirmed || !context.mounted) return;
  maintenance.restore(data);
  context.haptic(HapticKind.medium);
  AppToast.show(
    context,
    l10n.backupRestored,
    icon: Icons.settings_backup_restore_rounded,
    tone: ToastTone.success,
  );
}

/// Adds the example data.
void loadSampleData(BuildContext context, WidgetRef ref) {
  final l10n = context.l10n;
  ref
      .read(dataMaintenanceViewModelProvider.notifier)
      .loadSample(sampleTexts(l10n));
  context.haptic(HapticKind.medium);
  AppToast.show(
    context,
    l10n.settingsSampleAdded,
    icon: Icons.auto_awesome_rounded,
    tone: ToastTone.success,
  );
}

/// Erases every task and habit, after confirming.
Future<void> eraseAllData(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final confirmed = await confirmDestructive(
    context,
    title: l10n.settingsEraseTitle,
    message: l10n.settingsEraseMessage,
    confirmLabel: l10n.settingsEraseConfirm,
    cancelLabel: l10n.commonCancel,
    icon: Icons.warning_amber_rounded,
    details: [
      (
        icon: Icons.task_alt_rounded,
        text: l10n.settingsTasksCount(ref.read(allTasksProvider).length),
      ),
      (
        icon: Icons.self_improvement_rounded,
        text: l10n.settingsHabitsHistoryCount(
          ref.read(allHabitsProvider).length,
        ),
      ),
    ],
  );
  if (!confirmed || !context.mounted) return;
  context.haptic(HapticKind.heavy);
  ref.read(dataMaintenanceViewModelProvider.notifier).eraseAll();
  AppToast.show(
    context,
    l10n.settingsErased,
    icon: Icons.delete_sweep_rounded,
    tone: ToastTone.destructive,
  );
}
