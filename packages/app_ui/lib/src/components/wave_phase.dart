import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_durations.dart';
import 'package:flutter/widgets.dart';

/// Drives the crawling wave of a wavy progress indicator.
///
/// The wave only moves while there is a partial active track to show, so an
/// indicator at 0% or 100%, or under reduced motion, schedules no frames.
mixin WavePhase<T extends StatefulWidget>
    on State<T>, SingleTickerProviderStateMixin<T> {
  /// Position within one wave cycle, from 0 to 1.
  late final AnimationController phase = AnimationController(
    vsync: this,
    duration: AppDurations.loop,
  );

  /// Current progress, from 0 to 1.
  double get waveValue;

  void _syncPhase() {
    final value = waveValue;
    final active = !Motion.reduced(context) && value > 0 && value < 1;
    if (!active) {
      phase.stop();
    } else if (!phase.isAnimating) {
      phase.repeat();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncPhase();
  }

  @override
  void didUpdateWidget(T oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncPhase();
  }

  @override
  void dispose() {
    phase.dispose();
    super.dispose();
  }
}
