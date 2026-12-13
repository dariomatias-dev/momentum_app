import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// The launch screen: it carries on from the native splash, with the mark in
/// the middle, and reveals the name while the data is read.
class SplashScreen extends StatelessWidget {
  /// The launch screen as revealed so far by [animation].
  const new({required this.animation, super.key});

  /// Goes from 0 to 1 once.
  final Animation<double> animation;

  /// Size of the mark.
  static const double markSize = AppSizes.glyphXxl;

  static const _turn = -0.35;
  static const _startScale = 0.85;
  static const _nameOffset = 72.0;
  static const _nameRise = 0.4;
  static const _progressBottom = 48.0;
  static const double _progressWidth = AppSizes.glyphXl;
  static const _trackOpacity = 0.5;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final mark = CurvedAnimation(
      parent: animation,
      curve: const Interval(0, 0.7),
    ).drive(CurveTween(curve: MotionTokens.spatialFast));
    final check = CurvedAnimation(
      parent: animation,
      curve: const Interval(0.25, 0.75, curve: Easing.emphasizedDecelerate),
    );
    final name = CurvedAnimation(
      parent: animation,
      curve: const Interval(0.4, 1, curve: Easing.emphasizedDecelerate),
    );

    return Scaffold(
      backgroundColor: scheme.canvas,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: AnimatedBuilder(
              animation: animation,
              builder: (context, _) => Transform.rotate(
                angle: (1 - mark.value) * _turn,
                child: Transform.scale(
                  scale: _startScale + (1 - _startScale) * mark.value,
                  child: AppLogo(
                    size: markSize,
                    progress: check.value,
                    semanticsLabel: l10n.appTitle,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: MediaQuery.sizeOf(context).height / 2 + _nameOffset,
            child: FadeTransition(
              opacity: name,
              child: SlideTransition(
                position: Tween(
                  begin: const Offset(0, _nameRise),
                  end: Offset.zero,
                ).animate(name),
                child: Column(
                  children: [
                    Text(
                      l10n.appTitle,
                      textAlign: TextAlign.center,
                      style: text.headlineMedium?.emphasized,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.shellTagline,
                      textAlign: TextAlign.center,
                      style: text.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: _progressBottom + MediaQuery.paddingOf(context).bottom,
            child: FadeTransition(
              opacity: name,
              child: Center(
                child: SizedBox(
                  width: _progressWidth,
                  child: LinearProgressIndicator(
                    minHeight: AppSpacing.xs,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                    backgroundColor: scheme.primaryContainer.withValues(
                      alpha: _trackOpacity,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
