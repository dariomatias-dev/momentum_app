import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/today/presentation/view_models/today_view_model.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/today_empty_state.dart';

/// The tasks of the day: the open ones, in order, and the finished ones
/// folded away.
class TodayTasksSection extends ConsumerStatefulWidget {
  /// Shows each task with [taskBuilder].
  const new({
    required this.taskBuilder,
    required this.onNewTask,
    super.key,
    this.beside = false,
  });

  /// Builds the row of a task.
  final Widget Function(Task task) taskBuilder;

  /// Starts a new task.
  final VoidCallback onNewTask;

  /// Whether it starts a pane of its own, beside the overview.
  final bool beside;

  @override
  ConsumerState<TodayTasksSection> createState() => _TodayTasksSectionState();
}

class _TodayTasksSectionState extends ConsumerState<TodayTasksSection> {
  static const _glyphSize = 24.0;
  static const _glyphOpacity = 0.18;

  bool _showDone = false;

  Future<void> _reorder(List<Task> open) async {
    final l10n = context.l10n;
    final actions = ref.read(taskActionsProvider);
    final scheme = Theme.of(context).colorScheme;
    final ordered = await showReorderSheet<Task>(
      context,
      title: l10n.todayOrderTitle,
      hint: l10n.commonReorderHint,
      saveLabel: l10n.commonSaveOrder,
      items: open,
      label: (task) => task.title,
      leading: (task) => ShapeBlob(
        shape: task.priority.shape,
        color: task.priority.color(scheme).withValues(alpha: _glyphOpacity),
        size: _glyphSize,
      ),
    );
    if (ordered != null) {
      actions.reorder([for (final task in ordered) task.id]);
    }
  }

  Widget _row(Task task) =>
      KeyedSubtree(key: ValueKey(task.id), child: widget.taskBuilder(task));

  @override
  Widget build(BuildContext context) {
    final (open, done) = ref.watch(
      todayStateProvider.select((day) => (day.open, day.done)),
    );
    final l10n = context.l10n;
    final spec = Motion.spatial(context);
    final header = widget.beside ? SectionHeader.top : SectionHeader.new;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header(
            open.isEmpty
                ? l10n.todayTasksTitle
                : l10n.todayTasksCountTitle(open.length),
            trailing: open.length > 1
                ? IconButton(
                    tooltip: l10n.todayReorderTooltip,
                    icon: const Icon(Icons.swap_vert_rounded),
                    onPressed: () => _reorder(open),
                  )
                : null,
          ),
          if (open.isEmpty)
            TodayEmptyState(
              hasDone: done.isNotEmpty,
              onNewTask: widget.onNewTask,
            )
          else
            SegmentedGroup(children: [for (final task in open) _row(task)]),
          if (done.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                clipBehavior: Clip.antiAlias,
                onPressed: () => setState(() => _showDone = !_showDone),
                icon: AnimatedRotation(
                  turns: _showDone ? 0.5 : 0,
                  duration: spec.duration,
                  curve: spec.curve,
                  child: const Icon(Icons.expand_more_rounded),
                ),
                label: Text(l10n.todayDoneTitle(done.length)),
              ),
            ),
            AnimatedResize(
              child: _showDone
                  ? SegmentedGroup(
                      children: [for (final task in done) _row(task)],
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ],
      ),
    );
  }
}
