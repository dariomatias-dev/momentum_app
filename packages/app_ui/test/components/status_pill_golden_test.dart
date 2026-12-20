@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('pills and labels, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        Builder(
          builder: (context) {
            final cs = Theme.of(context).colorScheme;
            return Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpacing.smMd,
                children: [
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      StatusPill(
                        label: '12',
                        icon: Icons.local_fire_department_rounded,
                        foreground: cs.tertiary,
                        emphasized: true,
                      ),
                      StatusPill(label: '80%', foreground: cs.primary),
                      StatusPill(
                        label: 'High',
                        icon: Icons.flag_rounded,
                        foreground: cs.error,
                        size: PillSize.small,
                      ),
                    ],
                  ),
                  const IconLabel(
                    icon: Icons.insights_rounded,
                    text: 'Most done in the morning',
                  ),
                  IconLabel(
                    icon: Icons.schedule_rounded,
                    text: '08:00',
                    dense: true,
                    style: TextStyle(color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            );
          },
        ),
        brightness: brightness,
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/pills_${brightness.name}.png'),
      );
    });
  }
}
