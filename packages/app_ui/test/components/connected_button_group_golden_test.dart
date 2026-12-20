@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  const items = [
    ButtonGroupItem(value: 0, label: 'Day'),
    ButtonGroupItem(value: 1, label: 'Week', icon: Icon(Icons.view_week)),
    ButtonGroupItem(value: 2, label: 'Month'),
  ];

  for (final brightness in Brightness.values) {
    testWidgets('connected button group, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.md,
            children: [
              ConnectedButtonGroup<int>(
                items: items,
                selected: 1,
                onChanged: (_) {},
              ),
              const ConnectedButtonGroup<int>(
                items: items,
                selected: 0,
                onChanged: null,
              ),
            ],
          ),
        ),
        brightness: brightness,
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile(
          'goldens/connected_button_group_${brightness.name}.png',
        ),
      );
    });
  }
}
