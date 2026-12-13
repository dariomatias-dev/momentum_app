import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_detail_stats.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_actions.dart';

/// The check of today, with "one less" and "day off" when they apply.
class DetailActions extends ConsumerWidget {
  /// The actions on [habit] today.
  const new({required this.habit, required this.stats, super.key});

  /// The habit.
  final Habit habit;

  /// Its numbers.
  final HabitDetailStats stats;

  static const _mainHeight = 64.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final today = stats.today;
    final done = stats.doneToday;
    final skipped = stats.skippedToday;
    final count = habit.countOn(today);

    final main = SizedBox(
      height: _mainHeight,
      child: FilledButton.icon(
        clipBehavior: Clip.antiAlias,
        style: FilledButton.styleFrom(
          backgroundColor: done ? scheme.secondaryContainer : scheme.primary,
          foregroundColor: done
              ? scheme.onSecondaryContainer
              : scheme.onPrimary,
          textStyle: Theme.of(context).textTheme.titleLarge,
        ),
        onPressed: skipped
            ? () => toggleHabitDayOff(context, ref, habit)
            : () => toggleHabitToday(context, ref, habit),
        icon: Icon(
          skipped
              ? Icons.event_available_rounded
              : done
              ? Icons.undo_rounded
              : habit.isCounter
              ? Icons.add_circle_rounded
              : Icons.check_circle_rounded,
          size: AppSizes.iconXl,
        ),
        label: Text(
          skipped
              ? l10n.habitRemoveDayOff
              : done
              ? (habit.isCounter ? l10n.habitRestartToday : l10n.habitUndoToday)
              : habit.isCounter
              ? l10n.habitAddStep(habit.countLabel(count))
              : l10n.habitMarkToday,
        ),
      ),
    );
    if (skipped || !habit.isScheduledOn(today)) return main;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        main,
        Row(
          spacing: AppSpacing.sm,
          children: [
            if (habit.isCounter && count > 0)
              Expanded(
                child: OutlinedButton.icon(
                  clipBehavior: Clip.antiAlias,
                  icon: const Icon(Icons.remove_rounded),
                  label: Text(l10n.habitOneLess),
                  onPressed: () => ref
                      .read(habitsViewModelProvider.notifier)
                      .decrement(habit.id),
                ),
              ),
            if (!done)
              Expanded(
                child: OutlinedButton.icon(
                  clipBehavior: Clip.antiAlias,
                  icon: const Icon(Icons.beach_access_rounded),
                  label: Text(l10n.habitDayOff),
                  onPressed: () => toggleHabitDayOff(context, ref, habit),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
