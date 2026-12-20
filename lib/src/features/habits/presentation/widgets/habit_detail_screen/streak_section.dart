import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_detail_stats.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_glyph.dart';

/// Avatar, schedule and the current streak, the first thing on the screen.
class StreakSection extends ConsumerWidget {
  /// The card of [habit].
  const new({
    required this.habit,
    required this.stats,
    this.avatarFlies = true,
    super.key,
  });

  /// The habit.
  final Habit habit;

  /// Its numbers.
  final HabitDetailStats stats;

  /// Whether the avatar flies back to the list on leaving, which it should
  /// only do from where it can be seen.
  final bool avatarFlies;

  static const _lineHeight = 1.1;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final schedule = l10n.habitSchedule(habit.weekdays);
    // A time that can't ring here is not worth showing.
    final reminder = ref.watch(remindersSupportedProvider)
        ? habit.reminder
        : null;
    final current = stats.currentStreak;

    return Card(
      color: scheme.card,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            HeroMode(
              enabled: avatarFlies,
              child: HabitGlyph(
                habit: habit,
                day: stats.today,
                size: AppSizes.glyphXxl,
                heroTag: 'habit-${habit.id}',
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    reminder == null
                        ? schedule
                        : '$schedule · ${clockLabel(reminder)}',
                    style: text.labelLarge!.copyWith(color: scheme.onSurface),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  // Large text shrinks the streak rather than cutting it off.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        AnimatedNumber(
                          value: current,
                          style: text.displayMedium!.emphasized.copyWith(
                            color: scheme.onSurface,
                            height: 1,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xsPlus),
                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: AppSpacing.xsPlus,
                          ),
                          child: Text(
                            l10n.habitStreakLabel(current),
                            style: text.labelLarge!.copyWith(
                              color: scheme.onSurface,
                              height: _lineHeight,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
