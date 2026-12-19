import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// A Sunday, so the last column is full.
final _end = DateTime(2026, 12, 13);
const _weeks = 8;
const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

// 30 px of weekday labels plus 8 cells of 30 px and 7 gaps of 4 px.
const double _width = 30.0 + _weeks * 30 + (_weeks - 1) * 4;

String _day(DateTime day) => '${day.month}/${day.day}';

Widget _app(Widget child, {bool reduce = false}) => MaterialApp(
  home: MotionScope(
    reduceMotion: reduce,
    child: Scaffold(
      body: Center(
        child: SizedBox(width: _width, child: child),
      ),
    ),
  ),
);

CalendarHeatmap _heatmap({
  ValueChanged<DateTime>? onTap,
  ValueChanged<DateTime>? onLongPress,
  bool Function(DateTime)? isDisabled,
  bool legend = false,
}) => CalendarHeatmap(
  end: _end,
  weeks: _weeks,
  intensity: (day) => day.day.isEven ? 1 : 0,
  isMarked: (day) => day.day == 10,
  isOutlined: (day) => day.day == 9,
  isDisabled: isDisabled,
  weekdayLabels: _weekdays,
  monthLabel: (month) => 'm$month',
  onTapDay: onTap,
  onLongPressDay: onLongPress,
  dayLabel: _day,
  lessLabel: legend ? 'Less' : null,
  moreLabel: legend ? 'More' : null,
);

/// Center of the cell at [week] and [weekday], both from 0.
Offset _cell(WidgetTester tester, int week, int weekday) {
  final grid = tester.getTopLeft(
    find.descendant(
      of: find.byType(CalendarHeatmap),
      matching: find.byType(CustomPaint),
    ),
  );
  return grid + Offset(week * 34 + 15, weekday * 34 + 15);
}

CustomPainter _painter(WidgetTester tester) => tester
    .widget<CustomPaint>(
      find.descendant(
        of: find.byType(CalendarHeatmap),
        matching: find.byType(CustomPaint),
      ),
    )
    .painter!;

void main() {
  testWidgets('every frame of the entrance can be painted', (tester) async {
    await tester.pumpWidget(_app(_heatmap(onTap: (_) {})));

    // Short steps: today's ring is inset while its cell is still tiny.
    for (var frame = 0; frame < 600; frame++) {
      await tester.pump(const Duration(milliseconds: 2));
      expect(tester.takeException(), isNull, reason: 'frame $frame');
    }
  });

  testWidgets('labels alternate weekdays and spaced months', (tester) async {
    await tester.pumpWidget(_app(_heatmap()));
    await tester.pumpAndSettle();

    for (final label in ['Mon', 'Wed', 'Fri', 'm11', 'm12']) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('Sun'), findsNothing);
    expect(find.text('Less'), findsNothing);
  });

  testWidgets('shows the legend when labelled', (tester) async {
    await tester.pumpWidget(_app(_heatmap(legend: true)));
    await tester.pumpAndSettle();

    expect(find.text('Less'), findsOneWidget);
    expect(find.text('More'), findsOneWidget);
  });

  testWidgets('tap and long press report the day', (tester) async {
    final tapped = <DateTime>[];
    final held = <DateTime>[];
    await tester.pumpWidget(
      _app(_heatmap(onTap: tapped.add, onLongPress: held.add)),
    );
    await tester.pumpAndSettle();

    await tester.tapAt(_cell(tester, _weeks - 1, 3));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
    await tester.longPressAt(_cell(tester, 0, 0));
    await tester.pumpAndSettle();

    expect(tapped, [DateTime(2026, 12, 10)]);
    expect(held, [DateTime(2026, 10, 19)]);
  });

  testWidgets('ignores disabled days and the gaps outside', (tester) async {
    final tapped = <DateTime>[];
    await tester.pumpWidget(
      _app(_heatmap(onTap: tapped.add, isDisabled: (day) => day.day == 10)),
    );
    await tester.pumpAndSettle();

    await tester.tapAt(_cell(tester, _weeks - 1, 3));
    expect(tapped, isEmpty);
  });

  testWidgets('ignores days after the end', (tester) async {
    final tapped = <DateTime>[];
    await tester.pumpWidget(
      _app(
        CalendarHeatmap(
          end: DateTime(2026, 12, 9),
          weeks: _weeks,
          intensity: (_) => 0,
          weekdayLabels: _weekdays,
          monthLabel: (month) => 'm$month',
          onTapDay: tapped.add,
          dayLabel: _day,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tapAt(_cell(tester, _weeks - 1, 5));
    expect(tapped, isEmpty);
  });

  testWidgets('offers each day to screen readers', (tester) async {
    final tapped = <DateTime>[];
    await tester.pumpWidget(
      _app(_heatmap(onTap: tapped.add, isDisabled: (day) => day.day == 11)),
    );
    await tester.pumpAndSettle();

    expect(
      find.semantics.byLabel('12/10').evaluate().single,
      matchesSemantics(
        label: '12/10',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasSelectedState: true,
        isSelected: true,
        hasTapAction: true,
      ),
    );
    expect(
      find.semantics.byLabel('12/11').evaluate().single,
      matchesSemantics(
        label: '12/11',
        isButton: true,
        hasEnabledState: true,
        hasSelectedState: true,
      ),
    );

    tester.semantics.tap(find.semantics.byLabel('12/10'));
    await tester.pumpAndSettle();
    expect(tapped, [DateTime(2026, 12, 10)]);
  });

  testWidgets('a long press is offered to screen readers', (tester) async {
    final held = <DateTime>[];
    await tester.pumpWidget(_app(_heatmap(onLongPress: held.add)));
    await tester.pumpAndSettle();

    tester.semantics.longPress(find.semantics.byLabel('12/13'));
    await tester.pumpAndSettle();

    expect(held, [_end]);
  });

  testWidgets('is still when motion is reduced', (tester) async {
    final tapped = <DateTime>[];
    await tester.pumpWidget(_app(_heatmap(onTap: tapped.add), reduce: true));
    await tester.tapAt(_cell(tester, 0, 0));
    await tester.pump(const Duration(milliseconds: 50));

    expect(tapped, hasLength(1));
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('silent cells have no semantics without a label', (tester) async {
    await tester.pumpWidget(
      _app(
        CalendarHeatmap(
          end: _end,
          weeks: _weeks,
          intensity: (_) => 0.5,
          weekdayLabels: _weekdays,
          monthLabel: (month) => 'm$month',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(_painter(tester).semanticsBuilder, isNull);
  });

  testWidgets('tappable days need a label', (tester) async {
    await tester.pumpWidget(
      _app(
        CalendarHeatmap(
          end: _end,
          weeks: _weeks,
          intensity: (_) => 0,
          weekdayLabels: _weekdays,
          monthLabel: (month) => 'm$month',
          onTapDay: (_) {},
        ),
      ),
    );

    expect(tester.takeException(), isAssertionError);
  });
}
