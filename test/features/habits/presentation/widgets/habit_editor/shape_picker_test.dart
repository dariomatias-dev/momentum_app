import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/shape_picker.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  testWidgets('offers the avatar shapes and tells the one tapped', (
    tester,
  ) async {
    final chosen = <String>[];
    await pumpApp(
      tester,
      Scaffold(
        body: ShapePicker(selected: 'cookie9', onChanged: chosen.add),
      ),
    );

    final swatches = tester.widgetList<SwatchButton>(find.byType(SwatchButton));
    expect(swatches, hasLength(MShape.avatarShapes.length));
    expect([for (final s in swatches) s.selected].indexOf(true), 0);

    await tester.tap(find.byType(SwatchButton).at(5));
    expect(chosen, ['gem']);
  });
}
