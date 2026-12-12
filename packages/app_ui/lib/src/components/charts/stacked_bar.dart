import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Horizontal stacked bar for proportions, with rounded segment ends.
///
/// It carries no semantics of its own: pair it with a legend that states the
/// values.
class StackedBar extends StatelessWidget {
  /// Segments sized by each part's value.
  const new({required this.parts, super.key, this.height = defaultHeight});

  /// Value and color of each segment; zero values are left out.
  final List<(double value, Color color)> parts;

  /// Height of the bar.
  final double height;

  /// Default [height].
  static const defaultHeight = 28.0;

  @override
  Widget build(BuildContext context) {
    final total = parts.fold<double>(0, (sum, part) => sum + part.$1);
    final spec = Motion.spatialSlow(context);
    if (total == 0) {
      return Container(
        height: height,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(height / 2),
        ),
      );
    }
    final visible = parts.where((part) => part.$1 > 0).toList();
    final end = Radius.circular(height / 2);
    const joint = Radius.circular(AppRadius.extraSmall);
    return LayoutBuilder(
      builder: (context, constraints) {
        final gaps = AppSpacing.xxsPlus * (visible.length - 1);
        return Row(
          children: [
            for (final (i, (value, color)) in visible.indexed) ...[
              if (i > 0) const SizedBox(width: AppSpacing.xxsPlus),
              AnimatedContainer(
                duration: spec.duration,
                curve: spec.curve,
                width: (constraints.maxWidth - gaps) * value / total,
                height: height,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.horizontal(
                    left: i == 0 ? end : joint,
                    right: i == visible.length - 1 ? end : joint,
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
