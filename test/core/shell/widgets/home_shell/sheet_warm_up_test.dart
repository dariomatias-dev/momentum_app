import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/sheet_warm_up.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  testWidgets('builds the sheets out of sight and then drops them', (
    tester,
  ) async {
    await pumpApp(tester, const SheetWarmUp(sheets: [Text('sheet')]));
    expect(find.text('sheet', skipOffstage: false), findsOneWidget);
    expect(find.text('sheet'), findsNothing);

    await tester.pump();
    await tester.pump();

    expect(find.text('sheet', skipOffstage: false), findsNothing);
  });

  testWidgets('does nothing without sheets', (tester) async {
    await pumpApp(tester, const SheetWarmUp(sheets: []));

    expect(
      find.descendant(
        of: find.byType(SheetWarmUp),
        matching: find.byType(Offstage),
      ),
      findsNothing,
    );
  });
}
