import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_card.dart';

/// The cards, in as many columns as fit, read left to right.
class HabitsCardGrid extends StatelessWidget {
  /// A sliver with the cards of [habits].
  const new({
    required this.habits,
    required this.streaks,
    required this.onOpenHabit,
    super.key,
  });

  /// The habits shown.
  final List<Habit> habits;

  /// Current streak per habit id.
  final Map<String, int> streaks;

  /// Shows the details of the habit with this id.
  final ValueChanged<String> onOpenHabit;

  static const _columnWidth = 330;
  static const _maxColumns = 3;

  @override
  Widget build(BuildContext context) => SliverLayoutBuilder(
    builder: (context, constraints) {
      Widget card(int index) {
        final habit = habits[index];
        return Entrance(
          key: ValueKey(habit.id),
          index: index,
          child: HabitCard(
            habit: habit,
            streak: streaks[habit.id] ?? 0,
            onOpen: () => onOpenHabit(habit.id),
          ),
        );
      }

      final columns = (constraints.crossAxisExtent / _columnWidth)
          .floor()
          .clamp(1, _maxColumns);
      if (columns == 1) {
        return SliverList.separated(
          itemCount: habits.length,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.smMd),
          itemBuilder: (_, index) => card(index),
        );
      }
      return SliverCrossAxisGroup(
        slivers: [
          for (var column = 0; column < columns; column++)
            SliverCrossAxisExpanded(
              flex: 1,
              sliver: SliverPadding(
                padding: EdgeInsets.only(
                  left: column == 0 ? 0 : AppSpacing.xsPlus,
                  right: column == columns - 1 ? 0 : AppSpacing.xsPlus,
                ),
                sliver: SliverList.list(
                  children: [
                    for (var i = column; i < habits.length; i += columns)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.smMd),
                        child: card(i),
                      ),
                  ],
                ),
              ),
            ),
        ],
      );
    },
  );
}
