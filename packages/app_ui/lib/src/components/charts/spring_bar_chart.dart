import 'dart:math' as math;

import 'package:app_ui/src/feedback/haptics.dart';
import 'package:app_ui/src/motion/app_springs.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_durations.dart';
import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Pill-shaped bar chart whose bars grow in with a staggered spring.
class SpringBarChart extends StatefulWidget {
  /// One bar per value, with its label below.
  const new({
    required this.values,
    required this.labels,
    super.key,
    this.highlight,
    this.height = defaultHeight,
    this.semanticsLabel,
    this.onSelected,
  });

  /// The bar values; the tallest fills the chart.
  final List<int> values;

  /// The bar labels.
  final List<String> labels;

  /// Index of the emphasized bar, such as today or the picked one.
  final int? highlight;

  /// Height of the chart.
  final double height;

  /// What the chart measures, read by screen readers.
  final String? semanticsLabel;

  /// Makes the bars tappable; the parent moves [highlight] to the index.
  final ValueChanged<int>? onSelected;

  /// Default [height].
  static const defaultHeight = 160.0;

  /// Widest a bar may be.
  static const maxBarWidth = 36.0;

  // Share of the entrance over which the bars' starts are spread.
  static const _staggerShare = 0.4;

  @override
  State<SpringBarChart> createState() => _SpringBarChartState();
}

class _SpringBarChartState extends State<SpringBarChart>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.chartEntrance,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduced(context)) {
      _controller.value = 1;
    } else if (_controller.value == 0) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    assert(
      widget.values.length == widget.labels.length,
      'Every value needs a label.',
    );
    final maximum = math.max(1, widget.values.fold<int>(0, math.max));
    final count = widget.values.length;
    final onSelected = widget.onSelected;
    const spread = SpringBarChart._staggerShare;
    String describe(int i) => '${widget.labels[i]}: ${widget.values[i]}';

    final chart = SizedBox(
      height: widget.height,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < count; i++)
                Expanded(
                  child: _ChartBar(
                    value: widget.values[i],
                    label: widget.labels[i],
                    fraction: widget.values[i] / maximum,
                    progress:
                        ((_controller.value - i * spread / count) /
                                (1 - spread))
                            .clamp(0.0, 1.0),
                    highlighted: i == widget.highlight,
                    semanticsLabel: describe(i),
                    onTap: onSelected == null
                        ? null
                        : () {
                            context.haptic(HapticKind.selection);
                            onSelected(i);
                          },
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    // A static chart reads as one summary; a tappable one as a list of
    // buttons, so each bar can be picked.
    return Semantics(
      container: true,
      explicitChildNodes: onSelected != null,
      label: widget.semanticsLabel,
      value: onSelected == null
          ? [for (var i = 0; i < count; i++) describe(i)].join(', ')
          : null,
      child: onSelected == null ? ExcludeSemantics(child: chart) : chart,
    );
  }
}

/// One bar: value on top, pill, label below.
class _ChartBar extends StatelessWidget {
  const new({
    required this.value,
    required this.label,
    required this.fraction,
    required this.progress,
    required this.highlighted,
    required this.semanticsLabel,
    required this.onTap,
  });

  final int value;
  final String label;

  /// Share of the chart's maximum, from 0 to 1.
  final double fraction;

  /// Entrance progress of this bar, from 0 to 1.
  final double progress;
  final bool highlighted;
  final String semanticsLabel;
  final VoidCallback? onTap;

  // Room kept for the value and label around the tallest bar.
  static const _textHeight = 52.0;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final spec = Motion.spatial(context);
    final grow = MotionTokens.spatialDefault.transform(progress);
    final weight = highlighted ? FontWeight.w800 : null;

    final bar = Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final room =
              constraints.maxHeight -
              MediaQuery.textScalerOf(context).scale(_textHeight);
          // At least a circle, so a zero value stays visible.
          final height = math.max(
            constraints.maxWidth.clamp(0, SpringBarChart.maxBarWidth),
            room * fraction,
          );
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Opacity(
                opacity: progress,
                child: Text(
                  '$value',
                  style: text.labelMedium!.copyWith(
                    color: highlighted ? cs.primary : cs.onSurfaceVariant,
                    fontWeight: weight,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              TweenAnimationBuilder<Color?>(
                duration: spec.duration,
                curve: spec.curve,
                tween: ColorTween(
                  end: highlighted
                      ? cs.primary
                      : value == 0
                      ? cs.surfaceContainerHighest
                      : cs.secondaryContainer,
                ),
                builder: (context, color, _) => Container(
                  height: math.max(0, height * grow),
                  constraints: const BoxConstraints(
                    maxWidth: SpringBarChart.maxBarWidth,
                  ),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xsPlus),
              Text(
                label,
                style: text.labelMedium!.copyWith(
                  color: highlighted ? cs.onSurface : cs.onSurfaceVariant,
                  fontWeight: weight,
                ),
              ),
            ],
          );
        },
      ),
    );

    if (onTap == null) return bar;
    return Semantics(
      button: true,
      selected: highlighted,
      label: semanticsLabel,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: bar,
      ),
    );
  }
}
