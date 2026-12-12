import 'package:app_ui/src/components/shapes/shape_button.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Single choice among colors or shapes.
///
/// Selection morphs the swatch into a cookie and shows a check, so the state
/// never depends on color alone.
class SwatchButton extends StatelessWidget {
  /// A [color] swatch announced as [label].
  const new({
    required this.color,
    required this.onColor,
    required this.selected,
    required this.onTap,
    required this.label,
    super.key,
    this.shape,
    this.caption,
    this.size = AppSizes.minTouchTarget,
  });

  /// Fill color.
  final Color color;

  /// Color of the check and the pressed state on top of [color].
  final Color onColor;

  /// Whether this is the current choice.
  final bool selected;

  /// Called on tap.
  final VoidCallback onTap;

  /// Accessible name, such as "Blue color".
  final String label;

  /// Fixed shape, for shape pickers. The check is then omitted, since the
  /// selected shape is already shown filled.
  final MShape? shape;

  /// Visible name under the swatch.
  final String? caption;

  /// Width and height of the swatch.
  final double size;

  /// Turn of the selected cookie, so its lobes don't line up with the check.
  static const selectedRotation = 0.1;

  @override
  Widget build(BuildContext context) {
    final spec = Motion.spatialFast(context);
    final swatch = ShapeButton(
      shape: shape ?? (selected ? MShape.cookie9 : MShape.circle),
      rotation: selected && shape == null ? selectedRotation : 0,
      color: color,
      size: size,
      hitSize: size,
      stateLayerColor: onColor,
      onTap: onTap,
      child: shape != null
          ? null
          : AnimatedScale(
              scale: selected ? 1 : 0,
              duration: spec.duration,
              curve: spec.curve,
              child: Icon(Icons.check_rounded, color: onColor),
            ),
    );
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: caption == null
          ? swatch
          : GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
              child: SizedBox(
                width: size + AppSpacing.sm,
                child: Column(
                  children: [
                    swatch,
                    const SizedBox(height: AppSpacing.xsPlus),
                    Text(
                      caption!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
