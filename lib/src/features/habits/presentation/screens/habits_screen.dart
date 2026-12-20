import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/services/clock/midnight_ticker.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/bottom_clearance.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/page_app_bar.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_filter.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_overview.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/view_models/visible_habits.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_glyph.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habits_screen/habits_card_grid.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habits_screen/habits_empty_state.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habits_screen/habits_filter_bar.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habits_screen/habits_search_bar.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habits_screen/habits_summary.dart';

/// Every habit, summed up, searched and filtered.
class HabitsScreen extends ConsumerWidget {
  /// The Habits tab.
  const new({required this.onNewHabit, required this.onOpenHabit, super.key});

  /// Starts a new habit.
  final VoidCallback onNewHabit;

  /// Shows the details of the habit with this id.
  final ValueChanged<String> onOpenHabit;

  static const _sides = EdgeInsets.symmetric(horizontal: AppSpacing.md);

  Future<void> _reorder(
    BuildContext context,
    WidgetRef ref,
    List<Habit> habits,
  ) async {
    final l10n = context.l10n;
    final today = ref.read(currentDayProvider);
    final viewModel = ref.read(habitsViewModelProvider.notifier);
    final ordered = await showReorderSheet<Habit>(
      context,
      title: l10n.habitOrderTitle,
      hint: l10n.commonReorderHint,
      saveLabel: l10n.commonSaveOrder,
      items: habits,
      label: (habit) => habit.name,
      leading: (habit) =>
          HabitGlyph(habit: habit, day: today, size: AppSizes.badge),
    );
    if (ordered != null) {
      viewModel.reorder([for (final habit in ordered) habit.id]);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(habitsViewModelProvider);
    final visible = ref.watch(visibleHabitsProvider);
    final narrowed = ref.watch(habitsFilteringProvider).isNarrowed;
    final streaks = ref.watch(habitsOverviewProvider).streaks;
    final l10n = context.l10n;

    return CustomScrollView(
      key: const PageStorageKey('habits'),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        PageAppBar(title: l10n.shellHabitsTab),
        if (habits.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: HabitsEmptyState(onNewHabit: onNewHabit),
          )
        else ...[
          if (TwoPaneSliver.fits(context))
            const TwoPaneSliver(
              start: SliverToBoxAdapter(child: HabitsSummary()),
              end: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [HabitsSearchBar(), HabitsFilterBar(margin: 0)],
                ),
              ),
            )
          else ...[
            const SliverPadding(
              padding: _sides,
              sliver: SliverToBoxAdapter(child: HabitsSummary()),
            ),
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.md,
                0,
              ),
              sliver: SliverToBoxAdapter(child: HabitsSearchBar()),
            ),
            const SliverToBoxAdapter(child: HabitsFilterBar()),
          ],
          SliverPadding(
            padding: _sides,
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                narrowed
                    ? l10n.habitResults(visible.length)
                    : l10n.habitListTitle,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xs,
                  AppSpacing.smMd,
                  AppSpacing.xs,
                  AppSpacing.sm,
                ),
                trailing: !narrowed && habits.length > 1
                    ? IconButton(
                        tooltip: l10n.habitReorderTooltip,
                        icon: const Icon(Icons.swap_vert_rounded),
                        onPressed: () => _reorder(context, ref, habits),
                      )
                    : null,
              ),
            ),
          ),
          if (visible.isEmpty)
            const SliverToBoxAdapter(child: HabitsEmptyState.noMatch())
          else
            SliverPadding(
              padding: _sides,
              sliver: HabitsCardGrid(
                habits: visible,
                streaks: streaks,
                onOpenHabit: onOpenHabit,
              ),
            ),
        ],
        const BottomClearance(),
      ],
    );
  }
}
