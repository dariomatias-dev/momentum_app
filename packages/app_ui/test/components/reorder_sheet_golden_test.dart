@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('reorder sheet, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showReorderSheet<String>(
              context,
              title: 'Order',
              hint: 'Drag the handle to change the order',
              saveLabel: 'Save order',
              items: ['Read', 'Run', 'Write'],
              label: (item) => item,
              leading: (item) => const Icon(Icons.task_alt_rounded),
            ),
            child: const Text('open'),
          ),
        ),
        brightness: brightness,
        size: const Size(390, 640),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/reorder_sheet_${brightness.name}.png'),
      );
    });
  }
}
