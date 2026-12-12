import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:material_ui/material_ui.dart';

/// Squishes on press with a spatial spring: tactile feedback for large
/// custom touch targets.
class Pressable extends StatefulWidget {
  /// Makes [child] tappable with a squish to [pressedScale].
  const new({
    required this.child,
    super.key,
    this.onTap,
    this.onLongPress,
    this.pressedScale = defaultPressedScale,
    this.semanticLabel,
  });

  /// The content to press.
  final Widget child;

  /// Called on tap.
  final VoidCallback? onTap;

  /// Called on long press.
  final VoidCallback? onLongPress;

  /// Scale while pressed.
  final double pressedScale;

  /// Label read by screen readers.
  final String? semanticLabel;

  /// Default scale while pressed.
  static const defaultPressedScale = 0.92;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  void _setDown({required bool down}) {
    if (_down != down) setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) {
    final spec = Motion.spatialFast(context);
    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _setDown(down: true),
        onTapUp: (_) => _setDown(down: false),
        onTapCancel: () => _setDown(down: false),
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        child: AnimatedScale(
          scale: _down ? widget.pressedScale : 1,
          duration: spec.duration,
          curve: spec.curve,
          child: widget.child,
        ),
      ),
    );
  }
}
