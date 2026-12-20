import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/reminder_field.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/repeat_field.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/time_field.dart';

/// When the task is due: shortcuts for the usual days, a calendar and the
/// time.
class WhenField extends ConsumerWidget {
  /// The day [due] and [time], as seen from [today].
  const new({
    required this.today,
    required this.due,
    required this.time,
    required this.onDueChanged,
    required this.onTimeChanged,
    required this.recurrence,
    required this.onRecurrenceChanged,
    required this.remind,
    required this.onRemindChanged,
    super.key,
  });

  /// The current day.
  final DateTime today;

  /// The chosen day, if any.
  final DateTime? due;

  /// The chosen time, if any.
  final int? time;

  /// Told the new day, or null for none.
  final ValueChanged<DateTime?> onDueChanged;

  /// Told the new time, or null to remove it.
  final ValueChanged<int?> onTimeChanged;

  /// How it repeats, if it does.
  final Recurrence? recurrence;

  /// Told the new repetition, or null for none.
  final ValueChanged<Recurrence?> onRecurrenceChanged;

  /// Whether to be reminded.
  final bool remind;

  /// Told whether to be reminded.
  final ValueChanged<bool> onRemindChanged;

  // How far the calendar reaches.
  static const _daysBack = 365;
  static const int _daysAhead = 365 * 3;

  Future<void> _pickDate(BuildContext context) async {
    final first = Dates.addDays(today, -_daysBack);
    final last = Dates.addDays(today, _daysAhead);
    var initial = due ?? today;
    // A day outside the calendar's reach would break it.
    if (initial.isBefore(first) || initial.isAfter(last)) initial = today;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
    );
    if (picked != null) onDueChanged(picked);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final due = this.due;
    final tomorrow = Dates.addDays(today, 1);
    final nextWeek = Dates.addDays(today, DateTime.daysPerWeek);
    bool isDue(DateTime day) => due != null && Dates.sameDay(due, day);

    Widget chip(
      String label,
      IconData icon, {
      required bool selected,
      required DateTime? day,
    }) => ChoiceChip(
      avatar: ChipAvatar(icon, selected: selected),
      label: Text(label),
      selected: selected,
      onSelected: (_) => onDueChanged(day),
    );

    final dueLabel = due == null
        ? l10n.taskGroupNoDate
        : isDue(today) || isDue(tomorrow)
        ? l10n.relativeDay(due, now: today)
        : DateFormat(l10n.taskDuePattern, l10n.localeName).format(due);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader.compact(l10n.taskEditorWhen),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            chip(
              l10n.dayToday,
              Icons.today_rounded,
              selected: isDue(today),
              day: today,
            ),
            chip(
              l10n.dayTomorrow,
              Icons.wb_twilight_rounded,
              selected: isDue(tomorrow),
              day: tomorrow,
            ),
            chip(
              l10n.taskEditorInOneWeek,
              Icons.date_range_rounded,
              selected: isDue(nextWeek),
              day: nextWeek,
            ),
            chip(
              l10n.taskGroupNoDate,
              Icons.all_inclusive_rounded,
              selected: due == null,
              day: null,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.smMd),
        SegmentedGroup(
          color: Theme.of(context).colorScheme.recessed,
          children: [
            PickerTile(
              key: const ValueKey('date'),
              icon: Icons.event_rounded,
              title: l10n.taskEditorDate,
              value: dueLabel,
              isSet: due != null,
              onTap: () => _pickDate(context),
            ),
            TimeField(
              key: const ValueKey('time'),
              time: time,
              hasDay: due != null,
              onChanged: onTimeChanged,
            ),
            RepeatField(
              key: const ValueKey('repeat'),
              recurrence: recurrence,
              anchor: due ?? today,
              onChanged: onRecurrenceChanged,
            ),
            if (ref.watch(remindersSupportedProvider))
              ReminderField(
                key: const ValueKey('reminder'),
                remind: remind,
                hasDay: due != null,
                time: time,
                onChanged: onRemindChanged,
              ),
          ],
        ),
      ],
    );
  }
}
