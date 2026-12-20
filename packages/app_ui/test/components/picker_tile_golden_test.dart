@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('picker tiles, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PickerTile(
              icon: Icons.event_rounded,
              title: 'Date',
              value: 'Tomorrow',
              isSet: true,
              onTap: () {},
              onClear: () {},
              clearTooltip: 'Remove',
            ),
            PickerTile(
              icon: Icons.repeat_rounded,
              title: 'Repeat',
              value: 'Never',
              onTap: () {},
            ),
            const PickerTile(
              icon: Icons.alarm_rounded,
              title: 'Reminder',
              value: 'None',
              onTap: null,
              subtitle: 'Set a date first',
            ),
          ],
        ),
        brightness: brightness,
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/picker_tile_${brightness.name}.png'),
      );
    });
  }
}
