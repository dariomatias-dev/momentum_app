import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/widgets/weekday_picker.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';

/// Asks how a task repeats, on a sheet. Gives the choice wrapped in a record,
/// so "does not repeat" differs from dismissing, which gives null.
Future<(Recurrence?,)?> showRecurrencePicker(
  BuildContext context, {
  required Recurrence? current,
  required DateTime anchor,
}) => showModalBottomSheet<(Recurrence?,)>(
  context: context,
  useSafeArea: true,
  isScrollControlled: true,
  builder: (_) => RecurrenceSheet(current: current, anchor: anchor),
);

enum _Kind { none, daily, weekly, monthly }

/// The ways a task can repeat.
class RecurrenceSheet extends StatefulWidget {
  /// The choices, starting on [current]; [anchor] is the day of the task.
  const new({required this.current, required this.anchor, super.key});

  /// The repetition it has.
  final Recurrence? current;

  /// The due day, which monthly and weekly choices start from.
  final DateTime anchor;

  @override
  State<RecurrenceSheet> createState() => _RecurrenceSheetState();
}

class _RecurrenceSheetState extends State<RecurrenceSheet> {
  late _Kind _kind = switch (widget.current) {
    null => _Kind.none,
    DailyRecurrence() => _Kind.daily,
    WeeklyRecurrence() => _Kind.weekly,
    MonthlyRecurrence() => _Kind.monthly,
  };
  late Set<int> _weekdays = switch (widget.current) {
    WeeklyRecurrence(:final weekdays) => weekdays,
    _ => {widget.anchor.weekday},
  };

  Recurrence? get _value => switch (_kind) {
    _Kind.none => null,
    _Kind.daily => const Recurrence.daily(),
    _Kind.weekly => Recurrence.weekly(_weekdays),
    _Kind.monthly => Recurrence.monthly(widget.anchor.day),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    const inset = EdgeInsets.symmetric(horizontal: AppSpacing.md);

    Widget option(_Kind kind, String label, IconData icon) => ListTile(
      leading: Icon(icon),
      title: Text(label),
      selected: _kind == kind,
      trailing: _kind == kind
          ? Icon(Icons.check_rounded, color: scheme.primary)
          : null,
      onTap: () => setState(() => _kind = kind),
    );

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.sm,
        0,
        AppSpacing.sm,
        sheetBottomGap(context),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: inset.copyWith(bottom: AppSpacing.sm),
            child: Text(
              l10n.taskEditorRepeat,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          option(_Kind.none, l10n.taskEditorNoRepeat, Icons.block_rounded),
          option(_Kind.daily, l10n.recurrenceDaily, Icons.today_rounded),
          option(_Kind.weekly, l10n.taskEditorWeekly, Icons.view_week_rounded),
          if (_kind == _Kind.weekly)
            Padding(
              padding: inset.copyWith(
                top: AppSpacing.xs,
                bottom: AppSpacing.sm,
              ),
              child: WeekdayPicker(
                selected: _weekdays,
                onChanged: (days) => setState(() => _weekdays = days),
              ),
            ),
          option(
            _Kind.monthly,
            l10n.taskEditorMonthly(widget.anchor.day),
            Icons.calendar_month_rounded,
          ),
          const SizedBox(height: AppSpacing.smMd),
          Padding(
            padding: inset,
            child: FilledButton(
              clipBehavior: Clip.antiAlias,
              // A weekly repetition needs a day of the week.
              onPressed: _kind == _Kind.weekly && _weekdays.isEmpty
                  ? null
                  : () => Navigator.pop(context, (_value,)),
              child: Text(l10n.commonApply),
            ),
          ),
        ],
      ),
    );
  }
}
