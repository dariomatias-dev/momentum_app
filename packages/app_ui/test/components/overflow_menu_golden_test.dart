@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('open overflow menu, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        Align(
          alignment: Alignment.topRight,
          child: OverflowMenuButton(
            tooltip: 'More options',
            items: [
              OverflowMenuItem(
                icon: Icons.archive_rounded,
                label: 'Archive',
                onPressed: () {},
              ),
              OverflowMenuItem(
                icon: Icons.delete_outline_rounded,
                label: 'Delete',
                destructive: true,
                onPressed: () {},
              ),
            ],
          ),
        ),
        brightness: brightness,
      );
      await tester.tap(find.byIcon(Icons.more_vert_rounded));
      await tester.pumpAndSettle();

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/overflow_menu_${brightness.name}.png'),
      );
    });
  }
}
