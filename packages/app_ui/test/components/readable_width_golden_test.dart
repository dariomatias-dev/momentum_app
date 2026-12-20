@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/pump_golden.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('readable width ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        const ReadableWidth(
          maxWidth: 200,
          child: Card(child: SizedBox(width: double.infinity, height: 80)),
        ),
        brightness: brightness,
      );

      await expectLater(
        goldenImage(find.byType(Scaffold)),
        matchesGoldenFile('goldens/readable_width_${brightness.name}.png'),
      );
    });
  }
}
