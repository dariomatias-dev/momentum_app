import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/hue_picker.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  testWidgets('offers every habit color and tells the one tapped', (
    tester,
  ) async {
    final chosen = <double>[];
    await pumpApp(
      tester,
      Scaffold(
        body: HuePicker(selected: HabitColors.hues[0], onChanged: chosen.add),
      ),
    );

    final swatches = tester.widgetList<SwatchButton>(find.byType(SwatchButton));
    expect(swatches, hasLength(HabitColors.hues.length));
    expect([for (final s in swatches) s.selected].indexOf(true), 0);

    await tester.tap(find.byType(SwatchButton).at(3));
    expect(chosen, [HabitColors.hues[3]]);
  });
}
