import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/widgets/task_tile.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/task_groups.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/task_list_labels.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/tasks_group_header.dart';

/// A group of tasks under its heading.
class TasksGroupSection extends StatelessWidget {
  /// The rows of [section] as of [now].
  const new({required this.section, required this.now, super.key});

  /// The group.
  final TaskSection section;

  /// The current time, to name a day of completion.
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final group = section.group;
    final title = group == null
        ? l10n.relativeDay(section.completedOn!, now: now)
        : group.label(l10n);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TasksGroupHeader(
          title: title,
          count: section.tasks.length,
          late: group == TaskDueGroup.overdue,
        ),
        SegmentedGroup(
          children: [
            for (final task in section.tasks)
              TaskTile(
                key: ValueKey(task.id),
                task: task,
                // Under "Today" the day goes without saying.
                showDue: group != TaskDueGroup.today,
              ),
          ],
        ),
      ],
    );
  }
}
