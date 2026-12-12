import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _brand = Color(0xFF0B57D0);

/// Seeds that cover the hue wheel: blue, red, green, orange, purple, teal.
const List<Color> _seeds = [
  _brand,
  Color(0xFFB3261E),
  Color(0xFF386A20),
  Color(0xFFE8710A),
  Color(0xFF7B1FA2),
  Color(0xFF00796B),
];

/// The four color styles the settings offer.
const List<DynamicSchemeVariant> _variants = [
  DynamicSchemeVariant.fidelity,
  DynamicSchemeVariant.tonalSpot,
  DynamicSchemeVariant.vibrant,
  DynamicSchemeVariant.expressive,
];

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final (light, dark) = la > lb ? (la, lb) : (lb, la);
  return (light + 0.05) / (dark + 0.05);
}

Set<WidgetState> _states([List<WidgetState> states = const []]) => {...states};

void main() {
  group('scheme', () {
    test('returns the same instance for the same seed and style', () {
      final a = AppTheme.scheme(_brand, Brightness.light);
      final b = AppTheme.scheme(_brand, Brightness.light);

      expect(identical(a, b), isTrue);
    });

    test('generates a different scheme per style and brightness', () {
      final tonal = AppTheme.scheme(_brand, Brightness.light);
      final vibrant = AppTheme.scheme(
        _brand,
        Brightness.light,
        DynamicSchemeVariant.vibrant,
      );
      final dark = AppTheme.scheme(_brand, Brightness.dark);

      expect(identical(tonal, vibrant), isFalse);
      expect(dark.brightness, Brightness.dark);
    });

    test('keeps text readable in every style, seed and brightness', () {
      var combinations = 0;
      for (final variant in _variants) {
        for (final seed in _seeds) {
          for (final brightness in Brightness.values) {
            final cs = AppTheme.scheme(seed, brightness, variant);
            final pairs = {
              'primary': (cs.primary, cs.onPrimary),
              'primaryContainer': (cs.primaryContainer, cs.onPrimaryContainer),
              'secondary': (cs.secondary, cs.onSecondary),
              'secondaryContainer': (
                cs.secondaryContainer,
                cs.onSecondaryContainer,
              ),
              'tertiary': (cs.tertiary, cs.onTertiary),
              'tertiaryContainer': (
                cs.tertiaryContainer,
                cs.onTertiaryContainer,
              ),
              'error': (cs.error, cs.onError),
              'errorContainer': (cs.errorContainer, cs.onErrorContainer),
              'surface': (cs.surface, cs.onSurface),
            };
            for (final MapEntry(key: role, value: (bg, fg)) in pairs.entries) {
              expect(
                _contrast(bg, fg),
                greaterThanOrEqualTo(4.5),
                reason: '$role, $variant, $seed, $brightness',
              );
            }
            combinations++;
          }
        }
      }
      expect(combinations, 48);
    });
  });

  group('hue', () {
    test('is cached per hue and brightness', () {
      final a = AppTheme.hue(120, Brightness.light);

      expect(identical(a, AppTheme.hue(120, Brightness.light)), isTrue);
      expect(identical(a, AppTheme.hue(120, Brightness.dark)), isFalse);
      expect(identical(a, AppTheme.hue(200, Brightness.light)), isFalse);
    });
  });

  group('build', () {
    final cs = AppTheme.scheme(_brand, Brightness.light);
    final theme = AppTheme.build(cs);

    test('is cached per scheme instance', () {
      expect(identical(theme, AppTheme.build(cs)), isTrue);
    });

    test('uses the scheme, Roboto Flex and the layered canvas', () {
      expect(theme.colorScheme, cs);
      expect(theme.textTheme.bodyMedium!.fontFamily, AppTypography.family);
      expect(theme.scaffoldBackgroundColor, cs.canvas);
      expect(theme.cardTheme.color, cs.card);
      expect(theme.inputDecorationTheme.fillColor, cs.recessed);
    });

    test('buttons morph from a stadium to a rounded rectangle', () {
      final shape = theme.filledButtonTheme.style!.shape!;

      expect(shape.resolve(_states()), isA<StadiumBorder>());
      expect(
        shape.resolve(_states([WidgetState.pressed])),
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
      );
      expect(
        theme.textButtonTheme.style!.shape!.resolve(
          _states([WidgetState.pressed]),
        ),
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
        ),
      );
      expect(
        theme.outlinedButtonTheme.style!.side!.resolve(_states()),
        BorderSide(color: cs.outlineVariant),
      );
    });

    test('app bar lifts tonally when content scrolls under it', () {
      final color = theme.appBarTheme.backgroundColor! as WidgetStateColor;

      expect(color.resolve(_states()), cs.canvas);
      expect(
        color.resolve(_states([WidgetState.scrolledUnder])),
        cs.surfaceContainer,
      );

      final dark = AppTheme.scheme(_brand, Brightness.dark);
      final darkColor =
          AppTheme.build(dark).appBarTheme.backgroundColor! as WidgetStateColor;
      expect(
        darkColor.resolve(_states([WidgetState.scrolledUnder])),
        dark.surfaceContainerHigh,
      );
    });

    test('chips fill when selected and fade when disabled', () {
      final chip = theme.chipTheme;
      final side = chip.side! as WidgetStateBorderSide;
      final color = chip.color!;
      final label = chip.labelStyle!.color! as WidgetStateColor;

      expect(color.resolve(_states()), cs.card);
      expect(color.resolve(_states([WidgetState.selected])), cs.primary);
      expect(
        color.resolve(_states([WidgetState.disabled])),
        Colors.transparent,
      );
      expect(
        color.resolve(_states([WidgetState.disabled, WidgetState.selected])),
        cs.onSurface.withValues(alpha: 0.12),
      );
      expect(label.resolve(_states()), cs.onSurfaceVariant);
      expect(label.resolve(_states([WidgetState.selected])), cs.onPrimary);
      expect(
        label.resolve(_states([WidgetState.disabled])),
        cs.onSurface.withValues(alpha: 0.38),
      );
      expect(side.resolve(_states()), BorderSide(color: cs.outlineVariant));
      expect(side.resolve(_states([WidgetState.selected])), BorderSide.none);
    });

    test('navigation bar highlights the selected destination', () {
      final nav = theme.navigationBarTheme;

      expect(nav.height, AppSizes.navigationBarHeight);
      expect(
        nav.iconTheme!.resolve(_states([WidgetState.selected]))!.color,
        cs.onSecondaryContainer,
      );
      expect(nav.iconTheme!.resolve(_states())!.color, cs.onSurfaceVariant);
      expect(
        nav.labelTextStyle!
            .resolve(_states([WidgetState.selected]))!
            .fontWeight,
        FontWeight.w700,
      );
      expect(
        nav.labelTextStyle!.resolve(_states())!.color,
        cs.onSurfaceVariant,
      );
    });

    test('switch shows a check only when on', () {
      final thumb = theme.switchTheme.thumbIcon!;

      expect(thumb.resolve(_states([WidgetState.selected])), isNotNull);
      expect(thumb.resolve(_states()), isNull);
    });
  });

  group('accented', () {
    final base = AppTheme.scheme(_brand, Brightness.light);
    final accent = AppTheme.hue(30, Brightness.light);
    final theme = AppTheme.accented(base, accent);

    test('takes accent roles and keeps neutral surfaces', () {
      expect(theme.colorScheme.primary, accent.primary);
      expect(theme.colorScheme.primaryContainer, accent.primaryContainer);
      expect(theme.colorScheme.surface, base.surface);
    });

    test('is cached per pair of schemes', () {
      expect(identical(theme, AppTheme.accented(base, accent)), isTrue);
    });
  });

  group('surfaces', () {
    test('light schemes layer white cards on a soft canvas', () {
      final cs = AppTheme.scheme(_brand, Brightness.light);

      expect(cs.isLight, isTrue);
      expect(cs.canvas, cs.surfaceContainerLow);
      expect(cs.card, cs.surfaceContainerLowest);
      expect(cs.recessed, cs.surfaceContainer);
    });

    test('dark schemes raise cards above the surface', () {
      final cs = AppTheme.scheme(_brand, Brightness.dark);

      expect(cs.isLight, isFalse);
      expect(cs.canvas, cs.surface);
      expect(cs.card, cs.surfaceContainer);
      expect(cs.recessed, cs.surfaceContainerHighest);
    });
  });
}
