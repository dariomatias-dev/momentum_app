@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('wavy progress, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        const Padding(
          padding: EdgeInsets.all(AppSpacing.md),
          child: MotionScope(
            reduceMotion: true,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.md,
              children: [
                WavyCircularProgress(value: 0.65, size: 120),
                WavyLinearProgress(value: 0),
                WavyLinearProgress(value: 0.6),
                WavyLinearProgress(value: 1),
              ],
            ),
          ),
        ),
        brightness: brightness,
        size: const Size(360, 260),
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/wavy_progress_${brightness.name}.png'),
      );
    });
  }
}
