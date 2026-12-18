import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:material_ui/material_ui.dart';

/// Follows the size of [child] with the spatial spring, from the top.
///
/// With motion reduced it gets out of the way: an [AnimatedSize] that takes no
/// time marks itself dirty while being laid out, which Flutter rejects.
class AnimatedResize extends StatelessWidget {
  /// Resizes around [child].
  const new({required this.child, super.key});

  /// What may change size.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final spec = Motion.spatial(context);
    if (spec.duration == Duration.zero) return child;
    return AnimatedSize(
      duration: spec.duration,
      curve: spec.curve,
      alignment: Alignment.topCenter,
      child: child,
    );
  }
}
