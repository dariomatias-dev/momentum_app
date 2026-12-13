import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/task_groups.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_filter.dart';

/// How a status filter is offered.
extension TaskStatusFilterVisuals on TaskStatusFilter {
  /// Its name in the language of [l10n].
  String label(AppLocalizations l10n) => switch (this) {
    TaskStatusFilter.open => l10n.taskFilterOpen,
    TaskStatusFilter.today => l10n.taskFilterToday,
    TaskStatusFilter.upcoming => l10n.taskFilterUpcoming,
    TaskStatusFilter.noDate => l10n.taskFilterNoDate,
    TaskStatusFilter.done => l10n.taskFilterDone,
  };

  /// Its icon.
  IconData get icon => switch (this) {
    TaskStatusFilter.open => Icons.radio_button_unchecked_rounded,
    TaskStatusFilter.today => Icons.today_rounded,
    TaskStatusFilter.upcoming => Icons.upcoming_rounded,
    TaskStatusFilter.noDate => Icons.all_inclusive_rounded,
    TaskStatusFilter.done => Icons.task_alt_rounded,
  };
}

/// The heading of a due group.
extension TaskDueGroupLabel on TaskDueGroup {
  /// Its name in the language of [l10n].
  String label(AppLocalizations l10n) => switch (this) {
    TaskDueGroup.overdue => l10n.taskGroupOverdue,
    TaskDueGroup.today => l10n.taskGroupToday,
    TaskDueGroup.tomorrow => l10n.taskGroupTomorrow,
    TaskDueGroup.nextDays => l10n.taskGroupNextDays,
    TaskDueGroup.later => l10n.taskGroupLater,
    TaskDueGroup.noDate => l10n.taskGroupNoDate,
  };
}
