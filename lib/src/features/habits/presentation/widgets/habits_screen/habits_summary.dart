import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_filter.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_overview.dart';

/// How many of today's habits are done. Tapping it narrows the list to what
/// is left, and back.
class HabitsSummary extends ConsumerWidget {
  /// The headline of the screen.
  const new({super.key});

  static const _trackOpacity = 0.2;
  static const _pillOpacity = 0.1;
  static const _pillPadding = EdgeInsets.fromLTRB(
    AppSpacing.smPlus,
    AppSpacing.xsPlus,
    AppSpacing.field,
    AppSpacing.xsPlus,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(habitsOverviewProvider);
    final theme = Theme.of(context);
    final ink = theme.colorScheme.onSecondaryContainer;
    final text = theme.textTheme;
    final l10n = context.l10n;
    final best = overview.bestStreak;

    return HeroSurface(
      tone: HeroTone.soft,
      primaryShape: MShape.flower,
      secondaryShape: MShape.cookie6,
      padding: const EdgeInsets.all(AppSpacing.lg),
      onTap: overview.ratio >= 1
          ? null
          : () {
              final pending =
                  ref.read(habitsFilteringProvider).status ==
                  HabitStatusFilter.pending;
              ref
                  .read(habitsFilteringProvider.notifier)
                  .showStatus(
                    pending ? HabitStatusFilter.all : HabitStatusFilter.pending,
                  );
            },
      tapHint: l10n.habitSummaryShowPending,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AnimatedNumber(
                value: overview.done,
                style: text.displayMedium!.emphasized.copyWith(
                  color: ink,
                  height: 1,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: AppSpacing.xsPlus,
                    left: AppSpacing.xs,
                  ),
                  child: Text(
                    l10n.habitSummaryOfToday(overview.scheduled),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.titleLarge!.copyWith(color: ink),
                  ),
                ),
              ),
              if (best > 0)
                Semantics(
                  label: l10n.habitBestActiveStreak(best),
                  excludeSemantics: true,
                  child: Container(
                    padding: _pillPadding,
                    decoration: BoxDecoration(
                      color: ink.withValues(alpha: _pillOpacity),
                      borderRadius: BorderRadius.circular(AppRadius.full),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.local_fire_department_rounded,
                          size: AppSizes.iconLg,
                          color: ink,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          l10n.habitDays(best),
                          style: text.labelLarge!.copyWith(
                            color: ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          WavyLinearProgress(
            value: overview.ratio,
            color: ink,
            trackColor: ink.withValues(alpha: _trackOpacity),
            semanticsLabel: l10n.habitSummaryProgress,
          ),
        ],
      ),
    );
  }
}
