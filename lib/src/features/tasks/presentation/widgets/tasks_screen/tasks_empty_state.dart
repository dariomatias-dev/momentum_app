import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_filter.dart';

/// Why the list is empty: a narrowed search, nothing finished yet, or nothing
/// to do.
class TasksEmptyState extends StatelessWidget {
  /// The empty state under [filter].
  const new({required this.filter, required this.onNewTask, super.key});

  /// What the list is filtered by.
  final TasksFilter filter;

  /// Starts a new task.
  final VoidCallback onNewTask;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (filter.isNarrowed) {
      return EmptyState(
        icon: Icons.search_off_rounded,
        title: l10n.taskNoResultsTitle,
        message: l10n.taskNoResultsMessage,
        shape: MShape.pentagon,
      );
    }
    if (filter.status == TaskStatusFilter.done) {
      return EmptyState(
        icon: Icons.emoji_events_rounded,
        title: l10n.taskNoDoneTitle,
        message: l10n.taskNoDoneMessage,
        shape: MShape.sunny,
      );
    }
    return EmptyState(
      icon: Icons.spa_rounded,
      title: l10n.taskEmptyTitle,
      message: l10n.taskEmptyMessage,
      shape: MShape.flower,
      action: FilledButton.tonalIcon(
        clipBehavior: Clip.antiAlias,
        onPressed: onNewTask,
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.commonNewTask),
      ),
    );
  }
}
