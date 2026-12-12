import 'dart:async';

import 'package:app_ui/src/motion/app_springs.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_durations.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Staggered entrance, a fade plus a rise, for list content on first build.
class Entrance extends StatefulWidget {
  /// Animates [child] in after a delay that grows with [index].
  const new({
    required this.child,
    super.key,
    this.index = 0,
    this.offset = AppSpacing.lgXl,
  });

  /// The content that enters.
  final Widget child;

  /// Position in the list; later items start later, up to [maxStagger].
  final int index;

  /// Distance the content rises from, in logical pixels.
  final double offset;

  /// Items past this index start together, so long lists don't drag.
  static const maxStagger = 10;

  @override
  State<Entrance> createState() => _EntranceState();
}

class _EntranceState extends State<Entrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: MotionTokens.spatialDefault.duration,
  );
  Timer? _delay;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (Motion.reduced(context)) {
      _controller.value = 1;
      return;
    }
    _delay = Timer(
      AppDurations.staggerStep * widget.index.clamp(0, Entrance.maxStagger),
      _controller.forward,
    );
  }

  @override
  void dispose() {
    _delay?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final rise = MotionTokens.spatialDefault.transform(_controller.value);
        final fade = MotionTokens.effectsDefault.transform(_controller.value);
        return Opacity(
          opacity: fade.clamp(0, 1),
          child: Transform.translate(
            offset: Offset(0, (1 - rise) * widget.offset),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}
