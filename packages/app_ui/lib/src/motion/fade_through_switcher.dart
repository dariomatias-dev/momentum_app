import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_durations.dart';
import 'package:material_ui/material_ui.dart';

/// Material fade-through: incoming content fades and scales in.
///
/// Under reduced motion it only fades, faster.
class FadeThroughSwitcher extends StatelessWidget {
  /// Switches to [child] whenever its key or type changes.
  const new({required this.child, super.key});

  /// The current content.
  final Widget child;

  /// Scale the incoming content starts at.
  static const double enterScale = 0.94;

  /// Share of the transition before the incoming content starts to fade in,
  /// so the outgoing content is gone first.
  static const fadeInStart = 0.35;

  @override
  Widget build(BuildContext context) {
    final reduced = Motion.reduced(context);
    return AnimatedSwitcher(
      duration: reduced ? AppDurations.reduced : AppDurations.standard,
      switchInCurve: Easing.emphasizedDecelerate,
      switchOutCurve: Easing.emphasizedAccelerate,
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.topCenter,
        children: [...previous, ?current],
      ),
      transitionBuilder: (child, animation) {
        final fade = CurvedAnimation(
          parent: animation,
          curve: const Interval(fadeInStart, 1),
        );
        if (reduced) return FadeTransition(opacity: fade, child: child);
        return FadeTransition(
          opacity: fade,
          child: ScaleTransition(
            scale: Tween<double>(begin: enterScale, end: 1).animate(animation),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
