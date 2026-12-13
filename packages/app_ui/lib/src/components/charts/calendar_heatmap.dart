import 'package:app_ui/src/components/charts/heatmap_legend.dart';
import 'package:app_ui/src/components/charts/heatmap_painter.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:app_ui/src/utils/calendar.dart';
import 'package:material_ui/material_ui.dart';

/// Contribution-style calendar heatmap.
///
/// Columns are weeks, Monday first, newest at the right, with month labels on
/// top. With [onTapDay], cells are tappable: the tapped one pops and emits a
/// ripple.
class CalendarHeatmap extends StatefulWidget {
  /// [weeks] columns ending on [end].
  const new({
    required this.end,
    required this.weeks,
    required this.intensity,
    required this.weekdayLabels,
    required this.monthLabel,
    super.key,
    this.color,
    this.isMarked,
    this.isDisabled,
    this.isOutlined,
    this.onTapDay,
    this.onLongPressDay,
    this.dayLabel,
    this.cellGap = AppSpacing.xs,
    this.lessLabel,
    this.moreLabel,
  }) : assert(
         (lessLabel == null) == (moreLabel == null),
         'The legend needs both of its labels.',
       );

  /// Last day shown, marked as today.
  final DateTime end;

  /// Number of columns.
  final int weeks;

  /// Intensity of a day, from 0 to 1.
  final double Function(DateTime day) intensity;

  /// Short weekday names, Monday first. Only Monday, Wednesday and Friday
  /// are shown.
  final List<String> weekdayLabels;

  /// Short name of a month, from 1 to 12.
  final String Function(int month) monthLabel;

  /// Color at full intensity; defaults to the primary color.
  final Color? color;

  /// Days drawn as circles, such as completed habit days.
  final bool Function(DateTime day)? isMarked;

  /// Days that can't be picked.
  final bool Function(DateTime day)? isDisabled;

  /// Days drawn as a hollow outline, such as days off.
  final bool Function(DateTime day)? isOutlined;

  /// Called with the tapped day.
  final ValueChanged<DateTime>? onTapDay;

  /// Called with the long pressed day.
  final ValueChanged<DateTime>? onLongPressDay;

  /// Describes a day to screen readers; required when days are tappable.
  final String Function(DateTime day)? dayLabel;

  /// Space between cells.
  final double cellGap;

  /// Start of the legend; the legend shows when both labels are given.
  final String? lessLabel;

  /// End of the legend.
  final String? moreLabel;

  /// Width of the weekday column.
  static const weekdayColumnWidth = 30.0;

  /// Height of the month row.
  static const monthRowHeight = 20.0;

  @override
  State<CalendarHeatmap> createState() => _CalendarHeatmapState();
}

class _CalendarHeatmapState extends State<CalendarHeatmap>
    with TickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: Durations.long3,
  );
  late final AnimationController _reveal = AnimationController(
    vsync: this,
    duration: Durations.extralong3,
  );
  DateTime? _pulseDay;

  // Fewest columns between two month labels, so they don't collide.
  static const _monthSpacing = 3;

  DateTime get _firstDay => Calendar.addDays(
    Calendar.startOfWeek(widget.end),
    -7 * (widget.weeks - 1),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduced(context)) {
      _reveal.value = 1;
    } else if (_reveal.value == 0 && !_reveal.isAnimating) {
      _reveal.forward();
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    _reveal.dispose();
    super.dispose();
  }

  void _select(DateTime day, ValueChanged<DateTime> handler) {
    if (!Motion.reduced(context)) {
      _pulseDay = day;
      _pulse.forward(from: 0);
    }
    handler(day);
  }

  void _touch(Offset position, double cell, ValueChanged<DateTime> handler) {
    final step = cell + widget.cellGap;
    final week = (position.dx / step).floor();
    final weekday = (position.dy / step).floor();
    if (week < 0 || week >= widget.weeks || weekday < 0 || weekday > 6) return;
    final day = Calendar.addDays(_firstDay, week * 7 + weekday);
    if (day.isAfter(widget.end)) return;
    if (widget.isDisabled?.call(day) ?? false) return;
    _select(day, handler);
  }

  // Column and name of each month, over the week holding its first day.
  List<(int, String)> _months() {
    final months = <(int, String)>[];
    for (var week = 0; week < widget.weeks; week++) {
      for (var weekday = 0; weekday < 7; weekday++) {
        final day = Calendar.addDays(_firstDay, week * 7 + weekday);
        if (day.day != 1 || day.isAfter(widget.end)) continue;
        if (months.isEmpty || week - months.last.$1 >= _monthSpacing) {
          months.add((week, widget.monthLabel(day.month)));
        }
      }
    }
    return months;
  }

  @override
  Widget build(BuildContext context) {
    assert(widget.weekdayLabels.length == 7, 'Give the seven weekdays.');
    assert(
      (widget.onTapDay == null && widget.onLongPressDay == null) ||
          widget.dayLabel != null,
      'Tappable days need a label for screen readers.',
    );
    final cs = Theme.of(context).colorScheme;
    final color = widget.color ?? cs.primary;
    final labelStyle = Theme.of(context).textTheme.labelSmall!
        .copyWith(color: cs.onSurfaceVariant);
    final direction = Directionality.of(context);
    final weeks = widget.weeks;
    final gap = widget.cellGap;
    final onTap = widget.onTapDay;
    final onLongPress = widget.onLongPressDay;
    final lessLabel = widget.lessLabel;
    final moreLabel = widget.moreLabel;

    return LayoutBuilder(
      builder: (context, constraints) {
        final cell =
            (constraints.maxWidth -
                CalendarHeatmap.weekdayColumnWidth -
                gap * (weeks - 1)) /
            weeks;

        final grid = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Each tappable or described day is its own node, so the axis
            // labels would only add noise.
            ExcludeSemantics(
              child: SizedBox(
                width: CalendarHeatmap.weekdayColumnWidth,
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: CalendarHeatmap.monthRowHeight,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: gap,
                    children: [
                      for (final (i, label) in widget.weekdayLabels.indexed)
                        SizedBox(
                          height: cell,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              i.isEven && i < 6 ? label : '',
                              style: labelStyle,
                              maxLines: 1,
                              overflow: TextOverflow.visible,
                              softWrap: false,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ExcludeSemantics(
                    child: SizedBox(
                      height: CalendarHeatmap.monthRowHeight,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          for (final (week, label) in _months())
                            Positioned(
                              left: week * (cell + gap),
                              top: 0,
                              child: Text(label, style: labelStyle),
                            ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    excludeFromSemantics: true,
                    onTapUp: onTap == null
                        ? null
                        : (details) =>
                              _touch(details.localPosition, cell, onTap),
                    onLongPressStart: onLongPress == null
                        ? null
                        : (details) =>
                              _touch(details.localPosition, cell, onLongPress),
                    child: RepaintBoundary(
                      child: AnimatedBuilder(
                        animation: Listenable.merge([_reveal, _pulse]),
                        builder: (context, _) => CustomPaint(
                          size: Size(double.infinity, cell * 7 + gap * 6),
                          painter: HeatmapPainter(
                            reveal: _reveal.value,
                            pulse: _pulse.isAnimating ? _pulse.value : null,
                            pulseDay: _pulseDay,
                            first: _firstDay,
                            end: Calendar.dayOf(widget.end),
                            weeks: weeks,
                            cell: cell,
                            gap: gap,
                            intensity: widget.intensity,
                            isMarked: widget.isMarked,
                            isDisabled: widget.isDisabled,
                            isOutlined: widget.isOutlined,
                            color: color,
                            empty: cs.surfaceContainerHighest,
                            textDirection: direction,
                            dayLabel: widget.dayLabel,
                            onTapDay: onTap == null
                                ? null
                                : (day) => _select(day, onTap),
                            onLongPressDay: onLongPress == null
                                ? null
                                : (day) => _select(day, onLongPress),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );

        if (lessLabel == null || moreLabel == null) return grid;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.smMd,
          children: [
            grid,
            HeatmapLegend(
              color: color,
              lessLabel: lessLabel,
              moreLabel: moreLabel,
            ),
          ],
        );
      },
    );
  }
}
