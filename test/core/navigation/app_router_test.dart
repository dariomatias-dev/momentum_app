import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/navigation/app_router.dart';
import 'package:momentum/src/core/navigation/navigators/habit_detail_navigator.dart';
import 'package:momentum/src/core/navigation/navigators/home_navigator.dart';
import 'package:momentum/src/core/navigation/navigators/settings_navigator.dart';
import 'package:momentum/src/core/shell/home_shell.dart';
import 'package:momentum/src/features/habits/data/providers/habit_data_providers.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/screens/habit_detail_screen.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';

import '../../helpers/fake_habit_repository.dart';
import '../../helpers/fake_task_repository.dart';

void main() {
  late ProviderContainer container;

  Future<void> pump(WidgetTester tester) async {
    container = ProviderContainer(
      overrides: [
        taskRepositoryProvider.overrideWithValue(FakeTaskRepository()),
        habitRepositoryProvider.overrideWithValue(
          FakeHabitRepository([
            Habit(id: 'abc', name: 'x', createdAt: DateTime(2026)),
          ]),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MomentumApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> go(WidgetTester tester, String location) async {
    container.read(appRouterProvider).go(location);
    await tester.pumpAndSettle();
  }

  BuildContext at(WidgetTester tester, Key screen) =>
      tester.element(find.byKey(screen));

  BuildContext home(WidgetTester tester) =>
      tester.element(find.byType(HomeShell));

  testWidgets('each address opens its screen', (tester) async {
    await pump(tester);
    expect(find.byType(HomeShell), findsOneWidget);

    await go(tester, '/settings');
    expect(find.byKey(SettingsRoute.screenKey), findsOneWidget);

    await go(tester, '/habits/abc');
    expect(find.byType(HabitDetailScreen), findsOneWidget);
  });

  testWidgets('a missing habit or an unknown address goes home', (
    tester,
  ) async {
    await pump(tester);

    for (final location in ['/habits/gone', '/nowhere']) {
      await go(tester, '/settings');
      await go(tester, location);

      expect(find.byType(HomeShell), findsOneWidget);
      expect(find.byType(HabitDetailScreen), findsNothing);
    }
  });

  testWidgets('the navigators open over the home and come back', (
    tester,
  ) async {
    await pump(tester);

    unawaited(SettingsNavigator.openSettings(home(tester)));
    await tester.pumpAndSettle();
    expect(find.byKey(SettingsRoute.screenKey), findsOneWidget);

    HomeNavigator.goToHome(at(tester, SettingsRoute.screenKey));
    await tester.pumpAndSettle();
    expect(find.byKey(SettingsRoute.screenKey), findsNothing);

    unawaited(HabitDetailNavigator.openHabit(home(tester), 'abc'));
    await tester.pumpAndSettle();
    expect(find.byType(HabitDetailScreen), findsOneWidget);
  });

  testWidgets('the header button opens the settings', (tester) async {
    await pump(tester);

    await tester.tap(find.byIcon(Icons.tune_rounded));
    await tester.pumpAndSettle();

    expect(find.byKey(SettingsRoute.screenKey), findsOneWidget);
  });
}
