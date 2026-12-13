import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';

/// The ring around a counted habit, filled with the share of its goal.
class HabitCounter extends StatelessWidget {
  /// A ring around [child].
  const new({
    required this.share,
    required this.size,
    required this.color,
    required this.child,
    super.key,
  });

  /// From 0 to 1.
  final double share;

  /// Size of [child].
  final double size;

  /// Color of the ring.
  final Color color;

  /// What the ring goes around.
  final Widget child;

  static const _stroke = 3.0;

  @override
  Widget build(BuildContext context) {
    final spec = Motion.spatial(context);
    return Stack(
      alignment: Alignment.center,
      children: [
        child,
        SizedBox.square(
          dimension: size + AppSpacing.sm,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: share),
            duration: spec.duration,
            curve: spec.curve,
            builder: (context, value, _) => CircularProgressIndicator(
              value: value,
              strokeWidth: _stroke,
              strokeCap: StrokeCap.round,
              color: color,
              backgroundColor: Colors.transparent,
            ),
          ),
        ),
      ],
    );
  }
}
