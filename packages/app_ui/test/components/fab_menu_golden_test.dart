@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('open FAB menu, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        FabMenu(
          visible: true,
          tooltip: 'Create',
          closeTooltip: 'Close',
          closeLabel: 'Close menu',
          items: [
            FabMenuItem(
              icon: Icons.repeat_rounded,
              label: 'Habit',
              onPressed: () {},
            ),
            FabMenuItem(
              icon: Icons.task_alt_rounded,
              label: 'Task',
              onPressed: () {},
            ),
          ],
        ),
        brightness: brightness,
        size: const Size(360, 320),
      );
      await tester.tap(find.byIcon(Icons.add_rounded));
      await tester.pumpAndSettle();

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/fab_menu_${brightness.name}.png'),
      );
    });
  }
}
