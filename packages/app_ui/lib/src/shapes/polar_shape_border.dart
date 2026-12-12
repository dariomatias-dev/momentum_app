import 'dart:ui' as ui;

import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/shapes/polar_path_cache.dart';
import 'package:material_ui/material_ui.dart';

/// A [ShapeBorder] for [MShape]s that morphs when lerped, so [Material],
/// [AnimatedContainer] and [ShapeDecoration] animate between shapes for free.
class PolarShapeBorder extends OutlinedBorder {
  /// The border of [shape], turned by [rotation] radians.
  new(MShape shape, {this.rotation = 0, super.side}) : radii = shape.radii;

  /// The border of an arbitrary radius table, such as a morph in progress.
  const new raw(this.radii, {this.rotation = 0, super.side});

  /// Radii sampled at [kShapeSamples] angles.
  final List<double> radii;

  /// Rotation in radians.
  final double rotation;

  @override
  OutlinedBorder copyWith({BorderSide? side}) =>
      PolarShapeBorder.raw(radii, rotation: rotation, side: side ?? this.side);

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(side.strokeInset);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      polarPath(rect.deflate(side.strokeInset), radii, rotation: rotation);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      polarPath(rect, radii, rotation: rotation);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none || side.width == 0) return;
    final inset = side.strokeInset - side.width / 2;
    final paint = side.toPaint()..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      polarPath(rect.deflate(inset), radii, rotation: rotation),
      paint,
    );
  }

  @override
  ShapeBorder scale(double t) =>
      PolarShapeBorder.raw(radii, rotation: rotation, side: side.scale(t));

  @override
  ShapeBorder? lerpFrom(ShapeBorder? a, double t) {
    if (a is PolarShapeBorder) return _lerp(a, this, t);
    if (a is CircleBorder) {
      return _lerp(PolarShapeBorder(MShape.circle, side: a.side), this, t);
    }
    return super.lerpFrom(a, t);
  }

  @override
  ShapeBorder? lerpTo(ShapeBorder? b, double t) {
    if (b is PolarShapeBorder) return _lerp(this, b, t);
    if (b is CircleBorder) {
      return _lerp(this, PolarShapeBorder(MShape.circle, side: b.side), t);
    }
    return super.lerpTo(b, t);
  }

  @override
  bool operator ==(Object other) =>
      other is PolarShapeBorder &&
      identical(other.radii, radii) &&
      other.rotation == rotation &&
      other.side == side;

  @override
  int get hashCode => Object.hash(identityHashCode(radii), rotation, side);
}

PolarShapeBorder _lerp(PolarShapeBorder a, PolarShapeBorder b, double t) =>
    PolarShapeBorder.raw(
      lerpRadii(a.radii, b.radii, t),
      rotation: ui.lerpDouble(a.rotation, b.rotation, t)!,
      side: BorderSide.lerp(a.side, b.side, t.clamp(0, 1)),
    );
