import 'dart:math' as math;

import 'package:app_ui/src/components/wave_phase.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:material_ui/material_ui.dart';

/// Circular progress with a wavy active track, a gap and a flat inactive
/// track. Value changes animate with a spring.
class WavyCircularProgress extends StatefulWidget {
  /// Progress at [value], from 0 to 1.
  const new({
    required this.value,
    super.key,
    this.size = defaultSize,
    this.strokeWidth = defaultStrokeWidth,
    this.color,
    this.trackColor,
    this.waves = defaultWaves,
    this.amplitude = defaultAmplitude,
    this.child,
    this.semanticsLabel,
  });

  /// Progress, from 0 to 1.
  final double value;

  /// Width and height.
  final double size;

  /// Thickness of both tracks.
  final double strokeWidth;

  /// Active track; defaults to the primary color.
  final Color? color;

  /// Inactive track; defaults to the secondary container color.
  final Color? trackColor;

  /// Number of waves around a full circle.
  final int waves;

  /// Height of a wave.
  final double amplitude;

  /// Content at the center.
  final Widget? child;

  /// What is being measured, read by screen readers before the percentage.
  final String? semanticsLabel;

  /// Default [size].
  static const defaultSize = 200.0;

  /// Default [strokeWidth].
  static const defaultStrokeWidth = 10.0;

  /// Default [waves].
  static const defaultWaves = 12;

  /// Default [amplitude].
  static const defaultAmplitude = 4.0;

  @override
  State<WavyCircularProgress> createState() => _WavyCircularProgressState();
}

class _WavyCircularProgressState extends State<WavyCircularProgress>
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
      child: SizedBox.square(
        dimension: widget.size,
        child: RepaintBoundary(
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: value),
            duration: spec.duration,
            curve: spec.curve,
            builder: (context, shown, child) => AnimatedBuilder(
              animation: phase,
              builder: (context, child) => CustomPaint(
                painter: _CircularWavePainter(
                  value: shown,
                  phase: phase.value,
                  color: widget.color ?? cs.primary,
                  track: widget.trackColor ?? cs.secondaryContainer,
                  stroke: widget.strokeWidth,
                  waves: widget.waves,
                  amplitude: widget.amplitude,
                ),
                child: child,
              ),
              child: child,
            ),
            child: Center(child: widget.child),
          ),
        ),
      ),
    );
  }
}

class _CircularWavePainter extends CustomPainter {
  new({
    required this.value,
    required this.phase,
    required this.color,
    required this.track,
    required this.stroke,
    required this.waves,
    required this.amplitude,
  });

  final double value;
  final double phase;
  final Color color;
  final Color track;
  final double stroke;
  final int waves;
  final double amplitude;

  // Gap between the two tracks, in stroke widths.
  static const _gapStrokes = 1.6;

  // Share of the arc over which the wave fades in at each end.
  static const _taper = 0.15;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - stroke / 2 - amplitude;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    // A spring may overshoot the ends.
    final shown = value.clamp(0.0, 1.0);
    final gap = stroke * _gapStrokes / radius;
    const start = -math.pi / 2;
    final sweep = 2 * math.pi * shown;

    if (shown < 1) {
      final trackStart = start + sweep + (shown > 0 ? gap : 0);
      final trackSweep = 2 * math.pi - sweep - (shown > 0 ? 2 * gap : 0);
      if (trackSweep > 0) {
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: radius),
          trackStart,
          trackSweep,
          false,
          paint..color = track,
        );
      }
    }
    if (shown <= 0) return;

    final path = Path();
    final steps = math.max(8, (sweep * radius / 2).ceil());
    for (var i = 0; i <= steps; i++) {
      final angle = start + sweep * i / steps;
      // Taper the wave at both ends and on short arcs, so the round cap
      // stays attached to the track.
      final edge =
          math.min(1, math.min(i, steps - i) / (steps * _taper + 1)) *
          math.min(1, sweep / math.pi);
      final wave = math.sin(waves * (angle - start) + phase * 2 * math.pi);
      final r = radius + amplitude * edge * wave;
      final point = center + Offset(math.cos(angle), math.sin(angle)) * r;
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    canvas.drawPath(path, paint..color = color);
  }

  @override
  bool shouldRepaint(_CircularWavePainter oldDelegate) =>
      oldDelegate.value != value ||
      oldDelegate.phase != phase ||
      oldDelegate.color != color ||
      oldDelegate.track != track ||
      oldDelegate.stroke != stroke ||
      oldDelegate.waves != waves ||
      oldDelegate.amplitude != amplitude;
}
