@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/golden_image.dart';
import '../../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('bar charts, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        MotionScope(
          reduceMotion: true,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Builder(
              builder: (context) {
                final cs = Theme.of(context).colorScheme;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppSpacing.lg,
                  children: [
                    const SpringBarChart(
                      values: [3, 5, 0, 2, 6, 1, 4],
                      labels: ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
                      highlight: 4,
                    ),
                    StackedBar(
                      parts: [(5, cs.primary), (3, cs.tertiary), (1, cs.error)],
                    ),
                    const StackedBar(parts: []),
                  ],
                );
              },
            ),
          ),
        ),
        brightness: brightness,
        size: const Size(360, 300),
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/bar_charts_${brightness.name}.png'),
      );
    });
  }
}
