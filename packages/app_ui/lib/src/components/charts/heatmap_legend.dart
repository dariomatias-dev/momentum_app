import 'package:app_ui/src/components/charts/heatmap_painter.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// The "less to more" intensity scale of a heatmap.
class HeatmapLegend extends StatelessWidget {
  /// Swatches of [color] between [lessLabel] and [moreLabel].
  const new({
    required this.color,
    required this.lessLabel,
    required this.moreLabel,
    super.key,
  });

  /// Color at full intensity.
  final Color color;

  /// Text at the empty end.
  final String lessLabel;

  /// Text at the full end.
  final String moreLabel;

  /// Intensities shown.
  static const steps = [0.0, 0.25, 0.5, 0.75, 1.0];

  static const _swatch = 12.0;
  static const _swatchRadius = 3.5;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.labelSmall!
        .copyWith(color: cs.onSurfaceVariant);
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(lessLabel, style: style),
        const SizedBox(width: AppSpacing.xsPlus),
        for (final step in steps) ...[
          Container(
            width: _swatch,
            height: _swatch,
            decoration: BoxDecoration(
              color: HeatmapPainter.fill(
                cs.surfaceContainerHighest,
                color,
                step,
              ),
              borderRadius: BorderRadius.circular(_swatchRadius),
            ),
          ),
          const SizedBox(width: AppSpacing.xxsPlus),
        ],
        const SizedBox(width: AppSpacing.xxsPlus),
        Text(moreLabel, style: style),
      ],
    );
  }
}
