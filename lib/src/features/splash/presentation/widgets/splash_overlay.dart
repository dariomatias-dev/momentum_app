import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/features/splash/presentation/widgets/splash_screen.dart';

/// Covers [child] with the launch screen until the data is read and the
/// reveal is over. With reduced motion there is no launch screen.
class SplashOverlay extends ConsumerStatefulWidget {
  /// Shows [child] behind the launch screen.
  const new({required this.child, super.key});

  /// The app.
  final Widget child;

  @override
  ConsumerState<SplashOverlay> createState() => _SplashOverlayState();
}

class _SplashOverlayState extends ConsumerState<SplashOverlay>
    with SingleTickerProviderStateMixin {
  static const _fromScale = 0.96;

  late final _reveal = AnimationController(
    vsync: this,
    duration: Durations.extralong1,
  );
  late final bool _skipped = MotionScope.reducedOf(context);
  bool _revealed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_skipped || _revealed || _reveal.isAnimating) return;
    unawaited(
      _reveal.forward().then((_) {
        if (mounted) setState(() => _revealed = true);
      }),
    );
  }

  @override
  void dispose() {
    _reveal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_skipped) return widget.child;
    // A failed read also ends the splash: the app shows what it has.
    final data = ref.watch(appDataProvider);
    final done = _revealed && (data.hasValue || data.hasError);

    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        AnimatedSwitcher(
          duration: Durations.long1,
          switchOutCurve: Easing.emphasizedDecelerate,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(
                begin: _fromScale,
                end: 1,
              ).animate(animation),
              child: child,
            ),
          ),
          child: done
              ? const SizedBox.shrink()
              : SplashScreen(animation: _reveal),
        ),
      ],
    );
  }
}
