import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

double _axis(TextStyle style, String axis) =>
    style.fontVariations!.firstWhere((v) => v.axis == axis).value;

void main() {
  final theme = AppTypography.textTheme();

  test('uses the bundled Roboto Flex', () {
    expect(AppTypography.family, 'packages/app_ui/RobotoFlex');
    expect(theme.bodyMedium!.fontFamily, AppTypography.family);
  });

  test('follows the expressive type scale', () {
    // role: [size, line height, weight, width, tracking]
    final scale = <TextStyle?, List<double>>{
      theme.displayLarge: [57, 64, 600, 104, -1.5],
      theme.displayMedium: [45, 52, 600, 104, -1],
      theme.displaySmall: [36, 44, 600, 102, -0.6],
      theme.headlineLarge: [32, 40, 600, 102, -0.5],
      theme.headlineMedium: [28, 36, 600, 102, -0.4],
      theme.headlineSmall: [24, 32, 600, 100, -0.2],
      theme.titleLarge: [22, 28, 560, 100, -0.1],
      theme.titleMedium: [16, 24, 560, 100, 0.1],
      theme.titleSmall: [14, 20, 560, 100, 0.1],
      theme.bodyLarge: [16, 24, 400, 100, 0.1],
      theme.bodyMedium: [14, 20, 400, 100, 0.15],
      theme.bodySmall: [12, 16, 400, 100, 0.3],
      theme.labelLarge: [14, 20, 560, 100, 0.1],
      theme.labelMedium: [12, 16, 560, 100, 0.4],
      theme.labelSmall: [11, 16, 560, 100, 0.4],
    };

    for (final MapEntry(key: style, value: spec) in scale.entries) {
      final [size, lineHeight, weight, width, tracking] = spec;
      expect(style!.fontSize, size);
      expect(style.height! * size, closeTo(lineHeight, 1e-9));
      expect(style.letterSpacing, tracking);
      expect(_axis(style, 'wght'), weight);
      expect(_axis(style, 'wdth'), width);
      expect(_axis(style, 'opsz'), size);
      expect(_axis(style, 'GRAD'), 0);
    }
  });

  test('maps variable weights to the nearest FontWeight', () {
    expect(AppTypography.nearestWeight(400), FontWeight.w400);
    expect(AppTypography.nearestWeight(560), FontWeight.w600);
    expect(AppTypography.nearestWeight(720), FontWeight.w700);
    expect(AppTypography.nearestWeight(10), FontWeight.w100);
    expect(AppTypography.nearestWeight(1200), FontWeight.w900);
  });

  test('emphasized is heavier and wider at the same size', () {
    final base = theme.bodyMedium!;
    final emphasized = base.emphasized;

    expect(emphasized.fontSize, base.fontSize);
    expect(emphasized.fontWeight, FontWeight.w700);
    expect(_axis(emphasized, 'wght'), 720);
    expect(_axis(emphasized, 'wdth'), 108);
    expect(_axis(emphasized, 'opsz'), 14);
    expect(
      emphasized.fontVariations!.where((v) => v.axis == 'wght'),
      hasLength(1),
    );
  });

  test('emphasized works on a style without variations', () {
    final emphasized = const TextStyle().emphasized;

    expect(emphasized.fontVariations, hasLength(2));
  });

  test('tabular adds tabular figures', () {
    expect(theme.bodySmall!.tabular.fontFeatures, [
      const FontFeature.tabularFigures(),
    ]);
  });

  testWidgets('renders with the loaded font', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Text('Momentum', style: theme.bodyMedium),
      ),
    );

    expect(find.text('Momentum'), findsOneWidget);
  });
}
