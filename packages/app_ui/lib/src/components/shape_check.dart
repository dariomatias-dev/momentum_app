import 'package:app_ui/src/components/shapes/shape_button.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Checkbox whose outline shape encodes priority.
///
/// Checking it morphs the shape into a filled cookie with a springy check
/// mark; under reduced motion the change is instant.
class ShapeCheck extends StatelessWidget {
  /// A checkbox outlined as [shape] in [color].
  const new({
    required this.checked,
    required this.shape,
    required this.color,
    required this.onChanged,
    super.key,
    this.size = AppSizes.checkbox,
    this.semanticLabel,
  });

  /// Whether the box is checked.
  final bool checked;

  /// Outline shape while unchecked.
  final MShape shape;

  /// Outline color while unchecked.
  final Color color;

  /// Called with the new value on tap.
  final ValueChanged<bool> onChanged;

  /// Width and height of the shape.
  final double size;

  /// Label read by screen readers.
  final String? semanticLabel;

  /// Shape once checked.
  static const MShape checkedShape = MShape.cookie9;

  /// Turn of the checked shape, so its lobes don't line up with the check.
  static const checkedRotation = 0.1;

  /// Width of the unchecked outline.
  static const outlineWidth = 2.2;

  /// Opacity of the unchecked fill.
  static const fillOpacity = 0.12;

  /// Scale while pressed.
  static const pressedScale = 0.86;

  /// Share of the shape the check mark takes.
  static const checkRatio = 0.66;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final spatial = Motion.spatialFast(context);
    return ShapeButton(
      shape: checked ? checkedShape : shape,
      rotation: checked ? checkedRotation : 0,
      color: checked ? cs.primary : color.withValues(alpha: fillOpacity),
      side: checked
          ? BorderSide.none
          : BorderSide(color: color, width: outlineWidth),
      size: size,
      pressedScale: pressedScale,
      stateLayerColor: checked ? cs.onPrimary : color,
      semanticLabel: semanticLabel,
      checked: checked,
      onTap: () => onChanged(!checked),
      child: AnimatedScale(
        scale: checked ? 1 : 0,
        duration: spatial.duration,
        curve: spatial.curve,
        child: Icon(
          Icons.check_rounded,
          size: size * checkRatio,
          color: cs.onPrimary,
        ),
      ),
    );
  }
}
