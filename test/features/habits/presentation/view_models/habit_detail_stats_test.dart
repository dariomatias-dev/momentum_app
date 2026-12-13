import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_detail_stats.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';

final DateTime _today = Dates.dayOf(testNow);

String _ago(int days) => Dates.key(Dates.addDays(_today, -days));

Habit _habit(String id, {Set<String> completions = const {}}) => Habit(
  id: id,
  name: id,
  createdAt: Dates.addDays(_today, -99).add(const Duration(hours: 15)),
  completions: completions,
);

void main() {
  // Three in a row up to yesterday, five in a row further back, and one day
  // just outside the eight weeks.
  final read = _habit(
    'read',
    completions: {
      for (final back in [1, 2, 3, 10, 11, 12, 13, 14, 56]) _ago(back),
    },
  );

  Future<ProviderContainer> load() async {
    final container = ProviderContainer(
      overrides: appDataOverrides(habits: [read, _habit('run')]),
    );
    addTearDown(container.dispose);
    await container.read(appDataProvider.future);
    return container;
  }

  test('derives the numbers of the detail page', () async {
    final container = await load();
    final stats = container.read(habitDetailStatsProvider('read'))!;

    expect(stats.today, _today);
    expect(stats.created, Dates.addDays(_today, -99));
    expect(stats.doneToday, isFalse);
    expect(stats.skippedToday, isFalse);
    expect(stats.currentStreak, 3);
    expect(stats.bestStreak, 5);
    // Eight of the thirty days, today not counted until done.
    expect(stats.rate30, closeTo(8 / 29, 0.001));
    // testNow is a Tuesday; Monday comes first.
    expect(stats.perWeekday, [1, 1, 1, 1, 1, 2, 1]);
  });

  test('changes only when its habit does', () async {
    final container = await load();
    final seen = <HabitDetailStats?>[];
    container.listen(
      habitDetailStatsProvider('read'),
      (_, next) => seen.add(next),
    );
    final habits = container.read(habitsViewModelProvider.notifier)
      ..toggleDay('run');
    await container.pump();
    expect(seen, isEmpty);

    habits.toggleDay('read');
    await container.pump();
    expect(seen.single!.doneToday, isTrue);
    expect(seen.single!.currentStreak, 4);
  });

  test('there is nothing for a habit that is gone', () async {
    final container = await load();

    expect(container.read(habitDetailStatsProvider('none')), isNull);
  });
}
