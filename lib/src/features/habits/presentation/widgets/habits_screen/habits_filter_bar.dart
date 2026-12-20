import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_filter.dart';

/// The status filters, in one scrolling row.
class HabitsFilterBar extends ConsumerWidget {
  /// The filter chips.
  const new({super.key, this.margin = AppSpacing.md});

  /// Space on both sides, which the chips scroll through.
  final double margin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chosen = ref.watch(habitsFilteringProvider).status;
    final l10n = context.l10n;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.fromLTRB(margin, AppSpacing.smMd, margin, 0),
      child: Row(
        spacing: AppSpacing.sm,
        children: [
          for (final status in HabitStatusFilter.values)
            ChoiceChip(
              avatar: ChipAvatar(switch (status) {
                HabitStatusFilter.all => Icons.apps_rounded,
                HabitStatusFilter.today => Icons.today_rounded,
                HabitStatusFilter.pending =>
                  Icons.radio_button_unchecked_rounded,
                HabitStatusFilter.done => Icons.task_alt_rounded,
              }, selected: chosen == status),
              label: Text(switch (status) {
                HabitStatusFilter.all => l10n.habitFilterAll,
                HabitStatusFilter.today => l10n.habitFilterToday,
                HabitStatusFilter.pending => l10n.habitFilterPending,
                HabitStatusFilter.done => l10n.habitFilterDone,
              }),
              selected: chosen == status,
              onSelected: (_) {
                context.haptic(HapticKind.selection);
                ref.read(habitsFilteringProvider.notifier).showStatus(status);
              },
            ),
        ],
      ),
    );
  }
}
