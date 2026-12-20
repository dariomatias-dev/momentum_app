@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('switches, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.md,
              children: [
                AppSwitch(value: false, onChanged: (_) {}),
                AppSwitch(value: true, onChanged: (_) {}),
                const AppSwitch(value: false, onChanged: null),
                const AppSwitch(value: true, onChanged: null),
              ],
            ),
            SwitchTile(
              title: 'Reminders',
              subtitle: 'Daily at 08:00',
              icon: Icons.notifications_rounded,
              value: true,
              onChanged: (_) {},
            ),
          ],
        ),
        brightness: brightness,
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/app_switch_${brightness.name}.png'),
      );
    });
  }
}
