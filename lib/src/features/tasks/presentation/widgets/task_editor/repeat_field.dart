import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/recurrence_sheet.dart';

/// How the task repeats.
class RepeatField extends StatelessWidget {
  /// The row of [recurrence], for a task due on [anchor].
  const new({
    required this.recurrence,
    required this.anchor,
    required this.onChanged,
    super.key,
  });

  /// The repetition, or null.
  final Recurrence? recurrence;

  /// The due day, or today without one.
  final DateTime anchor;

  /// Told the new repetition, or null for none.
  final ValueChanged<Recurrence?> onChanged;

  Future<void> _pick(BuildContext context) async {
    final picked = await showRecurrencePicker(
      context,
      current: recurrence,
      anchor: anchor,
    );
    if (picked != null) onChanged(picked.$1);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final recurrence = this.recurrence;

    return PickerTile(
      icon: Icons.repeat_rounded,
      title: l10n.taskEditorRepeat,
      value: recurrence == null
          ? l10n.taskEditorNoRepeat
          : l10n.recurrence(recurrence),
      isSet: recurrence != null,
      onTap: () => _pick(context),
      onClear: () => onChanged(null),
      clearTooltip: l10n.taskEditorClearRepeat,
    );
  }
}
