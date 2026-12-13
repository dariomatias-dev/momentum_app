import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/shapes/polar_shape_border.dart';
import 'package:material_ui/material_ui.dart';

/// The app mark: a check inside a scalloped shape.
class AppLogo extends StatelessWidget {
  /// The mark at [size], announced as [semanticsLabel].
  const new({
    required this.semanticsLabel,
    super.key,
    this.size = defaultSize,
    this.progress = 1,
    this.color,
  });

  /// Name read by screen readers.
  final String semanticsLabel;

  /// Width and height.
  final double size;

  /// How much of the check is drawn, from 0 to 1.
  final double progress;

  /// Fill of the shape; defaults to the primary color.
  final Color? color;

  /// Default [size].
  static const defaultSize = 48.0;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Semantics(
      label: semanticsLabel,
      image: true,
      child: SizedBox.square(
        dimension: size,
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: color ?? cs.primary,
            shape: PolarShapeBorder(MShape.cookie9),
          ),
          child: CustomPaint(painter: _CheckPainter(progress, cs.onPrimary)),
        ),
      ),
    );
  }
}

class _CheckPainter extends CustomPainter {
  const new(this.progress, this.color);

  final double progress;
  final Color color;

  // The check is drawn on a square grid of this side, so it scales with the
  // mark.
  static const _grid = 53.0;
  static const _strokeShare = 0.12;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final unit = size.width / _grid;
    final path = Path()
      ..moveTo(15 * unit, 27 * unit)
      ..lineTo(23 * unit, 35 * unit)
      ..lineTo(38 * unit, 19 * unit);
    final metric = path.computeMetrics().first;
    canvas.drawPath(
      metric.extractPath(0, metric.length * progress.clamp(0, 1)),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.width * _strokeShare
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_CheckPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}
