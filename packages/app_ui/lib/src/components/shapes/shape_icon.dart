import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/shapes/polar_shape_border.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

/// A static shape with an icon, for habit avatars and pickers.
class ShapeIcon extends StatelessWidget {
  /// [icon] centered on [shape].
  const new({
    required this.shape,
    required this.color,
    required this.icon,
    required this.iconColor,
    super.key,
    this.size = AppSizes.avatar,
    this.iconSize,
  });

  /// The shape.
  final MShape shape;

  /// Fill color.
  final Color color;

  /// The icon.
  final IconData icon;

  /// Color of the icon.
  final Color iconColor;

  /// Width and height.
  final double size;

  /// Size of the icon; defaults to [iconRatio] of [size].
  final double? iconSize;

  /// Share of the shape the icon takes by default, so it clears the lobes of
  /// any shape.
  static const iconRatio = 0.46;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: color,
          shape: PolarShapeBorder(shape),
        ),
        child: Icon(icon, color: iconColor, size: iconSize ?? size * iconRatio),
      ),
    );
  }
}
