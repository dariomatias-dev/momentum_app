@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('swatches and chip avatars, ${brightness.name}', (
      tester,
    ) async {
      await pumpGolden(
        tester,
        Builder(
          builder: (context) {
            final cs = Theme.of(context).colorScheme;
            return Column(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.md,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppSpacing.sm,
                  children: [
                    for (final (i, color) in [
                      cs.primary,
                      cs.tertiary,
                      cs.error,
                    ].indexed)
                      SwatchButton(
                        color: color,
                        onColor: cs.surface,
                        selected: i == 0,
                        onTap: () {},
                        label: 'color $i',
                        caption: 'Color $i',
                      ),
                    SwatchButton(
                      color: cs.secondaryContainer,
                      onColor: cs.onSecondaryContainer,
                      selected: true,
                      onTap: () {},
                      label: 'flower',
                      shape: MShape.flower,
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppSpacing.sm,
                  children: [
                    FilterChip(
                      selected: true,
                      showCheckmark: false,
                      avatar: const ChipAvatar(
                        Icons.work_rounded,
                        selected: true,
                      ),
                      label: const Text('Work'),
                      onSelected: (_) {},
                    ),
                    FilterChip(
                      avatar: const ChipAvatar(
                        Icons.home_rounded,
                        selected: false,
                      ),
                      label: const Text('Home'),
                      onSelected: (_) {},
                    ),
                  ],
                ),
              ],
            );
          },
        ),
        brightness: brightness,
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/swatch_button_${brightness.name}.png'),
      );
    });
  }
}
