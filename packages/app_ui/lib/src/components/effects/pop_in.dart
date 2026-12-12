import 'package:app_ui/src/motion/app_springs.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:material_ui/material_ui.dart';

/// Scales its child in with a bouncy spring when first built, such as for the
/// selected navigation icon, so selection feels physical.
class PopIn extends StatefulWidget {
  /// Pops [child] in from the [from] scale.
  const new({required this.child, super.key, this.from = defaultFrom});

  /// The content.
  final Widget child;

  /// Scale it starts at.
  final double from;

  /// Default [from].
  static const defaultFrom = 0.6;

  @override
  State<PopIn> createState() => _PopInState();
}

class _PopInState extends State<PopIn> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: MotionTokens.spatialFast.duration,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduced(context)) {
      _controller.value = 1;
    } else if (_controller.value == 0 && !_controller.isAnimating) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => Transform.scale(
        scale:
            widget.from +
            (1 - widget.from) *
                MotionTokens.spatialFast.transform(_controller.value),
        child: child,
      ),
      child: widget.child,
    );
  }
}
