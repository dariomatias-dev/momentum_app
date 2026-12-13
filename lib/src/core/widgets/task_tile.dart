import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/widgets/task_tile/task_checklist.dart';
import 'package:momentum/src/core/widgets/task_tile/task_meta_row.dart';
import 'package:momentum/src/core/widgets/task_tile/task_swipe_background.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/rules/recurrence_rules.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/task_editor_sheet.dart';

/// A task row: tap to edit, swipe right to complete or reopen, left to delete.
///
/// Completing by the check shows the finished row at once and saves it after a
/// beat, so it doesn't jump away before the result of the tap is seen.
class TaskTile extends ConsumerStatefulWidget {
  /// The row of [task].
  const new({required this.task, super.key, this.showDue = true});

  /// The task.
  final Task task;

  /// Whether the due day is worth telling.
  final bool showDue;

  /// The beat between checking and saving.
  static const Duration commitDelay = AppDurations.morphStep;

  @override
  ConsumerState<TaskTile> createState() => _TaskTileState();
}

class _TaskTileState extends ConsumerState<TaskTile> {
  static const _completeThreshold = 0.3;
  static const _deleteThreshold = 0.4;
  static const _struckOpacity = 0.75;
  static const _doneMetaOpacity = 0.6;

  bool _checking = false;
  Timer? _commit;
  // Kept for the commit that may happen while the row goes away.
  late final TasksViewModel _tasks = ref.read(taskActionsProvider);

  Task get _task => widget.task;
  bool get _done => _task.isDone || _checking;

  @override
  void didUpdateWidget(TaskTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_task.isDone) _checking = false;
  }

  @override
  void dispose() {
    // A tap is never lost. Saved after this frame: the tree is being built.
    if (_commit?.isActive ?? false) {
      _commit!.cancel();
      final (tasks, id) = (_tasks, _task.id);
      scheduleMicrotask(() => _complete(tasks, id));
    }
    super.dispose();
  }

  static void _complete(TasksViewModel tasks, String id) {
    if (!(tasks.byId(id)?.isDone ?? true)) tasks.toggle(id);
  }

  void _onCheck() {
    final tasks = _tasks;
    final id = _task.id;
    if (_done) {
      _commit?.cancel();
      setState(() => _checking = false);
      if (_task.isDone) tasks.toggle(id);
      context.haptic(HapticKind.selection);
      return;
    }
    context.haptic(HapticKind.medium);
    setState(() => _checking = true);
    _commit = Timer(TaskTile.commitDelay, () {
      _complete(tasks, id);
      _announceCompleted(tasks, id);
    });
  }

  void _announceCompleted(TasksViewModel tasks, String id) {
    final l10n = context.l10n;
    final now = ref.read(clockProvider)();
    final next = _task.recurrence?.nextAfter(_task.due ?? now);
    AppToast.show(
      context,
      next == null
          ? l10n.commonTaskCompleted
          : l10n.taskCompletedNext(
              l10n.relativeDay(next, now: now).toLowerCase(),
            ),
      icon: next == null ? Icons.task_alt_rounded : Icons.repeat_rounded,
      tone: ToastTone.success,
      actionLabel: l10n.commonUndo,
      onAction: () {
        if (tasks.byId(id)?.isDone ?? false) tasks.toggle(id);
      },
    );
  }

  // By swipe or by a screen reader, where no row is left to watch.
  void _toggleNow() {
    final wasDone = _task.isDone;
    final l10n = context.l10n;
    context.haptic(HapticKind.medium);
    _tasks.toggle(_task.id);
    AppToast.show(
      context,
      wasDone ? l10n.taskReopened : l10n.commonTaskCompleted,
      icon: wasDone ? Icons.replay_rounded : Icons.task_alt_rounded,
      tone: ToastTone.success,
    );
  }

  void _delete() {
    final l10n = context.l10n;
    context.haptic(HapticKind.heavy);
    final undo = _tasks.remove(_task.id);
    AppToast.undoable(
      context,
      l10n.taskDeleted(_task.title),
      undo,
      undoLabel: l10n.commonUndo,
      restoredMessage: l10n.commonRestored,
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final now = ref.watch(clockProvider)();
    final toggleLabel = _done ? l10n.taskReopen : l10n.taskComplete;

    return Semantics(
      customSemanticsActions: {
        CustomSemanticsAction(label: toggleLabel): _toggleNow,
        CustomSemanticsAction(label: l10n.commonDelete): _delete,
      },
      child: Dismissible(
        key: ValueKey('dismiss-${_task.id}'),
        // The group around it animates the collapse.
        resizeDuration: null,
        dismissThresholds: const {
          DismissDirection.startToEnd: _completeThreshold,
          DismissDirection.endToStart: _deleteThreshold,
        },
        background: TaskSwipeBackground(
          color: scheme.primary,
          onColor: scheme.onPrimary,
          icon: _done ? Icons.undo_rounded : Icons.check_rounded,
          label: toggleLabel,
          alignment: Alignment.centerLeft,
        ),
        secondaryBackground: TaskSwipeBackground(
          color: scheme.error,
          onColor: scheme.onError,
          icon: Icons.delete_rounded,
          label: l10n.commonDelete,
          alignment: Alignment.centerRight,
        ),
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.startToEnd) {
            _toggleNow();
            return false;
          }
          return true;
        },
        onDismissed: (_) => _delete(),
        child: InkWell(
          onTap: () => unawaited(showTaskEditor(context, task: _task)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xs,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.sm,
            ),
            child: Row(
              children: [
                BurstOnActivate(
                  active: _done,
                  color: scheme.primary,
                  child: ShapeCheck(
                    checked: _done,
                    shape: _task.priority.shape,
                    color: _task.priority.color(scheme),
                    semanticLabel: l10n.taskSemantics(
                      _task.title,
                      _task.priority.label(l10n).toLowerCase(),
                    ),
                    onChanged: (_) => _onCheck(),
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StrikeText(
                        _task.title,
                        struck: _done,
                        lineColor: scheme.onSurfaceVariant,
                        style: text.titleMedium!.copyWith(
                          color: _done
                              ? scheme.onSurfaceVariant.withValues(
                                  alpha: _struckOpacity,
                                )
                              : scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      AnimatedOpacity(
                        opacity: _done ? _doneMetaOpacity : 1,
                        duration: Durations.medium1,
                        child: TaskMetaRow(
                          task: _task,
                          now: now,
                          overdue: _task.isOverdue(now) && !_done,
                          showDue: widget.showDue,
                        ),
                      ),
                      if (_task.subtasks.isNotEmpty && !_done)
                        TaskChecklist(
                          task: _task,
                          onToggle: (itemId) {
                            context.haptic(HapticKind.selection);
                            _tasks.toggleSubtask(_task.id, itemId);
                          },
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
