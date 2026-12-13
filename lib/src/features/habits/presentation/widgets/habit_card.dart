import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_actions.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_glyph.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_menu.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_week_dots.dart';

/// A habit in the list: the avatar checks today, the card opens it and
/// holding it shows the quick actions.
class HabitCard extends ConsumerWidget {
  /// The card of [habit].
  const new({
    required this.habit,
    required this.streak,
    required this.onOpen,
    super.key,
  });

  /// The habit.
  final Habit habit;

  /// Days in a row up to today.
  final int streak;

  /// Shows its details.
  final VoidCallback onOpen;

  static const _glyphSize = 60.0;
  static const _warmStreak = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = HabitColors.of(habit.hue, theme.brightness);
    final text = theme.textTheme;
    final l10n = context.l10n;
    final today = ref.watch(clockProvider)();
    final done = habit.isDoneOn(today);
    final skipped = habit.isSkippedOn(today);
    final schedule = l10n.habitSchedule(habit.weekdays);
    final status = !habit.isScheduledOn(today)
        ? l10n.habitNotScheduledToday(schedule)
        : skipped
        ? l10n.habitDayOffToday(schedule)
        : habit.isCounter
        ? l10n.habitTodayCount(habit.countLabel(habit.countOn(today)))
        : schedule;
    final warm = streak >= _warmStreak;

    return Card(
      color: theme.colorScheme.card,
      child: InkWell(
        onTap: onOpen,
        onLongPress: () => showHabitMenu(context, habit: habit, onOpen: onOpen),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              Row(
                children: [
                  Pressable(
                    semanticLabel: done
                        ? l10n.habitUncheckToday(habit.name)
                        : l10n.habitCheckToday(habit.name),
                    onTap: skipped
                        ? () => toggleHabitDayOff(context, ref, habit)
                        : () => toggleHabitToday(context, ref, habit),
                    child: HabitGlyph(
                      habit: habit,
                      day: today,
                      size: _glyphSize,
                      heroTag: 'habit-${habit.id}',
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          habit.name,
                          style: text.titleLarge!.copyWith(
                            color: scheme.onSurface,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          status,
                          style: text.bodyMedium!.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (streak > 0)
                    StatusPill(
                      icon: Icons.local_fire_department_rounded,
                      label: '$streak',
                      emphasized: true,
                      semanticsLabel: l10n.habitStreakSemantics(streak),
                      foreground: warm
                          ? scheme.onPrimaryContainer
                          : scheme.onSurfaceVariant,
                      background: warm
                          ? scheme.primaryContainer
                          : scheme.surfaceContainerHighest,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              HabitWeekDots(habit: habit, today: today, scheme: scheme),
            ],
          ),
        ),
      ),
    );
  }
}
