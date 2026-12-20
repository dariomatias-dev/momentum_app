import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/bottom_clearance.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_detail_stats.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_actions.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/detail_actions.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/history_calendar.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/stats_row.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/streak_section.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/weekday_section.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/habit_editor_sheet.dart';

/// One habit, the whole screen in its own palette.
class HabitDetailScreen extends ConsumerWidget {
  /// The habit with [habitId].
  const new({required this.habitId, super.key});

  /// Which habit is shown.
  final String habitId;

  static const _summaryFlex = 5;
  static const _historyFlex = 6;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habit = ref.watch(
      habitsViewModelProvider.select(
        (habits) => habits.where((habit) => habit.id == habitId).firstOrNull,
      ),
    );
    final stats = ref.watch(habitDetailStatsProvider(habitId));
    // Deleted while open: nothing left to show.
    if (habit == null || stats == null) return const Scaffold();
    final base = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    const gap = SizedBox(height: AppSpacing.smMd);
    final wide = TwoPaneSliver.fits(context);
    final historyHeader = wide ? SectionHeader.top : SectionHeader.new;
    final summary = [
      StreakSection(habit: habit, stats: stats),
      gap,
      DetailActions(habit: habit, stats: stats),
      gap,
      StatsRow(stats: stats),
    ];
    final history = [
      historyHeader(l10n.habitHistoryTitle),
      HistoryCalendar(habit: habit, stats: stats),
      SectionHeader(l10n.habitWeekdayTitle),
      WeekdaySection(stats: stats),
    ];

    return Theme(
      data: AppTheme.accented(base, HabitColors.of(habit.hue, base.brightness)),
      child: Builder(
        builder: (context) => Scaffold(
          backgroundColor: Theme.of(context).colorScheme.canvas,
          body: ReadableWidth(
            maxWidth: wide ? AppBreakpoints.page : AppBreakpoints.readable,
            child: CustomScrollView(
              slivers: [
                SliverAppBar.medium(
                  title: Text(habit.name),
                  actions: [
                    IconButton.filledTonal(
                      tooltip: l10n.habitEditTooltip,
                      icon: const Icon(Icons.edit_rounded),
                      onPressed: () => showHabitEditor(context, habit: habit),
                    ),
                    OverflowMenuButton(
                      tooltip: l10n.commonMoreOptions,
                      items: [
                        OverflowMenuItem(
                          icon: Icons.delete_outline_rounded,
                          label: l10n.habitDelete,
                          destructive: true,
                          onPressed: () async {
                            final navigator = Navigator.of(context);
                            final gone = await deleteHabit(context, ref, habit);
                            if (gone) await navigator.maybePop();
                          },
                        ),
                      ],
                    ),
                    const SizedBox(width: AppSpacing.xs),
                  ],
                ),
                if (wide)
                  TwoPaneSliver(
                    startFlex: _summaryFlex,
                    endFlex: _historyFlex,
                    start: SliverList.list(children: summary),
                    end: SliverList.list(children: history),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    sliver: SliverList.list(children: [...summary, ...history]),
                  ),
                const BottomClearance(fab: false),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
