import 'package:app_ui/app_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/widgets/weekday_picker.dart';

/// The days a habit is kept on: shortcuts over the seven days.
class FrequencyField extends StatelessWidget {
  /// The days, with [selected] chosen.
  const new({required this.selected, required this.onChanged, super.key});

  /// The chosen days, from [DateTime.monday].
  final Set<int> selected;

  /// Told the days after a tap.
  final ValueChanged<Set<int>> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final shortcuts = <(String, Set<int>)>[
      (l10n.recurrenceDaily, const {1, 2, 3, 4, 5, 6, 7}),
      (l10n.recurrenceWeekdays, const {1, 2, 3, 4, 5}),
      (l10n.habitScheduleWeekends, const {6, 7}),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader.compact(l10n.habitFrequencyTitle),
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            for (final (label, days) in shortcuts)
              ChoiceChip(
                label: Text(label),
                selected: setEquals(selected, days),
                onSelected: (_) {
                  context.haptic(HapticKind.selection);
                  onChanged({...days});
                },
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.smMd),
        WeekdayPicker(selected: selected, onChanged: onChanged),
        if (selected.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child: Text(
              l10n.habitFrequencyEmpty,
              style: theme.textTheme.bodySmall!.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
      ],
    );
  }
}
