import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// Takes the place of the tasks when none is left for the day.
class TodayEmptyState extends StatelessWidget {
  /// Says whether the day had tasks, offering a new one.
  const new({required this.hasDone, required this.onNewTask, super.key});

  /// Whether tasks were finished today.
  final bool hasDone;

  /// Starts a new task.
  final VoidCallback onNewTask;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            ShapeIcon(
              shape: MShape.flower,
              color: scheme.secondaryContainer,
              icon: hasDone
                  ? Icons.celebration_rounded
                  : Icons.wb_sunny_rounded,
              iconColor: scheme.onSecondaryContainer,
              size: AppSizes.glyphMd,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                hasDone ? l10n.todayAllDoneMessage : l10n.todayNoTasksMessage,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            IconButton.filledTonal(
              tooltip: l10n.commonNewTask,
              onPressed: onNewTask,
              icon: const Icon(Icons.add_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
