import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/widgets/notification_prompt.dart';
import 'package:momentum/src/features/reminders/domain/reminder_planner.dart';

/// Whether to be reminded of the task, which needs a day first.
class ReminderField extends StatelessWidget {
  /// The switch of [remind].
  const new({
    required this.remind,
    required this.hasDay,
    required this.time,
    required this.onChanged,
    super.key,
  });

  /// Whether the reminder is on.
  final bool remind;

  /// Whether there is a day to be reminded on.
  final bool hasDay;

  /// Minutes after midnight, or null for all day.
  final int? time;

  /// Told the new state.
  final ValueChanged<bool> onChanged;

  // Turning on only sticks when the reminder can be delivered.
  Future<void> _change(BuildContext context, bool on) async {
    if (on && !await ensureNotifications(context)) return;
    if (context.mounted) onChanged(on);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final time = this.time;

    return SwitchTile(
      icon: Icons.notifications_rounded,
      title: l10n.taskEditorReminder,
      subtitle: !hasDay
          ? l10n.taskEditorDateFirst
          : time == null
          ? l10n.taskEditorReminderDefault(
              clockLabel(ReminderPlanner.defaultTaskMinutes),
            )
          : l10n.taskEditorReminderAt(clockLabel(time)),
      value: remind,
      onChanged: hasDay ? (on) => _change(context, on) : null,
    );
  }
}
