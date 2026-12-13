import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/bottom_clearance.dart';
import 'package:momentum/src/core/widgets/task_tile.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/today/presentation/view_models/today_view_model.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/plan_tomorrow_card.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/today_habits_section.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/today_header.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/today_hero.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/today_tasks_section.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/week_summary_card.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/welcome_card.dart';

/// The day: its progress, what was planned and what the app suggests. Wide
/// pages put the overview beside the tasks.
class TodayScreen extends ConsumerWidget {
  /// The Today tab.
  const new({
    required this.onNewTask,
    required this.onNewHabit,
    super.key,
    this.taskBuilder = _taskRow,
    this.habitBuilder = _habitName,
  });

  /// Starts a new task.
  final VoidCallback onNewTask;

  /// Starts a new habit.
  final VoidCallback onNewHabit;

  /// Builds the row of a task.
  final Widget Function(Task task) taskBuilder;

  /// Builds the card of a habit.
  final Widget Function(Habit habit) habitBuilder;

  static Widget _taskRow(Task task) => TaskTile(task: task);

  static Widget _habitName(Habit habit) => Card(
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Center(child: Text(habit.name)),
    ),
  );

  static const _overviewFlex = 5;
  static const _tasksFlex = 6;
  static const _cardPadding = EdgeInsets.fromLTRB(
    AppSpacing.md,
    AppSpacing.smMd,
    AppSpacing.md,
    0,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only what decides the layout: each part follows its own data.
    final (empty, plan, recap) = ref.watch(
      todayStateProvider.select(
        (day) =>
            (day.isEmpty, day.planCandidates.isNotEmpty, day.summary != null),
      ),
    );
    final wide = MediaQuery.sizeOf(context).width >= AppBreakpoints.twoColumns;

    Widget card(Widget child) => SliverPadding(
      padding: _cardPadding,
      sliver: SliverToBoxAdapter(child: Entrance(child: child)),
    );

    final overview = [
      const SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
        sliver: SliverToBoxAdapter(child: Entrance(child: TodayHero())),
      ),
      if (plan) card(const PlanTomorrowCard()),
      if (recap) card(const WeekSummaryCard()),
      SliverToBoxAdapter(child: TodayHabitsSection(habitBuilder: habitBuilder)),
    ];
    final tasks = [
      SliverToBoxAdapter(
        child: TodayTasksSection(
          taskBuilder: taskBuilder,
          onNewTask: onNewTask,
        ),
      ),
    ];

    return CustomScrollView(
      key: const PageStorageKey('today'),
      slivers: [
        const SliverSafeArea(
          bottom: false,
          sliver: SliverToBoxAdapter(
            child: Entrance(offset: AppSpacing.smMd, child: TodayHeader()),
          ),
        ),
        if (empty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: WelcomeCard(onNewTask: onNewTask, onNewHabit: onNewHabit),
          )
        else if (wide)
          SliverCrossAxisGroup(
            slivers: [
              SliverCrossAxisExpanded(
                flex: _overviewFlex,
                sliver: SliverMainAxisGroup(slivers: overview),
              ),
              SliverCrossAxisExpanded(
                flex: _tasksFlex,
                sliver: SliverMainAxisGroup(slivers: tasks),
              ),
            ],
          )
        else ...[
          ...overview,
          ...tasks,
        ],
        const BottomClearance(),
      ],
    );
  }
}
