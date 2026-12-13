import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_actions.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_glyph.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_menu.dart';

/// The compact habit of the day: a tap checks it, holding it shows the quick
/// actions.
class HabitPebble extends ConsumerWidget {
  /// The button of [habit].
  const new({required this.habit, required this.onOpen, super.key});

  /// The habit.
  final Habit habit;

  /// Shows its details.
  final VoidCallback onOpen;

  static const _width = 92.0;
  static const _glyphSize = 68.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final today = ref.watch(clockProvider)();
    final done = habit.isDoneOn(today);
    final skipped = habit.isSkippedOn(today);
    final state = skipped
        ? l10n.habitStateDayOff
        : done
        ? l10n.habitStateDone
        : habit.isCounter
        ? habit.countLabel(habit.countOn(today))
        : l10n.habitStatePending;

    return SizedBox(
      width: _width,
      child: Pressable(
        semanticLabel: habit.isCounter
            ? l10n.habitCounterSemantics(habit.name, state)
            : l10n.habitToggleSemantics(habit.name, state),
        onTap: skipped
            ? () => toggleHabitDayOff(context, ref, habit)
            : () => toggleHabitToday(context, ref, habit),
        onLongPress: () => showHabitMenu(context, habit: habit, onOpen: onOpen),
        child: Column(
          children: [
            HabitGlyph(habit: habit, day: today, size: _glyphSize),
            const SizedBox(height: AppSpacing.smPlus),
            Text(
              habit.name,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                color: done || skipped
                    ? scheme.onSurfaceVariant
                    : scheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
