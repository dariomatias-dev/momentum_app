@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('app logo, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        const Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.lg,
            children: [
              AppLogo(semanticsLabel: 'Momentum'),
              AppLogo(semanticsLabel: 'Momentum', size: 96, progress: 0.5),
              AppLogo(semanticsLabel: 'Momentum', size: 96),
            ],
          ),
        ),
        brightness: brightness,
        size: const Size(320, 128),
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/app_logo_${brightness.name}.png'),
      );
    });
  }
}
