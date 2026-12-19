import 'dart:math' as math;

import 'package:app_ui/src/utils/calendar.dart';
import 'package:flutter/rendering.dart' show SemanticsProperties;
import 'package:material_ui/material_ui.dart';

/// Paints the cells of a `CalendarHeatmap`, one column per week.
class HeatmapPainter extends CustomPainter {
  /// Cells from [first] to [end].
  new({
    required this.first,
    required this.end,
    required this.weeks,
    required this.cell,
    required this.gap,
    required this.intensity,
    required this.isMarked,
    required this.isDisabled,
    required this.isOutlined,
    required this.color,
    required this.empty,
    required this.reveal,
    required this.pulse,
    required this.pulseDay,
    required this.textDirection,
    this.dayLabel,
    this.onTapDay,
    this.onLongPressDay,
  });

  /// Monday of the first column.
  final DateTime first;

  /// Last day drawn, marked as today.
  final DateTime end;

  /// Number of columns.
  final int weeks;

  /// Side of a cell.
  final double cell;

  /// Space between cells.
  final double gap;

  /// Intensity of a day, from 0 to 1.
  final double Function(DateTime day) intensity;

  /// Days drawn as circles.
  final bool Function(DateTime day)? isMarked;

  /// Days that can't be picked, drawn faded.
  final bool Function(DateTime day)? isDisabled;

  /// Days drawn as a hollow outline.
  final bool Function(DateTime day)? isOutlined;

  /// Color at full intensity.
  final Color color;

  /// Color at no intensity.
  final Color empty;

  /// Entrance progress from 0 to 1; cells pop in column by column.
  final double reveal;

  /// Tap feedback progress from 0 to 1 for [pulseDay]; null when idle.
  final double? pulse;

  /// The last tapped day.
  final DateTime? pulseDay;

  /// Direction of [dayLabel].
  final TextDirection textDirection;

  /// Describes a day to screen readers; without it cells are silent.
  final String Function(DateTime day)? dayLabel;

  /// Tap action offered to screen readers.
  final ValueChanged<DateTime>? onTapDay;

  /// Long press action offered to screen readers.
  final ValueChanged<DateTime>? onLongPressDay;

  /// Cell color at [value] intensity.
  static Color fill(Color empty, Color color, double value) =>
      value == 0 ? empty : Color.lerp(empty, color, 0.3 + 0.7 * value)!;

  // Share of the entrance over which the columns' starts are spread.
  static const _staggerShare = 0.55;

  Offset _center(int week, int weekday) =>
      Offset(week * (cell + gap) + cell / 2, weekday * (cell + gap) + cell / 2);

  @override
  void paint(Canvas canvas, Size size) {
    for (var week = 0; week < weeks; week++) {
      for (var weekday = 0; weekday < 7; weekday++) {
        final day = Calendar.addDays(first, week * 7 + weekday);
        if (day.isAfter(end)) continue;
        final progress =
            ((reveal - week / weeks * _staggerShare) / (1 - _staggerShare))
                .clamp(0.0, 1.0);
        if (progress == 0) continue;
        _paintDay(canvas, day, _center(week, weekday), progress);
      }
    }
  }

  // A cell still growing into place is smaller than its insets, and an
  // inverted rectangle can't be drawn.
  static Rect _inset(Rect rect, double by) =>
      rect.deflate(math.min(by, rect.shortestSide / 2));

  void _paintDay(Canvas canvas, DateTime day, Offset center, double progress) {
    final isToday = Calendar.sameDay(day, end);
    final pulsing = pulse != null && Calendar.sameDay(day, pulseDay!);

    var scale = Easing.emphasizedDecelerate.transform(progress);
    if (pulsing) {
      // A quick overshoot, then settle.
      final t = pulse!;
      scale *= 1 + 0.18 * math.sin(math.pi * t) * (1 - t * 0.5);
    }
    final outer = Rect.fromCenter(
      center: center,
      width: cell * scale,
      height: cell * scale,
    );

    final value = intensity(day).clamp(0.0, 1.0);
    final disabled = isDisabled?.call(day) ?? false;
    final marked = isMarked?.call(day) ?? false;
    final base = disabled && value == 0
        ? empty.withValues(alpha: 0.4)
        : fill(empty, color, value);

    // Today: an accent ring with the cell inset inside it, so it reads as
    // "you are here" without a heavy outline.
    final body = isToday ? _inset(outer, cell * 0.2) : outer;
    RRect shape(Rect rect) => RRect.fromRectAndRadius(
      rect,
      Radius.circular(marked ? rect.width / 2 : rect.width * 0.3),
    );
    Paint stroke(double width, double opacity) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..color = color.withValues(alpha: opacity);

    if (isOutlined?.call(day) ?? false) {
      canvas.drawRRect(shape(_inset(body, 1.5)), stroke(2, 0.6 * progress));
    } else {
      canvas.drawRRect(
        shape(body),
        Paint()..color = base.withValues(alpha: base.a * progress),
      );
    }
    if (isToday) {
      canvas.drawRRect(shape(_inset(outer, 1)), stroke(2, progress));
    }
    if (pulsing) {
      final t = pulse!;
      final side = cell * (1 + 1.1 * t);
      canvas.drawRRect(
        shape(Rect.fromCenter(center: center, width: side, height: side)),
        stroke(2 * (1 - t) + 0.5, 0.55 * (1 - t)),
      );
    }
  }

  @override
  SemanticsBuilderCallback? get semanticsBuilder {
    final describe = dayLabel;
    if (describe == null) return null;
    return (size) => [
      for (var week = 0; week < weeks; week++)
        for (var weekday = 0; weekday < 7; weekday++)
          if (Calendar.addDays(first, week * 7 + weekday) case final day
              when !day.isAfter(end))
            _semanticsFor(day, _center(week, weekday), describe(day)),
    ];
  }

  CustomPainterSemantics _semanticsFor(
    DateTime day,
    Offset center,
    String label,
  ) {
    final enabled = !(isDisabled?.call(day) ?? false);
    final tap = onTapDay;
    final longPress = onLongPressDay;
    final interactive = tap != null || longPress != null;
    return CustomPainterSemantics(
      rect: Rect.fromCenter(center: center, width: cell, height: cell),
      properties: SemanticsProperties(
        label: label,
        textDirection: textDirection,
        selected: isMarked?.call(day) ?? false,
        button: interactive ? true : null,
        enabled: interactive ? enabled : null,
        onTap: tap != null && enabled ? () => tap(day) : null,
        onLongPress: longPress != null && enabled ? () => longPress(day) : null,
      ),
    );
  }

  // The day callbacks can change their answers without changing identity,
  // such as when a habit is checked, so every rebuild repaints.
  @override
  bool shouldRepaint(HeatmapPainter oldDelegate) => true;
}
