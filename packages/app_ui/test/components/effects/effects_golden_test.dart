@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/golden_image.dart';
import '../../helpers/pump_golden.dart';

class _Showcase extends StatefulWidget {
  const new();

  @override
  State<_Showcase> createState() => _ShowcaseState();
}

class _ShowcaseState extends State<_Showcase> {
  bool _done = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.titleMedium!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.xl,
      children: [
        BurstOnActivate(
          active: _done,
          color: cs.primary,
          child: ShapeBlob(shape: MShape.cookie9, color: cs.primary, size: 40),
        ),
        StrikeText(
          'Water the plants',
          style: style,
          struck: true,
          lineColor: cs.onSurface,
        ),
        PopIn(child: RollingText('12', style: style)),
        TextButton(
          onPressed: () => setState(() => _done = true),
          child: const Text('done'),
        ),
      ],
    );
  }
}

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('effects, ${brightness.name}', (tester) async {
      await pumpGolden(
        tester,
        const _Showcase(),
        brightness: brightness,
        size: const Size(360, 320),
      );
      await tester.pumpAndSettle();
      // Stops partway through the burst.
      await tester.tap(find.text('done'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 180));

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/effects_${brightness.name}.png'),
      );
    });
  }
}
