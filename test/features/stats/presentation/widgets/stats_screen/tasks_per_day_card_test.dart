import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/tasks_per_day_card.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  // A Tuesday.
  final today = DateTime(2026, 12, 8);

  Future<void> pump(WidgetTester tester) async {
    await pumpApp(
      tester,
      Scaffold(
        body: TasksPerDayCard(week: const [0, 0, 0, 0, 1, 3, 2], today: today),
      ),
    );
    await tester.pumpAndSettle();
  }

  SpringBarChart chart(WidgetTester tester) =>
      tester.widget<SpringBarChart>(find.byType(SpringBarChart));

  testWidgets('charts the week, today picked', (tester) async {
    await pump(tester);

    expect(chart(tester).values, [0, 0, 0, 0, 1, 3, 2]);
    expect(chart(tester).labels, ['W', 'T', 'F', 'S', 'S', 'M', 'T']);
    expect(chart(tester).highlight, 6);
    expect(find.text('Today, 2 tasks completed'), findsOneWidget);
  });

  testWidgets('the caption follows the picked day', (tester) async {
    await pump(tester);

    chart(tester).onSelected!(4);
    await tester.pumpAndSettle();
    expect(find.text('Sunday, 1 task completed'), findsOneWidget);

    chart(tester).onSelected!(0);
    await tester.pumpAndSettle();
    expect(find.text('Wednesday, no task completed'), findsOneWidget);
  });
}
