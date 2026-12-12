import 'dart:math' as math;

import 'package:app_ui/src/components/wave_phase.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:material_ui/material_ui.dart';

/// Linear progress with a wavy active track, a gap, a flat inactive track
/// and a stop indicator. Value changes animate with a spring.
class WavyLinearProgress extends StatefulWidget {
  /// Progress at [value], from 0 to 1.
  const new({
    required this.value,
    super.key,
    this.color,
    this.trackColor,
    this.height = defaultHeight,
    this.strokeWidth = defaultStrokeWidth,
    this.wavelength = defaultWavelength,
    this.semanticsLabel,
  });

  /// Progress, from 0 to 1.
  final double value;

  /// Active track; defaults to the primary color.
  final Color? color;

  /// Inactive track; defaults to the secondary container color.
  final Color? trackColor;

  /// Height, which the wave fills.
  final double height;

  /// Thickness of both tracks.
  final double strokeWidth;

  /// Length of one wave.
  final double wavelength;

  /// What is being measured, read by screen readers before the percentage.
  final String? semanticsLabel;

  /// Default [height].
  static const defaultHeight = 14.0;

  /// Default [strokeWidth].
  static const defaultStrokeWidth = 5.0;

  /// Default [wavelength].
  static const defaultWavelength = 26.0;

  @override
  State<WavyLinearProgress> createState() => _WavyLinearProgressState();
}

class _WavyLinearProgressState extends State<WavyLinearProgress>
    with SingleTickerProviderStateMixin, WavePhase {
  @override
  double get waveValue => widget.value;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final spec = Motion.spatialSlow(context);
    final value = widget.value.clamp(0.0, 1.0);
    return Semantics(
      label: widget.semanticsLabel,
      value: '${(value * 100).round()}%',
      child: SizedBox(
        height: widget.height,
        width: double.infinity,
        child: RepaintBoundary(
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: value),
            duration: spec.duration,
            curve: spec.curve,
            builder: (context, shown, _) => AnimatedBuilder(
              animation: phase,
              builder: (context, _) => CustomPaint(
                painter: _LinearWavePainter(
                  value: shown,
                  phase: phase.value,
                  color: widget.color ?? cs.primary,
                  track: widget.trackColor ?? cs.secondaryContainer,
                  stroke: widget.strokeWidth,
                  wavelength: widget.wavelength,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LinearWavePainter extends CustomPainter {
  new({
    required this.value,
    required this.phase,
    required this.color,
    required this.track,
    required this.stroke,
    required this.wavelength,
  });

  final double value;
  final double phase;
  final Color color;
  final Color track;
  final double stroke;
  final double wavelength;

  // Gap between the two tracks, in stroke widths.
  static const _gapStrokes = 1.5;

  // Radius of the stop indicator, as a divisor of the stroke width.
  static const _stopDivisor = 2.6;

  // Distance between path points, and over which the wave fades in.
  static const _step = 1.5;
  static const _taper = 10.0;

  @override
  void paint(Canvas canvas, Size size) {
    // A spring may overshoot the ends.
    final shown = value.clamp(0.0, 1.0);
    final centerY = size.height / 2;
    final amplitude = (size.height - stroke) / 2;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    final left = stroke / 2;
    final right = size.width - stroke / 2;
    final end = left + (right - left) * shown;

    if (shown < 1) {
      final trackStart = shown > 0 ? end + stroke * _gapStrokes : left;
      if (trackStart < right) {
        canvas.drawLine(
          Offset(trackStart, centerY),
          Offset(right, centerY),
          paint..color = track,
        );
      }
      canvas.drawCircle(
        Offset(right, centerY),
        stroke / _stopDivisor,
        Paint()..color = color,
      );
    }
    if (shown <= 0) return;

    final path = Path()..moveTo(left, centerY);
    for (var x = left; x <= end; x += _step) {
      final edge = math.min(1, math.min(x - left, end - x) / _taper);
      final wave = math.sin((x / wavelength - phase) * 2 * math.pi);
      path.lineTo(x, centerY + amplitude * edge * wave);
    }
    canvas.drawPath(path, paint..color = color);
  }

  @override
  bool shouldRepaint(_LinearWavePainter oldDelegate) =>
      oldDelegate.value != value ||
      oldDelegate.phase != phase ||
      oldDelegate.color != color ||
      oldDelegate.track != track ||
      oldDelegate.stroke != stroke ||
      oldDelegate.wavelength != wavelength;
}
