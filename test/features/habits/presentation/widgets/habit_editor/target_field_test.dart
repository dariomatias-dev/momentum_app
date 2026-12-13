import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/target_field.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  var target = 1;
  var unit = '';

  Future<void> pump(WidgetTester tester, {int initial = 1}) {
    target = initial;
    unit = '';
    return pumpApp(
      tester,
      Scaffold(
        body: StatefulBuilder(
          builder: (context, setState) => TargetField(
            target: target,
            unit: unit,
            onTargetChanged: (value) => setState(() => target = value),
            onUnitChanged: (value) => unit = value,
          ),
        ),
      ),
    );
  }

  IconButton button(WidgetTester tester, String tooltip) =>
      tester.widget<IconButton>(
        find.ancestor(
          of: find.byTooltip(tooltip),
          matching: find.byType(IconButton),
        ),
      );

  testWidgets('once a day has no unit and cannot go lower', (tester) async {
    await pump(tester);

    expect(find.text('Once'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(button(tester, 'Lower the goal').onPressed, isNull);
  });

  testWidgets('a counter asks what it counts', (tester) async {
    await pump(tester);

    await tester.tap(find.byTooltip('Raise the goal'));
    await tester.pumpAndSettle();
    expect(find.text('2 times'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'glasses');
    expect(unit, 'glasses');

    await tester.tap(find.byTooltip('Lower the goal'));
    await tester.pumpAndSettle();
    expect(target, 1);
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('stops at the highest goal', (tester) async {
    await pump(tester, initial: TargetField.max);

    expect(button(tester, 'Raise the goal').onPressed, isNull);
  });
}
