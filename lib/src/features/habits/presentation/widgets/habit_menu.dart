import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_actions.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_glyph.dart';

/// Opens the quick actions of [habit].
Future<void> showHabitMenu(
  BuildContext context, {
  required Habit habit,
  required VoidCallback onOpen,
}) => showModalBottomSheet<void>(
  context: context,
  useSafeArea: true,
  builder: (_) => HabitMenu(habit: habit, onOpen: onOpen),
);

/// The quick actions of a habit for today.
class HabitMenu extends ConsumerWidget {
  /// The actions of [habit].
  const new({required this.habit, required this.onOpen, super.key});

  /// The habit as it was when the sheet opened.
  final Habit habit;

  /// Shows its details.
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final today = ref.watch(clockProvider)();
    final skipped = habit.isSkippedOn(today);
    final count = habit.countOn(today);
    void close() => Navigator.pop(context);

    return Padding(
      padding: EdgeInsets.only(bottom: sheetBottomGap(context, AppSpacing.md)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: HabitGlyph(
              habit: habit,
              day: today,
              size: AppSizes.glyphSm,
            ),
            title: Text(habit.name),
            subtitle: Text(
              habit.isCounter
                  ? l10n.habitTodayCount(habit.countLabel(count))
                  : l10n.habitSchedule(habit.weekdays),
            ),
          ),
          const Divider(),
          if (habit.isCounter && count > 0 && !skipped)
            ListTile(
              leading: const Icon(Icons.remove_circle_outline_rounded),
              title: Text(l10n.habitUndoStep),
              onTap: () {
                ref.read(habitsViewModelProvider.notifier).decrement(habit.id);
                close();
              },
            ),
          if (habit.isScheduledOn(today))
            ListTile(
              leading: Icon(
                skipped
                    ? Icons.event_available_rounded
                    : Icons.beach_access_rounded,
              ),
              title: Text(skipped ? l10n.habitRemoveDayOff : l10n.habitDayOff),
              subtitle: skipped ? null : Text(l10n.habitDayOffHint),
              onTap: () {
                // Before closing: the toast needs a context still in the tree.
                toggleHabitDayOff(context, ref, habit);
                close();
              },
            ),
          ListTile(
            leading: const Icon(Icons.insights_rounded),
            title: Text(l10n.habitViewDetails),
            onTap: () {
              close();
              onOpen();
            },
          ),
        ],
      ),
    );
  }
}
