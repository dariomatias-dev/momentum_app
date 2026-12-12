import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_curves.dart';
import 'package:material_ui/material_ui.dart';

/// A number that counts to its new value.
class AnimatedNumber extends StatelessWidget {
  /// Shows [value] followed by [suffix], counting when it changes.
  const new({required this.value, super.key, this.style, this.suffix = ''});

  /// The number to show, rounded to an integer.
  final num value;

  /// Style of the text.
  final TextStyle? style;

  /// Text after the number, such as `%`.
  final String suffix;

  /// Counting takes this many times the slow effects spring, so the digits
  /// stay readable while they change.
  static const durationFactor = 1.6;

  @override
  Widget build(BuildContext context) {
    final spec = Motion.effectsSlow(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: value.toDouble()),
      duration: spec.duration * durationFactor,
      curve: AppCurves.standard,
      builder: (context, current, _) => Text(
        '${current.round()}$suffix',
        style: style,
        // Screen readers announce the final value, not every step.
        semanticsLabel: '${value.round()}$suffix',
      ),
    );
  }
}
