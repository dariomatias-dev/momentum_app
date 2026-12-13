import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievement_badge.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievements_grid.dart';

import '../../../../helpers/pump_app.dart';
import '../../../../helpers/use_window.dart';

void main() {
  const reached = Achievement(Milestone.habits3, 3);
  const under = Achievement(Milestone.tasks10, 4);

  Future<void> pump(WidgetTester tester, Size size) async {
    useWindow(tester, size);
    await pumpApp(
      tester,
      const Scaffold(
        body: SingleChildScrollView(
          child: AchievementsGrid(achievements: [reached, under, under, under]),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('tells a reached milestone from a locked one', (tester) async {
    await pump(tester, phoneWindow);

    expect(find.text('Routine set'), findsOneWidget);
    expect(find.text('Unlocked'), findsOneWidget);
    expect(find.text('4/10'), findsNWidgets(3));
    expect(find.byIcon(Icons.lock_rounded), findsNWidgets(3));
    expect(find.byType(CircularProgressIndicator), findsNWidgets(3));
    expect(
      find.bySemanticsLabel('Routine set, Create 3 habits. Unlocked'),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel('First steps, Complete 10 tasks. 4 of 10'),
      findsNWidgets(3),
    );
  });

  testWidgets('has three columns on a phone and four on wider ones', (
    tester,
  ) async {
    int firstRow() {
      final top = tester.getTopLeft(find.byType(AchievementBadge).first).dy;
      return [
        for (var i = 0; i < 4; i++)
          if (tester.getTopLeft(find.byType(AchievementBadge).at(i)).dy == top)
            i,
      ].length;
    }

    await pump(tester, phoneWindow);
    expect(firstRow(), 3);

    await pump(tester, const Size(700, 900));
    expect(firstRow(), 4);
  });
}
