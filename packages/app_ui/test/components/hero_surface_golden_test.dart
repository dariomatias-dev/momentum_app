@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('hero surfaces, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Builder(
            builder: (context) {
              final cs = Theme.of(context).colorScheme;
              final text = Theme.of(context).textTheme;
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.md,
                children: [
                  for (final tone in HeroTone.values)
                    HeroSurface(
                      tone: tone,
                      child: Text(
                        '4 of 6 done',
                        style: text.headlineSmall!.copyWith(
                          color: HeroSurface.foreground(cs, tone),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        brightness: brightness,
        size: const Size(360, 260),
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/hero_surface_${brightness.name}.png'),
      );
    });
  }
}
