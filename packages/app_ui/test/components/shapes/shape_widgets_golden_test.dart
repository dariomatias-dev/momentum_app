@Tags(['golden'])
library;

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/golden_image.dart';
import '../../helpers/pump_golden.dart';

class _Showcase extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return MotionScope(
      reduceMotion: true,
      child: Wrap(
        spacing: AppSpacing.md,
        runSpacing: AppSpacing.md,
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final shape in MShape.avatarShapes)
            ShapeBlob(shape: shape, color: cs.primaryContainer, size: 40),
          ShapeIcon(
            shape: MShape.cookie9,
            color: cs.secondaryContainer,
            icon: Icons.local_fire_department_rounded,
            iconColor: cs.onSecondaryContainer,
          ),
          ShapeButton(
            shape: MShape.clover4,
            color: cs.tertiary,
            size: 48,
            onTap: () {},
            child: Icon(Icons.check_rounded, color: cs.onTertiary),
          ),
          AnimatedShape(
            shape: MShape.burst,
            color: cs.error,
            size: 48,
            side: BorderSide(color: cs.outline, width: 2),
          ),
          const MorphingLoadingIndicator(),
          SpinningShape(
            shape: MShape.cookie12,
            color: cs.surfaceContainerHighest,
            size: 64,
          ),
        ],
      ),
    );
  }
}

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('shape widgets, ${brightness.name}', (tester) async {
      await pumpGolden(tester, const _Showcase(), brightness: brightness);

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/shape_widgets_${brightness.name}.png'),
      );
    });
  }
}
