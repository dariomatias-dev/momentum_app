import 'dart:math' as math;

import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/shapes/polar_shape_border.dart';
import 'package:material_ui/material_ui.dart';

/// A container whose shape, color, size and rotation morph with springs.
class AnimatedShape extends StatelessWidget {
  /// Draws [shape] in [color], morphing whenever either changes.
  const new({
    required this.shape,
    required this.color,
    super.key,
    this.size,
    this.rotation = 0,
    this.side = BorderSide.none,
    this.child,
    this.spatial = true,
  });

  /// The current shape.
  final MShape shape;

  /// Fill color.
  final Color color;

  /// Width and height; fills the parent when null.
  final double? size;

  /// Rotation in turns, where 1 is a full turn.
  final double rotation;

  /// Outline of the shape.
  final BorderSide side;

  /// Content centered in the shape.
  final Widget? child;

  /// Whether to morph with a bouncy spatial spring rather than a calm
  /// effects spring.
  final bool spatial;

  @override
  Widget build(BuildContext context) {
    final spec = spatial ? Motion.spatial(context) : Motion.effects(context);
    return AnimatedContainer(
      duration: spec.duration,
      curve: spec.curve,
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: ShapeDecoration(
        color: color,
        shape: PolarShapeBorder(
          shape,
          rotation: rotation * 2 * math.pi,
          side: side,
        ),
      ),
      child: child,
    );
  }
}
