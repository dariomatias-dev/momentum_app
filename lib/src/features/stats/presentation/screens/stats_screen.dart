import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/bottom_clearance.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/page_app_bar.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';
import 'package:momentum/src/features/stats/presentation/view_models/stats_view_model.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/activity_heatmap_card.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/categories_card.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/habit_consistency_card.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/momentum_card.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/stat_tile.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/tasks_per_day_card.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/week_card.dart';

/// The statistics of the tasks and habits.
class StatsScreen extends ConsumerWidget {
  /// The Stats tab.
  const new({
    required this.onOpenHabit,
    required this.achievementsBuilder,
    super.key,
  });

  /// Shows the details of the habit with this id.
  final ValueChanged<String> onOpenHabit;

  /// Builds the badges of the milestones.
  final Widget Function(List<Achievement> achievements) achievementsBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statsStateProvider);
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final streakHabit = stats.streakHabit;
    var index = 0;
    Widget entry(Widget child) => Entrance(index: index++, child: child);

    final overview = <Widget>[
      entry(MomentumCard(score: stats.score)),
      const SizedBox(height: AppSpacing.smMd),
      entry(
        Row(
          spacing: AppSpacing.smMd,
          children: [
            Expanded(
              child: StatTile(
                value: stats.weekTotal,
                label: l10n.statsTasksSevenDays,
                icon: Icons.task_alt_rounded,
                shape: MShape.cookie6,
                accent: scheme.primaryContainer,
                onAccent: scheme.onPrimaryContainer,
              ),
            ),
            Expanded(
              child: StatTile(
                value: stats.bestStreak,
                label: l10n.statsBestActiveStreak,
                icon: Icons.local_fire_department_rounded,
                shape: MShape.burst,
                accent: scheme.secondaryContainer,
                onAccent: scheme.onSecondaryContainer,
                onTap: streakHabit == null
                    ? null
                    : () => onOpenHabit(streakHabit.id),
              ),
            ),
          ],
        ),
      ),
      SectionHeader(l10n.statsThisWeek),
      entry(TasksPerDayCard(week: stats.week, today: stats.today)),
      if (!stats.weekSummary.isEmpty)
        entry(WeekCard(summary: stats.weekSummary)),
      SectionHeader(l10n.statsActivityTitle(statsHeatmapWeeks)),
      entry(
        ActivityHeatmapCard(
          today: stats.today,
          weeks: statsHeatmapWeeks,
          activityOn: stats.activityOn,
          intensity: stats.intensity,
          bestWeekday: stats.bestWeekday,
        ),
      ),
    ];
    final reached = stats.achievements.where((item) => item.unlocked).length;
    final breakdown = <Widget>[
      SectionHeader(l10n.statsAchievements(reached, stats.achievements.length)),
      entry(achievementsBuilder(stats.achievements)),
      SectionHeader(l10n.statsCategoriesTitle),
      entry(CategoriesCard(categories: stats.categories)),
      if (stats.habitRates.isNotEmpty) ...[
        SectionHeader(l10n.statsConsistencyTitle),
        entry(
          HabitConsistencyCard(
            rates: stats.habitRates,
            onOpenHabit: onOpenHabit,
          ),
        ),
      ],
    ];
    final wide = MediaQuery.sizeOf(context).width >= AppBreakpoints.twoColumns;

    Widget column(List<Widget> children, EdgeInsets padding) => SliverPadding(
      padding: padding,
      sliver: SliverList.list(children: children),
    );

    return CustomScrollView(
      key: const PageStorageKey('stats'),
      slivers: [
        PageAppBar(title: l10n.shellStatsTab),
        if (wide)
          SliverCrossAxisGroup(
            slivers: [
              SliverCrossAxisExpanded(
                flex: 1,
                sliver: column(
                  overview,
                  const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.sm, 0),
                ),
              ),
              SliverCrossAxisExpanded(
                flex: 1,
                sliver: column(
                  // Lines the first title up with the card beside it.
                  [const SizedBox(height: AppSpacing.xs), ...breakdown],
                  const EdgeInsets.fromLTRB(AppSpacing.sm, 0, AppSpacing.md, 0),
                ),
              ),
            ],
          )
        else
          column([
            ...overview,
            ...breakdown,
          ], const EdgeInsets.symmetric(horizontal: AppSpacing.md)),
        const BottomClearance(fab: false),
      ],
    );
  }
}
