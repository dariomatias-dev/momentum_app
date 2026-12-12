import 'dart:math' as math;

import 'package:app_ui/src/motion/app_springs.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/shapes/polar_path_cache.dart';
import 'package:app_ui/src/tokens/app_durations.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Expressive loading indicator: a shape that morphs through
/// [MShape.loadingCycle] while rotating, and holds still when motion is
/// reduced.
class MorphingLoadingIndicator extends StatefulWidget {
  /// A [size] indicator in [color], announced as [semanticLabel].
  const new({
    super.key,
    this.size = AppSizes.minTouchTarget,
    this.color,
    this.semanticLabel,
  });

  /// Width and height.
  final double size;

  /// Fill color; defaults to the theme's primary color.
  final Color? color;

  /// Label read by screen readers, such as "Loading".
  final String? semanticLabel;

  @override
  State<MorphingLoadingIndicator> createState() =>
      _MorphingLoadingIndicatorState();
}

class _MorphingLoadingIndicatorState extends State<MorphingLoadingIndicator>
    with SingleTickerProviderStateMixin {
  static const List<MShape> _shapes = MShape.loadingCycle;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.morphStep * _shapes.length,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // A frozen indicator must not keep scheduling frames.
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
    final color = widget.color ?? Theme.of(context).colorScheme.primary;
    return Semantics(
      label: widget.semanticLabel,
      child: SizedBox.square(
        dimension: widget.size,
        child: Motion.reduced(context)
            ? CustomPaint(
                painter: _ShapePainter(MShape.cookie9.radii, 0, color),
              )
            : AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final position = _controller.value * _shapes.length;
                  final step = position.floor();
                  final local = MotionTokens.spatialFast.transform(
                    (position - step).clamp(0, 1),
                  );
                  final radii = lerpRadii(
                    _shapes[step % _shapes.length].radii,
                    _shapes[(step + 1) % _shapes.length].radii,
                    local,
                  );
                  // Each step adds a quarter turn, eased by the same spring.
                  final rotation = (step + local) * math.pi / 2;
                  return CustomPaint(
                    painter: _ShapePainter(radii, rotation, color),
                  );
                },
              ),
      ),
    );
  }
}

class _ShapePainter extends CustomPainter {
  new(this.radii, this.rotation, this.color);

  final List<double> radii;
  final double rotation;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      polarPath(Offset.zero & size, radii, rotation: rotation),
      Paint()
        ..color = color
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(_ShapePainter oldDelegate) =>
      oldDelegate.radii != radii ||
      oldDelegate.rotation != rotation ||
      oldDelegate.color != color;
}
