import 'dart:math' as math;

import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/shapes/polar_path_cache.dart';
import 'package:app_ui/src/tokens/app_durations.dart';
import 'package:material_ui/material_ui.dart';

/// Confetti made of the app's own shapes.
///
/// Plays once whenever [play] turns true, not on the first build, so it never
/// fires on launch, and not at all when motion is reduced.
class ShapeConfetti extends StatefulWidget {
  /// Confetti in [colors] over [child] when [play] turns true.
  const new({
    required this.play,
    required this.colors,
    required this.child,
    super.key,
    this.count = defaultCount,
  }) : assert(colors.length > 0, 'Confetti needs at least one color.');

  /// The state being celebrated.
  final bool play;

  /// Colors the pieces take in turn.
  final List<Color> colors;

  /// The content below.
  final Widget child;

  /// Number of pieces.
  final int count;

  /// Default [count].
  static const defaultCount = 36;

  @override
  State<ShapeConfetti> createState() => _ShapeConfettiState();
}

class _Particle {
  new(math.Random random, this.color)
    : shape = _shapes[random.nextInt(_shapes.length)],
      angle = -math.pi / 2 + (random.nextDouble() - 0.5) * math.pi * 1.1,
      speed = 0.55 + random.nextDouble() * 0.75,
      size = 6 + random.nextDouble() * 9,
      spin = (random.nextDouble() - 0.5) * 10,
      delay = random.nextDouble() * 0.12;

  static const List<MShape> _shapes = [
    MShape.cookie4,
    MShape.sunny,
    MShape.circle,
    MShape.clover4,
    MShape.triangle,
    MShape.softSquare,
  ];

  final MShape shape;
  final double angle;
  final double speed;
  final double size;
  final double spin;
  final double delay;
  final Color color;
}

class _ShapeConfettiState extends State<ShapeConfetti>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.loop,
  );
  List<_Particle> _particles = const [];

  @override
  void didUpdateWidget(ShapeConfetti oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.play && !oldWidget.play && !Motion.reduced(context)) {
      final random = math.Random();
      _particles = [
        for (var i = 0; i < widget.count; i++)
          _Particle(random, widget.colors[i % widget.colors.length]),
      ];
      _controller.forward(from: 0);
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
      builder: (context, child) => CustomPaint(
        foregroundPainter: _controller.isAnimating
            ? _ConfettiPainter(_particles, _controller.value)
            : null,
        child: child,
      ),
      child: widget.child,
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  new(this.particles, this.progress);

  final List<_Particle> particles;
  final double progress;

  // Share of its flight after which a piece starts to fade.
  static const _fadeFrom = 0.7;

  @override
  void paint(Canvas canvas, Size size) {
    final origin = Offset(size.width / 2, size.height * 0.75);
    final reach = size.longestSide * 0.9;
    final paint = Paint();
    for (final particle in particles) {
      final time = ((progress - particle.delay) / (1 - particle.delay)).clamp(
        0.0,
        1.0,
      );
      if (time <= 0) continue;
      // Ballistic path: initial speed plus gravity.
      final speed = particle.speed * reach;
      final dx = math.cos(particle.angle) * speed * time;
      final dy =
          math.sin(particle.angle) * speed * time + 0.9 * reach * time * time;
      final position = origin + Offset(dx, dy);
      final alpha = time < _fadeFrom
          ? 1.0
          : 1 - (time - _fadeFrom) / (1 - _fadeFrom);
      paint.color = particle.color.withValues(alpha: alpha.clamp(0.0, 1.0));
      canvas
        ..save()
        ..translate(position.dx, position.dy)
        ..rotate(particle.spin * time)
        ..drawPath(
          polarPath(
            Rect.fromCenter(
              center: Offset.zero,
              width: particle.size,
              height: particle.size,
            ),
            particle.shape.radii,
          ),
          paint,
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
