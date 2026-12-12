import 'package:app_ui/app_ui.dart';
import 'package:flutter/animation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('spacing follows the scale the components use', () {
    expect(
      [
        AppSpacing.xxs,
        AppSpacing.xxsPlus,
        AppSpacing.xs,
        AppSpacing.xsPlus,
        AppSpacing.sm,
        AppSpacing.smPlus,
        AppSpacing.smMd,
        AppSpacing.field,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.lgXl,
        AppSpacing.lgXlPlus,
        AppSpacing.xl,
        AppSpacing.xxl,
      ],
      [2, 3, 4, 6, 8, 10, 12, 14, 16, 20, 24, 28, 32, 40],
    );
  });

  test('radius follows the Material 3 Expressive corner scale', () {
    expect(
      [
        AppRadius.none,
        AppRadius.extraSmall,
        AppRadius.small,
        AppRadius.medium,
        AppRadius.large,
        AppRadius.largeIncreased,
        AppRadius.extraLarge,
        AppRadius.extraLargeIncreased,
        AppRadius.extraExtraLarge,
        AppRadius.full,
      ],
      [0, 4, 8, 12, 16, 20, 28, 32, 48, 999],
    );
    expect(AppRadius.inner, AppRadius.extraSmall);
  });

  test('sizes cover icons and glyphs', () {
    expect(
      [
        AppSizes.iconXs,
        AppSizes.iconSm,
        AppSizes.iconMd,
        AppSizes.iconLg,
        AppSizes.iconXl,
      ],
      [15, 16, 18, 20, 28],
    );
    expect(
      [
        AppSizes.glyphSm,
        AppSizes.glyphMd,
        AppSizes.glyphLg,
        AppSizes.glyphXl,
        AppSizes.glyphXxl,
        AppSizes.heroGlyphSmall,
        AppSizes.heroGlyphLarge,
      ],
      [40, 56, 64, 72, 96, 132, 220],
    );
    expect(AppSizes.iconXxs, 14);
    expect(AppSizes.checkbox, 28);
    expect(AppSizes.badge, 32);
    expect(AppSizes.minTouchTarget, 48);
    expect(AppSizes.avatar, 48);
    expect(AppSizes.decorativeShape, 200);
    expect(AppSizes.buttonMinWidth, 64);
    expect(AppSizes.buttonMinHeight, 44);
    expect(AppSizes.searchBarMinHeight, 52);
    expect(AppSizes.navigationBarHeight, 80);
    expect(AppSizes.dragHandleWidth, 36);
    expect(AppSizes.dragHandleHeight, 4);
  });

  test('durations', () {
    expect(AppDurations.staggerStep, const Duration(milliseconds: 35));
    expect(AppDurations.press, const Duration(milliseconds: 60));
    expect(AppDurations.reduced, const Duration(milliseconds: 120));
    expect(AppDurations.release, const Duration(milliseconds: 220));
    expect(AppDurations.standard, const Duration(milliseconds: 320));
    expect(AppDurations.morphStep, const Duration(milliseconds: 650));
    expect(AppDurations.burst, const Duration(milliseconds: 650));
    expect(AppDurations.chartEntrance, const Duration(milliseconds: 1100));
    expect(AppDurations.loop, const Duration(milliseconds: 1600));
    expect(AppDurations.toastShort, const Duration(milliseconds: 2500));
    expect(AppDurations.toastLong, const Duration(seconds: 4));
    expect(AppDurations.shapeRotation, const Duration(seconds: 24));
  });

  test('curves', () {
    expect(AppCurves.standard, Curves.easeOutCubic);
    expect(AppCurves.press, Curves.easeOut);
    expect(AppCurves.exit, Curves.easeIn);
    expect(AppCurves.inOut, Curves.easeInOutCubic);
    expect(AppCurves.linear, Curves.linear);
  });

  test('elevations', () {
    expect(
      [
        AppElevations.none,
        AppElevations.pressed,
        AppElevations.low,
        AppElevations.raised,
        AppElevations.overlay,
      ],
      [0, 1, 2, 3, 6],
    );
  });

  group('breakpoints', () {
    test('thresholds', () {
      expect(AppBreakpoints.medium, 600);
      expect(AppBreakpoints.expanded, 840);
      expect(AppBreakpoints.readable, 720);
      expect(AppBreakpoints.twoColumns, 880);
      expect(AppBreakpoints.page, 1200);
    });

    test('window class boundaries', () {
      expect(WindowClass.of(0), WindowClass.compact);
      expect(WindowClass.of(599.9), WindowClass.compact);
      expect(WindowClass.of(600), WindowClass.medium);
      expect(WindowClass.of(839.9), WindowClass.medium);
      expect(WindowClass.of(840), WindowClass.expanded);
    });

    test('isCompact', () {
      expect(WindowClass.compact.isCompact, isTrue);
      expect(WindowClass.medium.isCompact, isFalse);
      expect(WindowClass.expanded.isCompact, isFalse);
    });
  });
}
