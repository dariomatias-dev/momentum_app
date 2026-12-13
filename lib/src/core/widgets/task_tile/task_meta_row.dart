import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// The facts under a task's title: urgency, due day and time, checklist,
/// category and what else it carries.
class TaskMetaRow extends StatelessWidget {
  /// The facts of [task] as of [now].
  const new({
    required this.task,
    required this.now,
    required this.overdue,
    required this.showDue,
    super.key,
  });

  /// The task.
  final Task task;

  /// The current time, to name the due day.
  final DateTime now;

  /// Whether it is shown as late.
  final bool overdue;

  /// Whether the due day is worth telling.
  final bool showDue;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final muted = scheme.onSurfaceVariant;
    final style = Theme.of(context).textTheme.labelMedium
        ?.copyWith(color: muted);
    final l10n = context.l10n;
    final due = task.due;
    final time = task.time;
    final recurrence = task.recurrence;

    Widget fact(IconData icon, String text) => IconLabel(
      dense: true,
      icon: icon,
      text: text,
      style: style,
      color: muted,
    );
    Widget mark(IconData icon) =>
        Icon(icon, size: AppSizes.iconSm, color: muted);

    return Wrap(
      spacing: AppSpacing.smMd,
      runSpacing: AppSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (task.priority.index >= Priority.high.index && !task.isDone)
          StatusPill(
            label: task.priority.label(l10n),
            foreground: task.priority.color(scheme),
            size: PillSize.small,
          ),
        if (showDue && due != null)
          if (overdue)
            IconLabel(
              dense: true,
              icon: Icons.schedule_rounded,
              text: l10n.taskOverdue(l10n.relativeDay(due, now: now)),
              style: style?.copyWith(
                color: scheme.error,
                fontWeight: FontWeight.w800,
              ),
              color: scheme.error,
            )
          else
            fact(Icons.event_rounded, l10n.relativeDay(due, now: now)),
        if (time != null) fact(Icons.schedule_rounded, clockLabel(time)),
        if (task.subtasks.isNotEmpty)
          fact(
            Icons.checklist_rounded,
            '${task.subtasksDone}/${task.subtasks.length}',
          ),
        fact(task.category.icon, task.category.label(l10n)),
        if (recurrence != null)
          Tooltip(
            message: l10n.recurrence(recurrence),
            child: mark(Icons.repeat_rounded),
          ),
        if (task.remind) mark(Icons.notifications_rounded),
        if (task.notes.isNotEmpty) mark(Icons.notes_rounded),
      ],
    );
  }
}
