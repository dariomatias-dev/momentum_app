import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/frequency_field.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  final chosen = <Set<int>>[];

  Future<void> pump(WidgetTester tester, Set<int> selected) {
    chosen.clear();
    return pumpApp(
      tester,
      Scaffold(
        body: FrequencyField(selected: selected, onChanged: chosen.add),
      ),
    );
  }

  bool marked(WidgetTester tester, String label) => tester
      .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, label))
      .selected;

  testWidgets('marks the shortcut that matches the days', (tester) async {
    await pump(tester, {1, 2, 3, 4, 5});

    expect(marked(tester, 'Weekdays'), isTrue);
    expect(marked(tester, 'Every day'), isFalse);
    expect(marked(tester, 'Weekends'), isFalse);
    expect(find.text('Choose at least one day.'), findsNothing);
  });

  testWidgets('a shortcut or a day changes the days', (tester) async {
    await pump(tester, {1});

    await tester.tap(find.text('Weekends'));
    await tester.tap(find.bySemanticsLabel('Wednesday'));

    expect(chosen, [
      {6, 7},
      {1, 3},
    ]);
  });

  testWidgets('says so when no day is chosen', (tester) async {
    await pump(tester, {});

    expect(find.text('Choose at least one day.'), findsOneWidget);
  });
}
