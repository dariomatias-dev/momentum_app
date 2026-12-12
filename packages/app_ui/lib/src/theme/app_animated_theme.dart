import 'package:material_ui/material_ui.dart';

/// Animates between themes like [AnimatedTheme], but never interpolates
/// component themes built from state-dependent values.
///
/// `ThemeData.lerp` turns `WidgetStateColor` and `WidgetStateOutlinedBorder`
/// into plain values mid-transition, so chips lose their selected shape and
/// label color and the app bar loses its scrolled-under color. Those themes
/// switch straight to the target while colors elsewhere blend.
///
/// Use with `MaterialApp(themeAnimationDuration: Duration.zero)`, wrapping the
/// app in `builder`.
class AppAnimatedTheme extends ImplicitlyAnimatedWidget {
  /// Animates to [data] over [duration] whenever it changes.
  const new({
    required this.data,
    required this.child,
    super.key,
    super.duration = Durations.medium1,
    super.curve = Easing.standard,
  });

  /// The theme to show, animated to when it changes.
  final ThemeData data;

  /// The subtree the theme applies to.
  final Widget child;

  @override
  AnimatedWidgetBaseState<AppAnimatedTheme> createState() =>
      _AppAnimatedThemeState();
}

class _AppAnimatedThemeState extends AnimatedWidgetBaseState<AppAnimatedTheme> {
  StableThemeTween? _data;

  @override
  void forEachTween(TweenVisitor<dynamic> visitor) {
    _data = visitor(
      _data,
      widget.data,
      (value) => StableThemeTween(begin: value as ThemeData),
    ) as StableThemeTween?;
  }

  @override
  Widget build(BuildContext context) =>
      Theme(data: _data!.evaluate(animation), child: widget.child);
}

/// Tween between themes that keeps the target's chip and app bar themes
/// throughout, since those hold state-dependent values a lerp would flatten.
@visibleForTesting
class StableThemeTween extends Tween<ThemeData> {
  /// Creates a tween starting at [begin].
  new({super.begin, super.end});

  @override
  ThemeData lerp(double t) {
    final target = end!;
    if (t >= 1) return target;
    return ThemeData.lerp(
      begin!,
      target,
      t,
    ).copyWith(chipTheme: target.chipTheme, appBarTheme: target.appBarTheme);
  }
}
