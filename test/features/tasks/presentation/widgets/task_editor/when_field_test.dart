import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/reminder_field.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/when_field.dart';

import '../../../../../helpers/pump_app.dart';
import '../../../../../helpers/use_window.dart';

final _today = DateTime(2026, 12, 8);

void main() {
  DateTime? due;
  int? time;

  Future<void> pump(
    WidgetTester tester, {
    DateTime? on,
    int? at,
    bool reminders = true,
  }) async {
    useWindow(tester);
    due = on;
    time = at;
    await pumpApp(
      tester,
      Scaffold(
        body: StatefulBuilder(
          builder: (context, setState) => WhenField(
            today: _today,
            due: due,
            time: time,
            onDueChanged: (day) => setState(() => due = day),
            onTimeChanged: (minutes) => setState(() => time = minutes),
            recurrence: null,
            onRecurrenceChanged: (_) {},
            remind: false,
            onRemindChanged: (_) {},
          ),
        ),
      ),
      overrides: [remindersSupportedProvider.overrideWithValue(reminders)],
    );
  }

  Finder row(String title) => find.widgetWithText(PickerTile, title);
  String value(WidgetTester tester, String title) =>
      tester.widget<PickerTile>(row(title)).value;

  testWidgets('offers no reminder where none can ring', (tester) async {
    await pump(tester, on: _today, reminders: false);

    expect(find.byType(ReminderField), findsNothing);
  });

  testWidgets('the shortcuts pick the day', (tester) async {
    await pump(tester, on: _today);
    expect(value(tester, 'Date'), 'Today');

    for (final (chip, day, label) in [
      ('Tomorrow', Dates.addDays(_today, 1), 'Tomorrow'),
      ('In 1 week', Dates.addDays(_today, 7), 'Tue, Dec 15'),
      ('Today', _today, 'Today'),
    ]) {
      await tester.tap(find.widgetWithText(ChoiceChip, chip));
      await tester.pumpAndSettle();

      expect(due, day);
      expect(value(tester, 'Date'), label);
    }

    await tester.tap(find.widgetWithText(ChoiceChip, 'No date'));
    await tester.pumpAndSettle();
    expect(due, isNull);
    expect(value(tester, 'Date'), 'No date');
    // The time and the reminder both wait for a day.
    expect(find.text('Set a date first'), findsNWidgets(2));
    expect(tester.widget<PickerTile>(row('Time')).onTap, isNull);
  });

  testWidgets('the calendar picks any day', (tester) async {
    // Further back than the calendar reaches, which opens on today then.
    await pump(tester, on: DateTime(2020));

    await tester.tap(row('Date'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('20'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(due, DateTime(2026, 12, 20));
  });

  testWidgets('dismissing the pickers keeps what was there', (tester) async {
    await pump(tester, on: _today, at: 600);

    for (final title in ['Date', 'Time']) {
      await tester.tap(row(title));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
    }

    expect((due, time), (_today, 600));
  });

  testWidgets('picks and removes the time', (tester) async {
    await pump(tester, on: _today);
    expect(value(tester, 'Time'), 'All day');

    await tester.tap(row('Time'));
    await tester.pumpAndSettle();
    expect(find.text('Choose the time'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(time, 540);
    expect(value(tester, 'Time'), '09:00');

    await tester.tap(find.byTooltip('Remove time'));
    await tester.pumpAndSettle();
    expect(time, isNull);
  });
}
