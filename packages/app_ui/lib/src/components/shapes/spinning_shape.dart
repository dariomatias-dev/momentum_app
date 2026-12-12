import 'package:app_ui/src/components/shapes/animated_shape.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/tokens/app_durations.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

/// A decorative shape that rotates slowly and endlessly, and stands still
/// when motion is reduced.
class SpinningShape extends StatefulWidget {
  /// Rotates [shape] once every [period], with [child] on top.
  const new({
    required this.shape,
    required this.color,
    super.key,
    this.size = AppSizes.decorativeShape,
    this.period = AppDurations.shapeRotation,
    this.child,
  });

  /// The shape.
  final MShape shape;

  /// Fill color.
  final Color color;

  /// Width and height.
  final double size;

  /// Time of one full turn.
  final Duration period;

  /// Content on top of the shape, which does not rotate.
  final Widget? child;

  @override
  State<SpinningShape> createState() => _SpinningShapeState();
}

class _SpinningShapeState extends State<SpinningShape>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.period,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduced(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Own layer: rotating it never repaints the surroundings, and the
        // shape is rasterized once and only transformed.
        RepaintBoundary(
          child: RotationTransition(
            turns: _controller,
            child: RepaintBoundary(
              child: AnimatedShape(
                shape: widget.shape,
                color: widget.color,
                size: widget.size,
              ),
            ),
          ),
        ),
        ?widget.child,
      ],
    );
  }
}
