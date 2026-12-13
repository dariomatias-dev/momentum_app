import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/categories_card.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  Future<void> pump(
    WidgetTester tester, [
    Map<TaskCategory, int> done = const {},
  ]) async {
    await pumpApp(
      tester,
      Scaffold(
        body: CategoriesCard(
          categories: {
            for (final category in TaskCategory.values)
              category: done[category] ?? 0,
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('totals the tasks and names the categories with any', (
    tester,
  ) async {
    await pump(tester, {TaskCategory.work: 3, TaskCategory.home: 1});

    expect(find.text('4 tasks completed'), findsOneWidget);
    expect(find.text('Work 3'), findsOneWidget);
    expect(find.text('Home 1'), findsOneWidget);
    expect(find.textContaining('Study'), findsNothing);
    expect(
      [
        for (final (value, _)
            in tester.widget<StackedBar>(find.byType(StackedBar)).parts)
          value,
      ],
      [0, 3, 0, 0, 1, 0],
    );
  });

  testWidgets('says when nothing was completed', (tester) async {
    await pump(tester);

    expect(find.text('Nothing completed yet'), findsOneWidget);
    expect(find.byType(Icon), findsNothing);
  });
}
