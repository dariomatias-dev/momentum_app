import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/shapes/polar_shape_border.dart';
import 'package:material_ui/material_ui.dart';

/// A solid shape with no content: decorative blobs, priority glyphs, done
/// markers.
class ShapeBlob extends StatelessWidget {
  /// A [size] square filled with [shape] in [color].
  const new({
    required this.shape,
    required this.color,
    required this.size,
    super.key,
  });

  /// The shape.
  final MShape shape;

  /// Fill color.
  final Color color;

  /// Width and height.
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: DecoratedBox(
      decoration: ShapeDecoration(color: color, shape: PolarShapeBorder(shape)),
    ),
  );
}
