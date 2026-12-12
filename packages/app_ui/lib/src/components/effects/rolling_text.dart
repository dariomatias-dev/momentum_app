import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_curves.dart';
import 'package:material_ui/material_ui.dart';

/// A number or label that swaps with a vertical slide and fade when it
/// changes.
class RollingText extends StatelessWidget {
  /// Shows [text].
  const new(this.text, {super.key, this.style});

  /// The text.
  final String text;

  /// Style of the text.
  final TextStyle? style;

  /// Distance the text slides, as a share of its height.
  static const slide = 0.6;

  @override
  Widget build(BuildContext context) {
    final spec = Motion.spatial(context);
    return AnimatedSwitcher(
      duration: spec.duration,
      switchInCurve: spec.curve,
      switchOutCurve: AppCurves.exit,
      transitionBuilder: (child, animation) {
        // The new text rises from below while the old one leaves upwards.
        final incoming = child.key == ValueKey(text);
        return ClipRect(
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset(0, incoming ? slide : -slide),
              end: Offset.zero,
            ).animate(animation),
            child: FadeTransition(opacity: animation, child: child),
          ),
        );
      },
      child: Text(text, key: ValueKey(text), style: style),
    );
  }
}
