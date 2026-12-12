import 'dart:math' as math;

import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_curves.dart';
import 'package:app_ui/src/tokens/app_durations.dart';
import 'package:material_ui/material_ui.dart';

/// Plays a one-shot burst, an expanding ring and radiating dots, around its
/// child whenever [active] turns true.
///
/// It paints outside the child's bounds, so it never affects layout, and does
/// nothing when motion is reduced.
class BurstOnActivate extends StatefulWidget {
  /// Bursts in [color] around [child] when [active] turns true.
  const new({
    required this.active,
    required this.color,
    required this.child,
    super.key,
    this.dots = defaultDots,
    this.spread = 1,
  });

  /// The state being celebrated.
  final bool active;

  /// Color of the ring and dots.
  final Color color;

  /// The content in the middle.
  final Widget child;

  /// Number of radiating dots.
  final int dots;

  /// Relative reach of the burst; 1 goes about 70% beyond the child's radius.
  final double spread;

  /// Default [dots].
  static const defaultDots = 8;

  @override
  State<BurstOnActivate> createState() => _BurstOnActivateState();
}

class _BurstOnActivateState extends State<BurstOnActivate>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.burst,
  );

  @override
  void didUpdateWidget(BurstOnActivate oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !oldWidget.active && !Motion.reduced(context)) {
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
            ? _BurstPainter(
                progress: _controller.value,
                color: widget.color,
                dots: widget.dots,
                spread: widget.spread,
              )
            : null,
        child: child,
      ),
      child: widget.child,
    );
  }
}

class _BurstPainter extends CustomPainter {
  new({
    required this.progress,
    required this.color,
    required this.dots,
    required this.spread,
  });

  final double progress;
  final Color color;
  final int dots;
  final double spread;

  // Every other dot is turned and pulled in, so the burst looks scattered.
  static const _oddTurn = 0.2;
  static const _oddReach = 0.85;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;
    final ease = AppCurves.standard.transform(progress);
    final fade = 1 - AppCurves.exit.transform(progress);

    canvas.drawCircle(
      center,
      radius * (0.9 + 0.55 * spread * ease),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(0.5, radius * 0.18 * (1 - ease))
        ..color = color.withValues(alpha: 0.5 * fade),
    );

    final dot = Paint()..color = color.withValues(alpha: fade);
    for (var i = 0; i < dots; i++) {
      final angle =
          i / dots * 2 * math.pi - math.pi / 2 + (i.isEven ? 0 : _oddTurn);
      final distance =
          radius * (1 + 0.75 * spread * ease) * (i.isEven ? 1 : _oddReach);
      canvas.drawCircle(
        center + Offset(math.cos(angle), math.sin(angle)) * distance,
        radius * 0.11 * (1 - ease * 0.7),
        dot,
      );
    }
  }

  @override
  bool shouldRepaint(_BurstPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.color != color ||
      oldDelegate.dots != dots ||
      oldDelegate.spread != spread;
}
