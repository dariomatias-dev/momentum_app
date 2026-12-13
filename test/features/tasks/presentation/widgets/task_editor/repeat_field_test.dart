import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/widgets/weekday_picker.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/repeat_field.dart';

import '../../../../../helpers/pump_app.dart';
import '../../../../../helpers/use_window.dart';

// A Tuesday.
final _anchor = DateTime(2026, 12, 8);

void main() {
  Recurrence? recurrence;

  Future<void> pump(WidgetTester tester, [Recurrence? initial]) async {
    useWindow(tester);
    recurrence = initial;
    await pumpApp(
      tester,
      Scaffold(
        body: StatefulBuilder(
          builder: (context, setState) => RepeatField(
            recurrence: recurrence,
            anchor: _anchor,
            onChanged: (value) => setState(() => recurrence = value),
          ),
        ),
      ),
    );
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> choose(WidgetTester tester, String option) async {
    await tap(tester, find.text('Repeat'));
    await tap(tester, find.widgetWithText(ListTile, option));
    await tap(tester, find.text('Apply'));
  }

  testWidgets('offers every way of repeating', (tester) async {
    await pump(tester);
    expect(find.text('Does not repeat'), findsOneWidget);

    await choose(tester, 'Every day');
    expect(recurrence, const Recurrence.daily());

    await choose(tester, 'Every week');
    expect(recurrence, const Recurrence.weekly({DateTime.tuesday}));

    await choose(tester, 'Every month, on day 8');
    expect(recurrence, const Recurrence.monthly(8));

    await choose(tester, 'Does not repeat');
    expect(recurrence, isNull);
  });

  testWidgets('a weekly one takes its days, at least one', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, const Recurrence.weekly({DateTime.monday}));
    await tap(tester, find.text('Repeat'));
    Finder day(String name) => find.bySemanticsLabel(name);
    bool canApply() =>
        tester.widget<FilledButton>(find.byType(FilledButton)).onPressed !=
        null;

    await tap(tester, day('Monday'));
    expect(canApply(), isFalse);
    await tap(tester, day('Friday'));
    await tap(tester, day('Wednesday'));
    await tap(tester, find.text('Apply'));

    expect(
      recurrence,
      const Recurrence.weekly({DateTime.wednesday, DateTime.friday}),
    );
    semantics.dispose();
  });

  testWidgets('the days read as letters', (tester) async {
    await pump(tester, const Recurrence.weekly({DateTime.monday}));

    await tap(tester, find.text('Repeat'));

    expect(
      tester
          .widgetList<Text>(
            find.descendant(
              of: find.byType(WeekdayPicker),
              matching: find.byType(Text),
            ),
          )
          .map((text) => text.data),
      ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
    );
  });

  testWidgets('dismissing keeps it and the cross removes it', (tester) async {
    await pump(tester, const Recurrence.daily());

    await tap(tester, find.text('Repeat'));
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(recurrence, const Recurrence.daily());

    await tap(tester, find.byTooltip('Do not repeat'));
    expect(recurrence, isNull);
  });
}
