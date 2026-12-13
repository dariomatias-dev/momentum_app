import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/icon_picker.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  testWidgets('marks the chosen icon and tells the one tapped', (tester) async {
    final chosen = <String>[];
    await pumpApp(
      tester,
      Scaffold(
        body: IconPicker(selected: 'water', onChanged: chosen.add),
      ),
    );

    IconButton button(String tooltip) => tester.widget<IconButton>(
      find.ancestor(
        of: find.byTooltip(tooltip),
        matching: find.byType(IconButton),
      ),
    );
    expect(find.text('Icon'), findsOneWidget);
    expect(button('Icon 1').isSelected, isTrue);
    expect(button('Icon 2').isSelected, isFalse);

    await tester.tap(find.byIcon(habitIcons['run']!));
    expect(chosen, ['run']);
  });
}
