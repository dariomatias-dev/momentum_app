// Kept identical in test/helpers/ of the app and of packages/app_ui, since the
// package cannot import the app's tests. scripts/verify.sh fails when the two
// drift apart.

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

/// What [finder] shows, every text and icon painted as a solid block of its
/// color, to compare with `matchesGoldenFile`.
///
/// The system rasterizes glyphs, CoreText on macOS and FreeType on Linux,
/// and their edges differ by a few percent of the pixels. Blocks keep a
/// golden the same on every machine, while the layout, the shapes and the
/// colors are still compared.
Future<ui.Image> goldenImage(Finder finder) {
  var boundary = finder.evaluate().single.renderObject!;
  while (!boundary.isRepaintBoundary) {
    boundary = boundary.parent!;
  }
  final layer = boundary.debugLayer! as OffsetLayer..removeAllChildren();
  _BlockedPaintingContext(layer, boundary.paintBounds)
    ..paintChild(boundary, Offset.zero)
    ..stopRecordingIfNeeded();
  final image = layer.toImage(boundary.paintBounds);
  // The scene is already built: the next frame paints the real tree again.
  boundary.markNeedsPaint();
  return image;
}

class _BlockedPaintingContext extends PaintingContext {
  // The superclass names its layer privately, so no super parameter can
  // match it.
  // ignore: use_super_parameters
  new(ContainerLayer layer, Rect bounds) : super(layer, bounds);

  @override
  Canvas get canvas => _BlockedCanvas(super.canvas);

  @override
  PaintingContext createChildContext(ContainerLayer childLayer, Rect bounds) =>
      _BlockedPaintingContext(childLayer, bounds);

  // Every descendant paints into this context, nested repaint boundaries
  // included, so no glyph escapes.
  @override
  void paintChild(RenderObject child, Offset offset) {
    if (child is RenderParagraph) {
      canvas.drawRect(
        offset & child.size,
        Paint()
          ..color = child.text.style?.color ?? const Color(0xFF000000)
          ..isAntiAlias = false,
      );
    } else {
      child.paint(this, offset);
    }
  }
}

/// Passes every call on, except text drawn straight on the canvas.
class _BlockedCanvas implements Canvas {
  new(this._canvas);

  final Canvas _canvas;

  @override
  void drawParagraph(ui.Paragraph paragraph, Offset offset) => _canvas.drawRect(
    offset &
        Size(
          paragraph.width.isFinite ? paragraph.width : paragraph.longestLine,
          paragraph.height,
        ),
    Paint()..isAntiAlias = false,
  );

  @override
  void save() => _canvas.save();

  @override
  void saveLayer(Rect? bounds, Paint paint) => _canvas.saveLayer(bounds, paint);

  @override
  void restore() => _canvas.restore();

  @override
  void restoreToCount(int count) => _canvas.restoreToCount(count);

  @override
  int getSaveCount() => _canvas.getSaveCount();

  @override
  void translate(double dx, double dy) => _canvas.translate(dx, dy);

  @override
  void scale(double sx, [double? sy]) => _canvas.scale(sx, sy);

  @override
  void rotate(double radians) => _canvas.rotate(radians);

  @override
  void skew(double sx, double sy) => _canvas.skew(sx, sy);

  @override
  void transform(Float64List matrix4) => _canvas.transform(matrix4);

  @override
  Float64List getTransform() => _canvas.getTransform();

  @override
  void clipRect(
    Rect rect, {
    ui.ClipOp clipOp = ui.ClipOp.intersect,
    bool doAntiAlias = true,
  }) => _canvas.clipRect(rect, clipOp: clipOp, doAntiAlias: doAntiAlias);

  @override
  void clipRRect(RRect rrect, {bool doAntiAlias = true}) =>
      _canvas.clipRRect(rrect, doAntiAlias: doAntiAlias);

  @override
  void clipRSuperellipse(
    RSuperellipse rsuperellipse, {
    bool doAntiAlias = true,
  }) => _canvas.clipRSuperellipse(rsuperellipse, doAntiAlias: doAntiAlias);

  @override
  void clipPath(Path path, {bool doAntiAlias = true}) =>
      _canvas.clipPath(path, doAntiAlias: doAntiAlias);

  @override
  Rect getLocalClipBounds() => _canvas.getLocalClipBounds();

  @override
  Rect getDestinationClipBounds() => _canvas.getDestinationClipBounds();

  @override
  void drawColor(Color color, BlendMode blendMode) =>
      _canvas.drawColor(color, blendMode);

  @override
  void drawLine(Offset p1, Offset p2, Paint paint) =>
      _canvas.drawLine(p1, p2, paint);

  @override
  void drawPaint(Paint paint) => _canvas.drawPaint(paint);

  @override
  void drawRect(Rect rect, Paint paint) => _canvas.drawRect(rect, paint);

  @override
  void drawRRect(RRect rrect, Paint paint) => _canvas.drawRRect(rrect, paint);

  @override
  void drawDRRect(RRect outer, RRect inner, Paint paint) =>
      _canvas.drawDRRect(outer, inner, paint);

  @override
  void drawRSuperellipse(RSuperellipse rsuperellipse, Paint paint) =>
      _canvas.drawRSuperellipse(rsuperellipse, paint);

  @override
  void drawOval(Rect rect, Paint paint) => _canvas.drawOval(rect, paint);

  @override
  void drawCircle(Offset c, double radius, Paint paint) =>
      _canvas.drawCircle(c, radius, paint);

  @override
  void drawArc(
    Rect rect,
    double startAngle,
    double sweepAngle,
    bool useCenter,
    Paint paint,
  ) => _canvas.drawArc(rect, startAngle, sweepAngle, useCenter, paint);

  @override
  void drawPath(Path path, Paint paint) => _canvas.drawPath(path, paint);

  @override
  void drawImage(ui.Image image, Offset offset, Paint paint) =>
      _canvas.drawImage(image, offset, paint);

  @override
  void drawImageRect(ui.Image image, Rect src, Rect dst, Paint paint) =>
      _canvas.drawImageRect(image, src, dst, paint);

  @override
  void drawImageNine(ui.Image image, Rect center, Rect dst, Paint paint) =>
      _canvas.drawImageNine(image, center, dst, paint);

  @override
  void drawPicture(ui.Picture picture) => _canvas.drawPicture(picture);

  @override
  void drawPoints(ui.PointMode pointMode, List<Offset> points, Paint paint) =>
      _canvas.drawPoints(pointMode, points, paint);

  @override
  void drawRawPoints(ui.PointMode pointMode, Float32List points, Paint paint) =>
      _canvas.drawRawPoints(pointMode, points, paint);

  @override
  void drawVertices(ui.Vertices vertices, BlendMode blendMode, Paint paint) =>
      _canvas.drawVertices(vertices, blendMode, paint);

  @override
  void drawAtlas(
    ui.Image atlas,
    List<RSTransform> transforms,
    List<Rect> rects,
    List<Color>? colors,
    BlendMode? blendMode,
    Rect? cullRect,
    Paint paint,
  ) => _canvas.drawAtlas(
    atlas,
    transforms,
    rects,
    colors,
    blendMode,
    cullRect,
    paint,
  );

  @override
  void drawRawAtlas(
    ui.Image atlas,
    Float32List rstTransforms,
    Float32List rects,
    Int32List? colors,
    BlendMode? blendMode,
    Rect? cullRect,
    Paint paint,
  ) => _canvas.drawRawAtlas(
    atlas,
    rstTransforms,
    rects,
    colors,
    blendMode,
    cullRect,
    paint,
  );

  @override
  void drawShadow(
    Path path,
    Color color,
    double elevation,
    bool transparentOccluder,
  ) => _canvas.drawShadow(path, color, elevation, transparentOccluder);
}
