import 'package:app_ui/src/theme/app_surfaces.dart';
import 'package:app_ui/src/theme/app_typography.dart';
import 'package:app_ui/src/tokens/app_elevations.dart';
import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Color schemes and the app-wide [ThemeData].
abstract final class AppTheme {
  /// Full Material 3 scheme generated from [seed] in a color [variant],
  /// cached: generating a scheme is the costly part of a theme change, and
  /// settings rebuild often.
  static ColorScheme scheme(
    Color seed,
    Brightness brightness, [
    DynamicSchemeVariant variant = DynamicSchemeVariant.tonalSpot,
  ]) => _schemeCache[(seed.toARGB32(), brightness, variant)] ??=
      ColorScheme.fromSeed(
        seedColor: seed,
        brightness: brightness,
        dynamicSchemeVariant: variant,
      );

  static final Map<(int, Brightness, DynamicSchemeVariant), ColorScheme>
  _schemeCache = {};

  /// Theme for [scheme], cached per scheme instance, so rebuilding the app
  /// for an unrelated setting reuses the same [ThemeData] and skips the
  /// theme animation entirely.
  static ThemeData build(ColorScheme scheme) =>
      _themeCache[scheme] ??= _build(scheme);

  static final Expando<ThemeData> _themeCache = Expando('AppTheme.build');

  /// Theme that keeps [base]'s neutral surfaces and takes only the accent
  /// roles from [accent], such as a habit's own palette. Cached per pair of
  /// scheme instances.
  static ThemeData accented(ColorScheme base, ColorScheme accent) =>
      (_accentCache[base] ??= Expando<ThemeData>())[accent] ??= build(
        base.copyWith(
          primary: accent.primary,
          onPrimary: accent.onPrimary,
          primaryContainer: accent.primaryContainer,
          onPrimaryContainer: accent.onPrimaryContainer,
          secondaryContainer: accent.secondaryContainer,
          onSecondaryContainer: accent.onSecondaryContainer,
          inversePrimary: accent.inversePrimary,
          surfaceTint: accent.surfaceTint,
        ),
      );

  static final _accentCache = Expando<Expando<ThemeData>>('AppTheme.accented');

  /// Tonal scheme for an accent [hue] from 0 to 360, cached. Gives each
  /// habit a palette that sits next to the brand color.
  static ColorScheme hue(double hue, Brightness brightness) =>
      _hueCache[(hue, brightness)] ??= ColorScheme.fromSeed(
        seedColor: HSLColor.fromAHSL(1, hue, 0.65, 0.48).toColor(),
        brightness: brightness,
      );

  static final Map<(double, Brightness), ColorScheme> _hueCache = {};

  static ThemeData _build(ColorScheme cs) {
    final text = AppTypography.textTheme().apply(
      bodyColor: cs.onSurface,
      displayColor: cs.onSurface,
    );

    // Material 3 Expressive buttons morph: round at rest, squarer while
    // pressed.
    WidgetStateProperty<OutlinedBorder> morphingShape([
      double pressed = AppRadius.medium,
    ]) => WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.pressed)
          ? RoundedRectangleBorder(borderRadius: BorderRadius.circular(pressed))
          : const StadiumBorder(),
    );

    const buttonAnimation = Durations.short4;
    final buttonText = WidgetStatePropertyAll(text.labelLarge);
    ButtonStyle buttonStyle() => ButtonStyle(
      shape: morphingShape(),
      animationDuration: buttonAnimation,
      textStyle: buttonText,
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(
          horizontal: AppSpacing.lgXl,
          vertical: AppSpacing.smMd,
        ),
      ),
      minimumSize: const WidgetStatePropertyAll(
        Size(AppSizes.buttonMinWidth, AppSizes.buttonMinHeight),
      ),
    );

    return ThemeData(
      colorScheme: cs,
      brightness: cs.brightness,
      fontFamily: AppTypography.family,
      textTheme: text,
      scaffoldBackgroundColor: cs.canvas,
      canvasColor: cs.canvas,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      appBarTheme: AppBarTheme(
        // Tonal lift once content scrolls underneath, animated by AppBar.
        backgroundColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.scrolledUnder)
              ? (cs.isLight ? cs.surfaceContainer : cs.surfaceContainerHigh)
              : cs.canvas,
        ),
        foregroundColor: cs.onSurface,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: AppElevations.none,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
      ),
      filledButtonTheme: FilledButtonThemeData(style: buttonStyle()),
      elevatedButtonTheme: ElevatedButtonThemeData(style: buttonStyle()),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: buttonStyle().copyWith(
          side: WidgetStatePropertyAll(BorderSide(color: cs.outlineVariant)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          shape: morphingShape(AppRadius.small),
          animationDuration: buttonAnimation,
          textStyle: buttonText,
        ),
      ),
      // Icon buttons can't clip their ink, so they keep one stable shape: a
      // morph would leave the ripple out of step with the outline.
      iconButtonTheme: const IconButtonThemeData(
        style: ButtonStyle(shape: WidgetStatePropertyAll(StadiumBorder())),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: cs.primaryContainer,
        foregroundColor: cs.onPrimaryContainer,
        elevation: AppElevations.low,
        highlightElevation: AppElevations.pressed,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.large),
        ),
        extendedTextStyle: text.titleSmall,
      ),
      cardTheme: CardThemeData(
        elevation: AppElevations.none,
        margin: EdgeInsets.zero,
        color: cs.card,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.largeIncreased),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.small)),
        ),
        color: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return states.contains(WidgetState.selected)
                ? cs.onSurface.withValues(alpha: 0.12)
                : Colors.transparent;
          }
          return states.contains(WidgetState.selected) ? cs.primary : cs.card;
        }),
        labelStyle: text.labelLarge!.copyWith(
          color: WidgetStateColor.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return cs.onSurface.withValues(alpha: 0.38);
            }
            return states.contains(WidgetState.selected)
                ? cs.onPrimary
                : cs.onSurfaceVariant;
          }),
        ),
        iconTheme: IconThemeData(size: AppSizes.iconMd, color: cs.primary),
        side: WidgetStateBorderSide.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? BorderSide.none
              : BorderSide(color: cs.outlineVariant),
        ),
        elevation: AppElevations.none,
        pressElevation: AppElevations.none,
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.smPlus,
          vertical: AppSpacing.sm,
        ),
        labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: AppSizes.navigationBarHeight,
        elevation: AppElevations.none,
        backgroundColor: cs.surfaceContainer,
        indicatorColor: cs.secondaryContainer,
        indicatorShape: const StadiumBorder(),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? cs.onSecondaryContainer
                : cs.onSurfaceVariant,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? text.labelMedium!.copyWith(
                  color: cs.onSurface,
                  fontWeight: FontWeight.w700,
                )
              : text.labelMedium!.copyWith(color: cs.onSurfaceVariant),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: cs.canvas,
        indicatorColor: cs.secondaryContainer,
        indicatorShape: const StadiumBorder(),
        labelType: NavigationRailLabelType.all,
        selectedLabelTextStyle: text.labelMedium!.copyWith(
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelTextStyle: text.labelMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cs.card,
        modalBackgroundColor: cs.card,
        showDragHandle: true,
        dragHandleColor: cs.outlineVariant,
        dragHandleSize: const Size(
          AppSizes.dragHandleWidth,
          AppSizes.dragHandleHeight,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.extraLarge),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cs.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.extraLarge),
        ),
        titleTextStyle: text.headlineSmall,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: cs.inverseSurface,
        contentTextStyle: text.bodyMedium!.copyWith(color: cs.onInverseSurface),
        actionTextColor: cs.inversePrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.extraSmall),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: cs.recessed,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.field,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: BorderSide(color: cs.primary, width: 2),
        ),
      ),
      searchBarTheme: SearchBarThemeData(
        elevation: const WidgetStatePropertyAll(AppElevations.none),
        backgroundColor: WidgetStatePropertyAll(cs.card),
        hintStyle: WidgetStatePropertyAll(
          text.bodyLarge!.copyWith(color: cs.onSurfaceVariant),
        ),
        constraints: const BoxConstraints(
          minHeight: AppSizes.searchBarMinHeight,
        ),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: AppSpacing.smMd),
        ),
      ),
      // Opt into the 2024+ Material 3 indicator and slider visuals, with gaps
      // and stop dots.
      // ignore: deprecated_member_use
      progressIndicatorTheme: const ProgressIndicatorThemeData(year2023: false),
      // Same opt-in for sliders; deprecated only because it is transitional.
      // ignore: deprecated_member_use
      sliderTheme: const SliderThemeData(year2023: false),
      switchTheme: SwitchThemeData(
        thumbIcon: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? const Icon(Icons.check_rounded)
              : null,
        ),
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        minVerticalPadding: AppSpacing.smMd,
        iconColor: cs.onSurfaceVariant,
        titleTextStyle: text.bodyLarge!.copyWith(fontWeight: FontWeight.w500),
        subtitleTextStyle: text.bodyMedium!.copyWith(
          color: cs.onSurfaceVariant,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: cs.outlineVariant.withValues(alpha: 0.6),
        space: 1,
        thickness: 1,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: cs.inverseSurface,
          borderRadius: BorderRadius.circular(AppRadius.extraSmall),
        ),
        textStyle: text.bodySmall!.copyWith(color: cs.onInverseSurface),
      ),
    );
  }
}
