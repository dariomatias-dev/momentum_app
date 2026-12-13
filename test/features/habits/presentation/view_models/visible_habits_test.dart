import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_filter.dart';
import 'package:momentum/src/features/habits/presentation/view_models/visible_habits.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';

final DateTime _today = Dates.dayOf(testNow);

Habit _habit(
  String id, {
  Set<int> weekdays = const {1, 2, 3, 4, 5, 6, 7},
  bool done = false,
  bool off = false,
}) => Habit(
  id: id,
  name: id,
  createdAt: _today,
  weekdays: weekdays,
  completions: done ? {Dates.key(_today)} : const {},
  skips: off ? {Dates.key(_today)} : const {},
);

void main() {
  // testNow is a Tuesday.
  final habits = [
    _habit('Read'),
    _habit('Run', done: true),
    _habit('Rest', off: true),
    _habit('Church', weekdays: {DateTime.sunday}),
  ];

  List<String> show(HabitsFilter filter, [DateTime? day]) => [
    for (final habit in filterHabits(habits, filter, day ?? _today)) habit.id,
  ];

  test('each status shows its habits', () {
    expect(
      {
        for (final status in HabitStatusFilter.values)
          status: show(HabitsFilter(status: status)),
      },
      {
        HabitStatusFilter.all: ['Read', 'Run', 'Rest', 'Church'],
        HabitStatusFilter.today: ['Read', 'Run', 'Rest'],
        HabitStatusFilter.pending: ['Read'],
        HabitStatusFilter.done: ['Run'],
      },
    );
  });

  test('a weekday habit is not pending on a Saturday', () {
    final work = _habit('Work', weekdays: {1, 2, 3, 4, 5});
    final saturday = DateTime(2026, 12, 12);

    for (final status in [HabitStatusFilter.today, HabitStatusFilter.pending]) {
      expect(
        filterHabits([work], HabitsFilter(status: status), saturday),
        isEmpty,
      );
    }
  });

  test('the search looks at the name, ignoring case and spaces', () {
    expect(show(const HabitsFilter(query: '  rE ')), ['Read', 'Rest']);
  });

  test('a filter or a search narrows the list', () {
    expect(const HabitsFilter().isNarrowed, isFalse);
    expect(const HabitsFilter(query: ' ').isNarrowed, isFalse);
    expect(const HabitsFilter(query: 'a').isNarrowed, isTrue);
    expect(
      const HabitsFilter(status: HabitStatusFilter.done).isNarrowed,
      isTrue,
    );
  });

  test('the list follows the habits and the chosen filter', () async {
    final container = ProviderContainer(
      overrides: appDataOverrides(habits: habits),
    );
    addTearDown(container.dispose);
    container.listen(visibleHabitsProvider, (_, _) {});
    await container.read(appDataProvider.future);
    final filtering = container.read(habitsFilteringProvider.notifier);
    List<String> visible() => [
      for (final habit in container.read(visibleHabitsProvider)) habit.id,
    ];

    expect(visible(), hasLength(4));
    filtering.showStatus(HabitStatusFilter.today);
    expect(visible(), ['Read', 'Run', 'Rest']);
    filtering.search('ru');
    expect(visible(), ['Run']);
  });
}
