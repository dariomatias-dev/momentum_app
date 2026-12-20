@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('destructive dialog, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => confirmDestructive(
              context,
              title: 'Delete habit?',
              message: 'This cannot be undone.',
              confirmLabel: 'Delete',
              cancelLabel: 'Cancel',
              details: const [
                (icon: Icons.history_rounded, text: '12 days of history'),
              ],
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
        matchesGoldenFile('goldens/confirm_dialog_${brightness.name}.png'),
      );
    });
  }
}
