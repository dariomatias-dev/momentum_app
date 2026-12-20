import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/bottom_clearance.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/page_app_bar.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/task_groups.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_filter.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/tasks_empty_state.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/tasks_filter_bar.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/tasks_filter_pane.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/tasks_group_section.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/tasks_search_bar.dart';

/// Every task, searched, filtered and grouped.
class TasksScreen extends ConsumerWidget {
  /// The Tasks tab.
  const new({required this.onNewTask, super.key});

  /// Starts a new task.
  final VoidCallback onNewTask;

  static const _sides = EdgeInsets.symmetric(horizontal: AppSpacing.md);
  static const _filtersFlex = 2;
  static const _listFlex = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sections = ref.watch(taskSectionsProvider);
    final filter = ref.watch(tasksFilteringProvider);
    final now = ref.watch(clockProvider)();

    final list = sections.isEmpty
        ? SliverFillRemaining(
            hasScrollBody: false,
            child: TasksEmptyState(filter: filter, onNewTask: onNewTask),
          )
        : SliverList.builder(
            itemCount: sections.length,
            itemBuilder: (context, index) {
              final section = sections[index];
              return Entrance(
                key: ValueKey((
                  filter.status,
                  section.group ?? section.completedOn,
                )),
                index: index,
                child: TasksGroupSection(section: section, now: now),
              );
            },
          );

    return CustomScrollView(
      key: const PageStorageKey('tasks'),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        PageAppBar(title: context.l10n.shellTasksTab),
        if (TwoPaneSliver.fits(context))
          TwoPaneSliver(
            startFlex: _filtersFlex,
            endFlex: _listFlex,
            start: const TasksFilterPane(headerHeight: PageAppBar.height),
            // The clearance is part of the list, so its end doesn't push the
            // filters away.
            end: SliverMainAxisGroup(
              slivers: [list, if (sections.isNotEmpty) const BottomClearance()],
            ),
          )
        else ...[
          const SliverPadding(
            padding: _sides,
            sliver: SliverToBoxAdapter(child: TasksSearchBar()),
          ),
          const SliverToBoxAdapter(child: TasksFilterBar()),
          if (sections.isEmpty)
            list
          else
            SliverPadding(padding: _sides, sliver: list),
          const BottomClearance(),
        ],
      ],
    );
  }
}
