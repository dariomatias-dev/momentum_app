import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/data_actions.dart';

/// Backups, example data and erasing.
class DataSection extends ConsumerWidget {
  /// The rows acting on the whole of the data.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final error = Theme.of(context).colorScheme.error;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(l10n.settingsBackupTitle),
        SegmentedGroup(
          children: [
            ListTile(
              leading: const Icon(Icons.upload_file_rounded),
              title: Text(l10n.settingsExport),
              subtitle: Text(l10n.settingsExportHint),
              onTap: () => unawaited(exportBackup(context, ref)),
            ),
            ListTile(
              leading: const Icon(Icons.settings_backup_restore_rounded),
              title: Text(l10n.settingsImport),
              subtitle: Text(l10n.settingsImportHint),
              onTap: () => unawaited(importBackup(context, ref)),
            ),
          ],
        ),
        SectionHeader(l10n.settingsDataTitle),
        SegmentedGroup(
          children: [
            ListTile(
              leading: const Icon(Icons.auto_awesome_rounded),
              title: Text(l10n.settingsSample),
              subtitle: Text(l10n.settingsSampleHint),
              onTap: () => loadSampleData(context, ref),
            ),
            ListTile(
              leading: Icon(Icons.delete_forever_rounded, color: error),
              title: Text(l10n.settingsErase, style: TextStyle(color: error)),
              subtitle: Text(l10n.settingsEraseHint),
              onTap: () => unawaited(eraseAllData(context, ref)),
            ),
          ],
        ),
      ],
    );
  }
}
