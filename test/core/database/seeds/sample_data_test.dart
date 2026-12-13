import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/database/seeds/sample_data.dart';
import 'package:momentum/src/core/presentation/sample_texts.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';

import '../../../helpers/fixed_clock.dart';
import '../../../helpers/sequential_id_generator.dart';

SampleData _sample([String language = 'en']) => SampleData(
  now: testNow,
  ids: SequentialIdGenerator(),
  texts: sampleTexts(lookupAppLocalizations(Locale(language))),
);

void main() {
  test('the same instant gives the same content', () {
    expect(_sample().tasks(), _sample().tasks());
    expect(_sample().habits(), _sample().habits());
  });

  test('five habits with history up to yesterday', () {
    final habits = _sample().habits();

    expect(habits.map((habit) => habit.name), [
      'Drink water',
      'Read 20 pages',
      'Meditate',
      'Work out',
      'No phone after 10 pm',
    ]);
    for (final habit in habits) {
      expect(habit.completions, isNotEmpty);
      expect(habit.isDoneOn(testNow), isFalse);
      expect(
        habit.completions
            .map(Dates.parseKey)
            .every((day) => habit.weekdays.contains(day.weekday)),
        isTrue,
      );
    }
    expect(habits.first.countOn(testNow), 5);
  });

  test('open tasks first, then two months of finished ones', () {
    final tasks = _sample().tasks();
    final open = tasks.where((task) => !task.isDone);

    expect(open, hasLength(9));
    expect(tasks.length, greaterThan(60));
    expect(tasks.first.subtasks.map((item) => item.done), [true, false, false]);
    expect(open.map((task) => task.recurrence).nonNulls, [
      const Recurrence.weekly({3}),
      const Recurrence.monthly(11),
    ]);
    expect(
      tasks.skip(10).every((task) => task.isDone && task.due != null),
      isTrue,
    );
    expect({for (final task in tasks) task.id}, hasLength(tasks.length));
  });

  test('is written in the language asked for', () {
    final titles = {
      for (final locale in AppLocalizations.supportedLocales)
        _sample(locale.languageCode).tasks().first.title,
    };

    expect(titles, hasLength(AppLocalizations.supportedLocales.length));
  });
}
