import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/services/system_colors/system_colors_providers.dart';
import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';
import 'package:momentum/src/features/settings/domain/entities/palette_style.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/theme_section.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/pump_app.dart';
import '../../../../../helpers/use_window.dart';

class _Accent extends SystemAccent {
  new(this.color);

  final Color color;

  @override
  Color? build() => color;
}

void main() {
  Future<ProviderContainer> pump(WidgetTester tester, {Color? accent}) async {
    useWindow(tester);
    await pumpApp(
      tester,
      const Scaffold(body: SingleChildScrollView(child: ThemeSection())),
      overrides: [
        ...appDataOverrides(),
        if (accent != null)
          systemAccentProvider.overrideWith(() => _Accent(accent)),
      ],
    );
    return ProviderScope.containerOf(tester.element(find.byType(ThemeSection)));
  }

  AppSettings settings(ProviderContainer container) =>
      container.read(settingsViewModelProvider);

  testWidgets('chooses the brightness, the color and the style', (
    tester,
  ) async {
    final container = await pump(tester);

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(settings(container).themeMode, ThemePreference.dark);

    await tester.tap(find.bySemanticsLabel('Teal color'));
    await tester.pumpAndSettle();
    expect(settings(container).seed, SeedPalette.teal);

    await tester.tap(find.text('Vibrant'));
    await tester.pumpAndSettle();
    expect(settings(container).paletteStyle, PaletteStyle.vibrant);
  });

  testWidgets('hides the system colors where there are none', (tester) async {
    await pump(tester);

    expect(find.text('System colors'), findsNothing);
  });

  testWidgets('the system colors take over the color and the style', (
    tester,
  ) async {
    final container = await pump(tester, accent: const Color(0xFF00FF00));

    await tester.tap(find.text('System colors'));
    await tester.pumpAndSettle();
    expect(settings(container).useDynamicColor, isTrue);
    expect(
      tester
          .widgetList<SwatchButton>(find.byType(SwatchButton))
          .where((swatch) => swatch.selected),
      isEmpty,
    );
    expect(
      tester
          .widget<ConnectedButtonGroup<PaletteStyle>>(
            find.byType(ConnectedButtonGroup<PaletteStyle>),
          )
          .onChanged,
      isNull,
    );

    // Picking a color gives the system colors up.
    await tester.tap(find.bySemanticsLabel('Rose color'));
    await tester.pumpAndSettle();
    expect(settings(container).useDynamicColor, isFalse);
  });
}
