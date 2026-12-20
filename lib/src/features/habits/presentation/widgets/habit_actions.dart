import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/utils/dates.dart';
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

/// Takes [day] off, today unless given another, or brings it back.
void toggleHabitDayOff(
  BuildContext context,
  WidgetRef ref,
  Habit habit, [
  DateTime? day,
]) {
  final habits = ref.read(habitsViewModelProvider.notifier);
  final off = !habit.isSkippedOn(day ?? ref.read(clockProvider)());
  final l10n = context.l10n;
  off ? habits.skip(habit.id, day) : habits.unskip(habit.id, day);
  context.haptic(HapticKind.selection);
  AppToast.show(
    context,
    off ? l10n.habitDayOffMarked : l10n.habitDayOffRemoved,
    icon: off ? Icons.beach_access_rounded : Icons.event_available_rounded,
    actionLabel: l10n.commonUndo,
    onAction: () => _putBack(habits, habit),
  );
}

/// Checks or unchecks a [day] of the history.
void toggleHabitDay(
  BuildContext context,
  WidgetRef ref,
  Habit habit,
  DateTime day,
) {
  final habits = ref.read(habitsViewModelProvider.notifier);
  final l10n = context.l10n;
  final done = habits.toggleDay(habit.id, day);
  context.haptic(done ? HapticKind.medium : HapticKind.selection);
  final label = Dates.sameDay(day, ref.read(clockProvider)())
      ? l10n.dayToday
      : l10n.dayMonth(day);
  AppToast.show(
    context,
    done ? l10n.habitDayChecked(label) : l10n.habitDayUnchecked(label),
    icon: done ? Icons.event_available_rounded : Icons.event_busy_rounded,
    tone: done ? ToastTone.success : ToastTone.neutral,
    actionLabel: l10n.commonUndo,
    onAction: () => _putBack(habits, habit),
  );
}

/// Asks before removing [habit], with undo afterwards. Returns whether it was
/// removed.
Future<bool> deleteHabit(
  BuildContext context,
  WidgetRef ref,
  Habit habit,
) async {
  final habits = ref.read(habitsViewModelProvider.notifier);
  final streak = HabitInsights.currentStreak(habit, ref.read(clockProvider)());
  final l10n = context.l10n;
  final confirmed = await confirmDestructive(
    context,
    title: l10n.habitDeleteTitle,
    message: l10n.habitDeleteMessage(habit.name),
    confirmLabel: l10n.commonDelete,
    cancelLabel: l10n.commonCancel,
    details: [
      (
        icon: Icons.event_available_rounded,
        text: l10n.habitDeleteDays(habit.completions.length),
      ),
      if (streak > 0)
        (
          icon: Icons.local_fire_department_rounded,
          text: l10n.habitDeleteStreak(streak),
        ),
      if (habit.reminder != null && ref.read(remindersSupportedProvider))
        (icon: Icons.notifications_off_rounded, text: l10n.habitDeleteReminder),
    ],
  );
  if (!confirmed || !context.mounted) return false;
  context.haptic(HapticKind.heavy);
  AppToast.undoable(
    context,
    l10n.habitDeleted(habit.name),
    habits.remove(habit.id),
    undoLabel: l10n.commonUndo,
    restoredMessage: l10n.commonRestored,
  );
  return true;
}

// Not after the habit was deleted: undoing must not bring it back.
void _putBack(HabitsViewModel habits, Habit before) {
  if (habits.byId(before.id) != null) habits.update(before);
}
