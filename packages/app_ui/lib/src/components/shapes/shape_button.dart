import 'dart:math' as math;

import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/shapes/polar_shape_border.dart';
import 'package:app_ui/src/tokens/app_curves.dart';
import 'package:app_ui/src/tokens/app_durations.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

/// A morphing shape that is its own button.
///
/// Press feedback, a state layer plus a slight squish, lives inside the shape
/// and is clipped by its current, mid-animation outline, so it always matches
/// what is on screen, unlike an ink splash with its own fixed radius. The
/// touch target is at least [hitSize] square.
class ShapeButton extends StatefulWidget {
  /// A [size] button shaped as [shape] that calls [onTap].
  const new({
    required this.shape,
    required this.color,
    required this.size,
    required this.onTap,
    super.key,
    this.rotation = 0,
    this.side = BorderSide.none,
    this.child,
    this.stateLayerColor,
    this.hitSize = AppSizes.minTouchTarget,
    this.pressedScale = defaultPressedScale,
    this.semanticLabel,
    this.selected,
    this.checked,
  });

  /// The current shape.
  final MShape shape;

  /// Fill color.
  final Color color;

  /// Width and height of the shape.
  final double size;

  /// Called on tap.
  final VoidCallback onTap;

  /// Rotation in turns, where 1 is a full turn.
  final double rotation;

  /// Outline of the shape.
  final BorderSide side;

  /// Content centered in the shape.
  final Widget? child;

  /// Color of the pressed overlay; defaults to the theme's `onSurface`.
  final Color? stateLayerColor;

  /// Minimum width and height of the touch target.
  final double hitSize;

  /// Scale while pressed.
  final double pressedScale;

  /// Label read by screen readers.
  final String? semanticLabel;

  /// Selection state announced by screen readers.
  final bool? selected;

  /// Checked state announced by screen readers.
  final bool? checked;

  /// Default scale while pressed.
  static const defaultPressedScale = 0.9;

  /// Opacity of the overlay while pressed.
  static const stateLayerOpacity = 0.14;

  @override
  State<ShapeButton> createState() => _ShapeButtonState();
}

class _ShapeButtonState extends State<ShapeButton> {
  bool _pressed = false;

  void _setPressed({required bool pressed}) {
    if (_pressed != pressed) setState(() => _pressed = pressed);
  }

  @override
  Widget build(BuildContext context) {
    final spatial = Motion.spatial(context);
    final fast = Motion.spatialFast(context);
    final layer =
        widget.stateLayerColor ?? Theme.of(context).colorScheme.onSurface;
    final hit = math.max(widget.size, widget.hitSize);

    return Semantics(
      button: true,
      selected: widget.selected,
      checked: widget.checked,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _setPressed(pressed: true),
        onTapUp: (_) => _setPressed(pressed: false),
        onTapCancel: () => _setPressed(pressed: false),
        onTap: widget.onTap,
        child: SizedBox.square(
          dimension: hit,
          child: Center(
            child: AnimatedScale(
              scale: _pressed ? widget.pressedScale : 1,
              duration: fast.duration,
              curve: fast.curve,
              child: AnimatedContainer(
                duration: spatial.duration,
                curve: spatial.curve,
                width: widget.size,
                height: widget.size,
                clipBehavior: Clip.antiAlias,
                decoration: ShapeDecoration(
                  color: widget.color,
                  shape: PolarShapeBorder(
                    widget.shape,
                    rotation: widget.rotation * 2 * math.pi,
                    side: widget.side,
                  ),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: AnimatedOpacity(
                        opacity: _pressed ? ShapeButton.stateLayerOpacity : 0,
                        // Appears almost at once, fades out gently.
                        duration: _pressed
                            ? AppDurations.press
                            : AppDurations.release,
                        curve: AppCurves.press,
                        child: ColoredBox(color: layer),
                      ),
                    ),
                    ?widget.child,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
