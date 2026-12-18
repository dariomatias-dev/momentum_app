import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/today/presentation/view_models/today_view_model.dart';

/// The habits of the day: a strip to swipe on phones, a wrapping grid when
/// there is room.
class TodayHabitsSection extends ConsumerWidget {
  /// Shows each habit with [habitBuilder].
  const new({required this.habitBuilder, super.key});

  /// Builds the card of a habit.
  final Widget Function(Habit habit) habitBuilder;

  /// Height of the strip.
  static const stripHeight = 132.0;

  // The two lines of a name, which grow with the text size.
  static const _nameHeight = 40.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(todayStateProvider.select((day) => day.habits));
    if (habits.isEmpty) return const SizedBox.shrink();
    final wrap = MediaQuery.sizeOf(context).width >= AppBreakpoints.twoColumns;
    const sides = EdgeInsets.symmetric(horizontal: AppSpacing.md);

    Widget card(int index) => Entrance(
      key: ValueKey(habits[index].id),
      index: index + 1,
      child: habitBuilder(habits[index]),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: sides,
          child: SectionHeader(context.l10n.todayHabitsTitle),
        ),
        if (wrap)
          Padding(
            padding: sides,
            child: Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.smMd,
              children: [
                for (var index = 0; index < habits.length; index++) card(index),
              ],
            ),
          )
        else
          SizedBox(
            height:
                stripHeight +
                MediaQuery.textScalerOf(context).scale(_nameHeight) -
                _nameHeight,
            child: ListView.separated(
              padding: sides,
              scrollDirection: Axis.horizontal,
              itemCount: habits.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) => card(index),
            ),
          ),
      ],
    );
  }
}
