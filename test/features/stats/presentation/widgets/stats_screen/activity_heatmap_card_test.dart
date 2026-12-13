import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/activity_heatmap_card.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  // A Tuesday.
  final today = DateTime(2026, 12, 8);

  Future<void> pump(WidgetTester tester, {int? bestWeekday}) async {
    await pumpApp(
      tester,
      Scaffold(
        body: ActivityHeatmapCard(
          today: today,
          weeks: 18,
          activityOn: (day) => day == today ? 2 : 0,
          intensity: (day) => day == today ? 1 : 0,
          bestWeekday: bestWeekday,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  CalendarHeatmap heatmap(WidgetTester tester) =>
      tester.widget<CalendarHeatmap>(find.byType(CalendarHeatmap));

  testWidgets('shows the weeks with a legend and the best weekday', (
    tester,
  ) async {
    await pump(tester, bestWeekday: DateTime.monday);

    expect(heatmap(tester).weeks, 18);
    expect(heatmap(tester).onTapDay, isNull);
    expect(find.text('Less'), findsOneWidget);
    expect(find.text('More'), findsOneWidget);
    expect(
      find.text('Your most productive day is usually Monday.'),
      findsOneWidget,
    );
  });

  testWidgets('describes each day to screen readers', (tester) async {
    await pump(tester);
    final label = heatmap(tester).dayLabel!;

    expect(label(today), 'Dec 8, 2 completions');
    expect(label(DateTime(2026, 12, 7)), 'Dec 7, nothing done');
    expect(find.byType(IconLabel), findsNothing);
  });
}
