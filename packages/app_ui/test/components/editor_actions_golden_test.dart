@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('editor actions, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.md,
            children: [
              EditorActions(
                primaryLabel: 'Save',
                primaryIcon: Icons.check_rounded,
                onPrimary: () {},
                onDelete: () {},
                deleteLabel: 'Delete',
              ),
              const EditorActions(
                primaryLabel: 'Create',
                primaryIcon: Icons.add_rounded,
                onPrimary: null,
              ),
            ],
          ),
        ),
        brightness: brightness,
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/editor_actions_${brightness.name}.png'),
      );
    });
  }
}
