import 'dart:math' as math;

import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_curves.dart';
import 'package:material_ui/material_ui.dart';

/// Text whose strikethrough is drawn from the start, line by line, and erased
/// in reverse, instead of popping in.
class StrikeText extends StatelessWidget {
  /// [text] in [style], struck while [struck].
  const new(
    this.text, {
    required this.style,
    required this.struck,
    required this.lineColor,
    super.key,
    this.maxLines = 2,
  });

  /// The text.
  final String text;

  /// Style of the text; changes to it animate too.
  final TextStyle style;

  /// Whether the text is struck through.
  final bool struck;

  /// Color of the line.
  final Color lineColor;

  /// Lines before the text is truncated.
  final int maxLines;

  /// The line is drawn over this many times the slow effects spring.
  static const durationFactor = 1.4;

  @override
  Widget build(BuildContext context) {
    final spec = Motion.effectsSlow(context);
    final direction = Directionality.of(context);
    final scaler = MediaQuery.textScalerOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: struck ? 1 : 0),
      duration: spec.duration * durationFactor,
      curve: AppCurves.inOut,
      builder: (context, progress, child) => CustomPaint(
        foregroundPainter: progress == 0
            ? null
            : _StrikePainter(
                text: text,
                style: style,
                maxLines: maxLines,
                progress: progress,
                color: lineColor,
                direction: direction,
                scaler: scaler,
              ),
        child: child,
      ),
      child: AnimatedDefaultTextStyle(
        duration: spec.duration,
        curve: spec.curve,
        style: style,
        child: Text(text, maxLines: maxLines, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}

class _StrikePainter extends CustomPainter {
  new({
    required this.text,
    required this.style,
    required this.maxLines,
    required this.progress,
    required this.color,
    required this.direction,
    required this.scaler,
  });

  final String text;
  final TextStyle style;
  final int maxLines;
  final double progress;
  final Color color;
  final TextDirection direction;
  final TextScaler scaler;

  static const _width = 1.6;

  // Height of the line above the baseline, as a share of the ascent, which
  // crosses the middle of lowercase letters.
  static const _ascentShare = 0.32;

  @override
  void paint(Canvas canvas, Size size) {
    // Lays the text out again to know where each line sits.
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: direction,
      maxLines: maxLines,
      ellipsis: '…',
      textScaler: scaler,
    )..layout(maxWidth: size.width);
    final lines = painter.computeLineMetrics();
    var remaining =
        lines.fold<double>(0, (sum, line) => sum + line.width) * progress;
    final paint = Paint()
      ..color = color
      ..strokeWidth = _width
      ..strokeCap = StrokeCap.round;
    final leftToRight = direction == TextDirection.ltr;
    for (final line in lines) {
      if (remaining <= 0) break;
      final width = math.min(remaining, line.width);
      final y = line.baseline - line.ascent * _ascentShare;
      final from = leftToRight ? line.left : line.left + line.width;
      final to = leftToRight ? from + width : from - width;
      canvas.drawLine(Offset(from, y), Offset(to, y), paint);
      remaining -= width;
    }
    painter.dispose();
  }

  @override
  bool shouldRepaint(_StrikePainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.text != text ||
      oldDelegate.style != style ||
      oldDelegate.color != color ||
      oldDelegate.maxLines != maxLines ||
      oldDelegate.direction != direction ||
      oldDelegate.scaler != scaler;
}
