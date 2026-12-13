import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/stats/domain/insights/habit_insights.dart';

const _stepToast = Duration(milliseconds: 1500);

/// The main action on a habit today: checks or unchecks it, or adds a step
/// when it counts towards a goal.
void toggleHabitToday(BuildContext context, WidgetRef ref, Habit habit) {
  final habits = ref.read(habitsViewModelProvider.notifier);
  final today = ref.read(clockProvider)();
  final l10n = context.l10n;
  final done = habit.isCounter
      ? habits.increment(habit.id)
      : habits.toggleDay(habit.id);
  final after = habits.byId(habit.id);
  if (after == null) return;

  if (habit.isCounter && !done) {
    final count = after.countOn(today);
    context.haptic(count == 0 ? HapticKind.selection : HapticKind.light);
    if (count == 0) return;
    AppToast.show(
      context,
      l10n.habitProgressToast(habit.name, after.countLabel(count)),
      icon: Icons.add_circle_rounded,
      duration: _stepToast,
    );
    return;
  }

  context.haptic(done ? HapticKind.heavy : HapticKind.selection);
  if (!done) return;
  final streak = HabitInsights.currentStreak(after, today);
  AppToast.show(
    context,
    streak > 1
        ? l10n.habitStreakToast(habit.name, streak)
        : l10n.habitDoneToast(habit.name),
    icon: Icons.local_fire_department_rounded,
    tone: ToastTone.success,
    duration: AppDurations.toastShort,
    actionLabel: l10n.commonUndo,
    onAction: () => _putBack(habits, habit),
  );
}

/// Takes today off, or brings it back.
void toggleHabitDayOff(BuildContext context, WidgetRef ref, Habit habit) {
  final habits = ref.read(habitsViewModelProvider.notifier);
  final off = !habit.isSkippedOn(ref.read(clockProvider)());
  final l10n = context.l10n;
  off ? habits.skip(habit.id) : habits.unskip(habit.id);
  context.haptic(HapticKind.selection);
  AppToast.show(
    context,
    off ? l10n.habitDayOffMarked : l10n.habitDayOffRemoved,
    icon: off ? Icons.beach_access_rounded : Icons.event_available_rounded,
    actionLabel: l10n.commonUndo,
    onAction: () => _putBack(habits, habit),
  );
}

// Not after the habit was deleted: undoing must not bring it back.
void _putBack(HabitsViewModel habits, Habit before) {
  if (habits.byId(before.id) != null) habits.update(before);
}
