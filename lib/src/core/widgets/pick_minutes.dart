import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// The time the picker opens on without one chosen: 09:00.
const int defaultPickedMinutes = 9 * 60;

/// Asks for a time of day, as minutes after midnight, or null when dismissed.
Future<int?> pickMinutes(BuildContext context, int? initial) async {
  final minutes = initial ?? defaultPickedMinutes;
  final picked = await showTimePicker(
    context: context,
    initialTime: TimeOfDay(
      hour: minutes ~/ TimeOfDay.minutesPerHour,
      minute: minutes % TimeOfDay.minutesPerHour,
    ),
    helpText: context.l10n.commonPickTime,
  );
  return picked == null
      ? null
      : picked.hour * TimeOfDay.minutesPerHour + picked.minute;
}
