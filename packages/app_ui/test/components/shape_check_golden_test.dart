@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('shape check, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        Builder(
          builder: (context) {
            final cs = Theme.of(context).colorScheme;
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (shape, color) in [
                  (MShape.burst, cs.error),
                  (MShape.triangle, cs.tertiary),
                  (MShape.circle, cs.outline),
                ])
                  ShapeCheck(
                    checked: false,
                    shape: shape,
                    color: color,
                    onChanged: (_) {},
                  ),
                ShapeCheck(
                  checked: true,
                  shape: MShape.circle,
                  color: cs.outline,
                  onChanged: (_) {},
                ),
              ],
            );
          },
        ),
        brightness: brightness,
        size: const Size(260, 96),
      );

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/shape_check_${brightness.name}.png'),
      );
    });
  }
}
