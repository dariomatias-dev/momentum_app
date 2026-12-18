import 'package:app_ui/src/feedback/haptics.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/shapes/polar_shape_border.dart';
import 'package:app_ui/src/theme/app_surfaces.dart';
import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Fill of a [HeroSurface].
enum HeroTone {
  /// Saturated brand fill, for the single headline card of a screen.
  brand,

  /// Tonal fill, for secondary summaries.
  soft,
}

/// The app's hero surface: a layered brand fill reserved for one headline
/// card per screen.
///
/// Layers, back to front: a diagonal two-stop gradient, a soft sheen in the
/// top left corner, and two oversized shapes bleeding off the edges at very
/// low opacity. All of it is static and isolated in its own layer, so the
/// decoration costs one rasterization, not a repaint per frame.
class HeroSurface extends StatelessWidget {
  /// [child] on a hero fill of [tone].
  const new({
    required this.child,
    super.key,
    this.tone = HeroTone.brand,
    this.padding = const EdgeInsets.all(AppSpacing.lgXl),
    this.primaryShape = MShape.cookie12,
    this.secondaryShape = MShape.clover4,
    this.onTap,
    this.tapHint,
  });

  /// The content.
  final Widget child;

  /// Which fill to use.
  final HeroTone tone;

  /// Space around [child].
  final EdgeInsetsGeometry padding;

  /// Large shape in the top right corner.
  final MShape primaryShape;

  /// Small shape in the bottom left corner.
  final MShape secondaryShape;

  /// Makes the whole surface a button, with its ripple clipped to the
  /// corners.
  final VoidCallback? onTap;

  /// What tapping does, read by screen readers, such as "show pending".
  final String? tapHint;

  /// Content color to use on a hero of [tone].
  static Color foreground(ColorScheme cs, [HeroTone tone = HeroTone.brand]) =>
      switch (tone) {
        HeroTone.brand => cs.isLight ? cs.onPrimary : cs.onPrimaryContainer,
        HeroTone.soft => cs.onSecondaryContainer,
      };

  static const _radius = BorderRadius.all(
    Radius.circular(AppRadius.extraLarge),
  );

  // Tinted ambient shadow that lifts the brand hero off a light canvas.
  static const _shadowOpacity = 0.28;
  static const _shadowBlur = 28.0;
  static const _shadowSpread = -6.0;
  static const _shadowOffset = Offset(0, 14);

  static const _splashOpacity = 0.12;
  static const _highlightOpacity = 0.08;

  // Both gradient stops stay in one color family, nudged in hue and
  // lightness, to avoid the muddy midpoint of mixing unrelated roles.
  static Color _shift(Color color, {double hue = 0, double lightness = 0}) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withHue((hsl.hue + hue) % 360)
        .withLightness((hsl.lightness + lightness).clamp(0.0, 1.0))
        .toColor();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ink = foreground(cs, tone);
    final (start, end) = switch (tone) {
      HeroTone.brand when cs.isLight => (
        _shift(cs.primary, hue: -6, lightness: 0.05),
        _shift(cs.primary, hue: 16, lightness: -0.1),
      ),
      HeroTone.brand => (
        _shift(cs.primaryContainer, hue: -6, lightness: 0.03),
        _shift(cs.primaryContainer, hue: 16, lightness: -0.06),
      ),
      HeroTone.soft => (
        cs.secondaryContainer,
        _shift(cs.secondaryContainer, hue: 14, lightness: -0.04),
      ),
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: _radius,
        boxShadow: cs.isLight && tone == HeroTone.brand
            ? [
                BoxShadow(
                  color: start.withValues(alpha: _shadowOpacity),
                  blurRadius: _shadowBlur,
                  spreadRadius: _shadowSpread,
                  offset: _shadowOffset,
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: _radius,
        child: Stack(
          children: [
            Positioned.fill(
              child: RepaintBoundary(
                child: _Backdrop(
                  start: start,
                  end: end,
                  ink: ink,
                  primary: primaryShape,
                  secondary: secondaryShape,
                ),
              ),
            ),
            Padding(padding: padding, child: child),
            if (onTap != null)
              Positioned.fill(
                child: Semantics(
                  button: true,
                  label: tapHint,
                  child: Material(
                    type: MaterialType.transparency,
                    child: InkWell(
                      onTap: () {
                        context.haptic(HapticKind.selection);
                        onTap!();
                      },
                      splashColor: ink.withValues(alpha: _splashOpacity),
                      highlightColor: ink.withValues(alpha: _highlightOpacity),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Backdrop extends StatelessWidget {
  const new({
    required this.start,
    required this.end,
    required this.ink,
    required this.primary,
    required this.secondary,
  });

  final Color start;
  final Color end;
  final Color ink;
  final MShape primary;
  final MShape secondary;

  static const _sheenOpacity = 0.14;
  static const _primaryOpacity = 0.09;
  static const _secondaryOpacity = 0.06;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [start, end],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Sheen: light, whatever the fill, as if lit from the top left.
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-0.9, -1.1),
                  radius: 1.1,
                  colors: [
                    Colors.white.withValues(alpha: _sheenOpacity),
                    Colors.white.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: -64,
            top: -72,
            child: _Glyph(
              shape: primary,
              color: ink.withValues(alpha: _primaryOpacity),
              size: AppSizes.heroGlyphLarge,
              rotation: 0.15,
            ),
          ),
          Positioned(
            left: -40,
            bottom: -56,
            child: _Glyph(
              shape: secondary,
              color: ink.withValues(alpha: _secondaryOpacity),
              size: AppSizes.heroGlyphSmall,
              rotation: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _Glyph extends StatelessWidget {
  const new({
    required this.shape,
    required this.color,
    required this.size,
    required this.rotation,
  });

  final MShape shape;
  final Color color;
  final double size;
  final double rotation;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: DecoratedBox(
      decoration: ShapeDecoration(
        color: color,
        shape: PolarShapeBorder(shape, rotation: rotation),
      ),
    ),
  );
}
