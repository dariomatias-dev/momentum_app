import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/widgets/notification_prompt.dart';
import 'package:momentum/src/core/widgets/pick_minutes.dart';

/// When to be reminded of the habit on its days.
class ReminderField extends StatelessWidget {
  /// The row of [time].
  const new({required this.time, required this.onChanged, super.key});

  /// Minutes after midnight, or null without a reminder.
  final int? time;

  /// Told the new time, or null to remove it.
  final ValueChanged<int?> onChanged;

  // The time the picker opens on for a habit without a reminder.
  static const int _suggested = 8 * 60;

  // A time only sticks when the reminder can be delivered.
  Future<void> _pick(BuildContext context) async {
    final picked = await pickMinutes(context, time ?? _suggested);
    if (picked == null || !context.mounted) return;
    if (!await ensureNotifications(context)) return;
    if (context.mounted) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final time = this.time;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader.compact(l10n.habitReminderTitle),
        SegmentedGroup(
          color: Theme.of(context).colorScheme.recessed,
          children: [
            PickerTile(
              icon: Icons.notifications_rounded,
              title: l10n.habitReminderTime,
              subtitle: l10n.habitReminderDays,
              value: time == null ? l10n.habitReminderNone : clockLabel(time),
              isSet: time != null,
              onTap: () => unawaited(_pick(context)),
              onClear: () => onChanged(null),
              clearTooltip: l10n.habitReminderClear,
            ),
          ],
        ),
      ],
    );
  }
}
