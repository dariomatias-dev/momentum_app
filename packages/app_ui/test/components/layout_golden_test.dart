@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('layout, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        MotionScope(
          reduceMotion: true,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SectionHeader('Today', trailing: Icon(Icons.sort)),
                SegmentedGroup(
                  children: [
                    for (final name in ['Read', 'Run', 'Write'])
                      ListTile(key: ValueKey(name), title: Text(name)),
                  ],
                ),
                const EmptyState(
                  icon: Icons.inbox_rounded,
                  title: 'Nothing here',
                  message: 'Add a task to start.',
                ),
              ],
            ),
          ),
        ),
        brightness: brightness,
        size: const Size(360, 640),
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/layout_${brightness.name}.png'),
      );
    });
  }
}
