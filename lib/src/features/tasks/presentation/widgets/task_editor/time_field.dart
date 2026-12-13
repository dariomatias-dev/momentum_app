import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/widgets/pick_minutes.dart';

/// The time the task is due, which needs a day first.
class TimeField extends StatelessWidget {
  /// The row of [time].
  const new({
    required this.time,
    required this.hasDay,
    required this.onChanged,
    super.key,
  });

  /// Minutes after midnight, or null for all day.
  final int? time;

  /// Whether there is a day to put the time on.
  final bool hasDay;

  /// Told the new time, or null to remove it.
  final ValueChanged<int?> onChanged;

  Future<void> _pick(BuildContext context) async {
    final picked = await pickMinutes(context, time);
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final time = this.time;

    return PickerTile(
      icon: Icons.schedule_rounded,
      title: l10n.taskEditorTime,
      subtitle: hasDay ? null : l10n.taskEditorDateFirst,
      value: time == null ? l10n.taskEditorAllDay : clockLabel(time),
      isSet: time != null,
      onTap: hasDay ? () => _pick(context) : null,
      onClear: () => onChanged(null),
      clearTooltip: l10n.taskEditorClearTime,
    );
  }
}
