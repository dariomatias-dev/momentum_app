import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievement_watcher.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';
import '../../../../helpers/pump_with_data.dart';

Habit _habit(String id) => Habit(id: id, name: id, createdAt: testNow);

void main() {
  late List<String> celebrated;
  setUp(() => celebrated = []);

  Widget watcher() => AchievementWatcher(
    onUnlocked: (_, achievement) => celebrated.add(achievement.id),
    child: const Text('app'),
  );

  bool falling(WidgetTester tester) =>
      tester.widget<ShapeConfetti>(find.byType(ShapeConfetti)).play;

  testWidgets('celebrates a new achievement once', (tester) async {
    final container = await pumpWithData(
      tester,
      watcher(),
      overrides: appDataOverrides(habits: [_habit('a'), _habit('b')]),
    );
    final habits = container.read(habitsViewModelProvider.notifier)
      ..add(_habit('c'));

    // Not before the changes settle.
    await tester.pump(const Duration(milliseconds: 500));
    expect(celebrated, isEmpty);
    await tester.pump(AchievementWatcher.settle);

    expect(celebrated, ['habits3']);
    expect(falling(tester), isTrue);
    expect(container.read(currentSettingsProvider).seenAchievements, {
      'habits3',
    });

    await tester.pump(AchievementWatcher.celebration);
    expect(falling(tester), isFalse);

    habits.add(_habit('d'));
    await tester.pump(AchievementWatcher.settle);
    expect(celebrated, ['habits3']);
  });

  testWidgets('takes what was already reached silently', (tester) async {
    final container = await pumpWithData(
      tester,
      watcher(),
      overrides: appDataOverrides(
        habits: [_habit('a'), _habit('b'), _habit('c')],
      ),
    );

    expect(container.read(currentSettingsProvider).seenAchievements, {
      'habits3',
    });
    expect(celebrated, isEmpty);
    expect(falling(tester), isFalse);
  });
}
