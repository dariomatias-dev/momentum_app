import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/today_hero.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/fixed_clock.dart';
import '../../../../../helpers/pump_with_data.dart';

Task _task(String id) =>
    Task(id: id, title: id, due: Dates.dayOf(testNow), createdAt: testNow);
Habit _habit(String id) => Habit(id: id, name: id, createdAt: testNow);

void main() {
  const hero = Scaffold(body: TodayHero());

  Finder pill(String label) => find.byWidgetPredicate(
    (widget) => widget is StatusPill && widget.label == label,
  );

  testWidgets('tells the progress and follows it without redrawing the '
      'card', (tester) async {
    final semantics = tester.ensureSemantics();
    final container = await pumpWithData(
      tester,
      hero,
      overrides: appDataOverrides(
        tasks: [_task('a'), _task('b'), _task('c')],
        habits: [_habit('h')],
      ),
    );
    expect(find.text('One step at a time.'), findsOneWidget);
    expect(pill('0 of 4 items'), findsOneWidget);
    final card = tester.widget<HeroSurface>(find.byType(HeroSurface));

    container.read(habitsViewModelProvider.notifier).toggleDay('h');
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(pill('1 of 4 items'), findsOneWidget);
    expect(find.text('1/4'), findsOneWidget);
    expect(find.text('You started! Every step counts.'), findsOneWidget);
    expect(
      find.semantics.byPredicate((node) => node.value == '25%'),
      findsWidgets,
    );
    expect(tester.widget<HeroSurface>(find.byType(HeroSurface)), same(card));
    semantics.dispose();
  });

  testWidgets('celebrates a complete day', (tester) async {
    final container = await pumpWithData(
      tester,
      hero,
      overrides: appDataOverrides(tasks: [_task('a')]),
    );

    container.read(tasksViewModelProvider.notifier).toggle('a');
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Day complete! You kept the rhythm.'), findsOneWidget);
    expect(
      tester.widget<ShapeConfetti>(find.byType(ShapeConfetti)).play,
      isTrue,
    );
    expect(
      tester.widget<HeroSurface>(find.byType(HeroSurface)).primaryShape,
      MShape.sunny,
    );
  });

  testWidgets('an empty day is a free one', (tester) async {
    await pumpWithData(tester, hero, overrides: appDataOverrides());

    expect(
      find.text('Nothing planned. A free day to get ahead.'),
      findsOneWidget,
    );
  });
}
