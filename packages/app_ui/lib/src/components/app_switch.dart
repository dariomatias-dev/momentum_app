import 'package:app_ui/src/components/shapes/animated_shape.dart';
import 'package:app_ui/src/feedback/haptics.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/theme/app_surfaces.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Expressive switch: a small round thumb when off that slides and morphs
/// into a cookie with a check when on, over a track that fills with the
/// brand color.
class AppSwitch extends StatefulWidget {
  /// A switch showing [value]; disabled when [onChanged] is null.
  const new({required this.value, required this.onChanged, super.key});

  /// Whether the switch is on.
  final bool value;

  /// Called with the new value on tap, or null to disable the switch.
  final ValueChanged<bool>? onChanged;

  /// Width of the track.
  static const trackWidth = 56.0;

  /// Height of the track.
  static const trackHeight = 34.0;

  /// Width of the track outline while off.
  static const trackOutlineWidth = 2.0;

  /// Thumb diameter while off.
  static const thumbOff = 18.0;

  /// Thumb diameter while on.
  static const thumbOn = 24.0;

  /// Thumb diameter while pressed, which also sizes its slot.
  static const thumbPressed = 28.0;

  /// Scale of the thumb slot while pressed.
  static const pressedScale = 0.96;

  /// Turn of the on thumb, so its lobes don't line up with the check.
  static const onRotation = 0.1;

  /// Opacity of a disabled switch, as Material specifies.
  static const disabledOpacity = 0.38;

  @override
  State<AppSwitch> createState() => _AppSwitchState();
}

class _AppSwitchState extends State<AppSwitch> {
  bool _pressed = false;

  void _setPressed({required bool pressed}) {
    if (_pressed != pressed) setState(() => _pressed = pressed);
  }

  void _toggle() {
    context.haptic(HapticKind.selection);
    widget.onChanged!(!widget.value);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final on = widget.value;
    final enabled = widget.onChanged != null;
    final spatial = Motion.spatial(context);
    final effects = Motion.effects(context);
    final fast = Motion.spatialFast(context);

    final thumb = _pressed
        ? AppSwitch.thumbPressed
        : (on ? AppSwitch.thumbOn : AppSwitch.thumbOff);
    final trackColor = on ? cs.primary : cs.recessed;
    final thumbColor = on ? cs.onPrimary : cs.outline;

    return Semantics(
      toggled: on,
      enabled: enabled,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: enabled ? (_) => _setPressed(pressed: true) : null,
        onTapUp: enabled ? (_) => _setPressed(pressed: false) : null,
        onTapCancel: enabled ? () => _setPressed(pressed: false) : null,
        onTap: enabled ? _toggle : null,
        child: Opacity(
          opacity: enabled ? 1 : AppSwitch.disabledOpacity,
          child: SizedBox(
            width: AppSwitch.trackWidth,
            height: AppSizes.minTouchTarget,
            child: Center(
              child: AnimatedContainer(
                duration: effects.duration,
                curve: effects.curve,
                width: AppSwitch.trackWidth,
                height: AppSwitch.trackHeight,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                decoration: ShapeDecoration(
                  color: trackColor,
                  shape: StadiumBorder(
                    side: BorderSide(
                      color: on ? trackColor : cs.outlineVariant,
                      width: AppSwitch.trackOutlineWidth,
                    ),
                  ),
                ),
                child: AnimatedAlign(
                  duration: spatial.duration,
                  curve: spatial.curve,
                  alignment: on ? Alignment.centerRight : Alignment.centerLeft,
                  child: SizedBox.square(
                    dimension: AppSwitch.thumbPressed,
                    child: Center(
                      child: AnimatedScale(
                        scale: _pressed ? AppSwitch.pressedScale : 1,
                        duration: fast.duration,
                        curve: fast.curve,
                        child: AnimatedShape(
                          shape: on ? MShape.cookie9 : MShape.circle,
                          color: thumbColor,
                          size: thumb,
                          rotation: on ? AppSwitch.onRotation : 0,
                          child: AnimatedOpacity(
                            opacity: on ? 1 : 0,
                            duration: effects.duration,
                            curve: effects.curve,
                            child: Icon(
                              Icons.check_rounded,
                              size: AppSizes.iconSm,
                              color: cs.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
