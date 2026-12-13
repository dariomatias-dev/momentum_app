import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/features/habits/data/mappers/habit_mapper.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';

void main() {
  final fixtures = [
    for (final item in jsonDecode(
      File('test/fixtures/v1/habits.json').readAsStringSync(),
    ) as List<Object?>)
      Habit.fromJson(item! as Map<String, Object?>),
  ];

  test('every fixture survives the database, in order', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    await database.habitDao.upsertAll([
      for (final (index, habit) in fixtures.indexed)
        HabitMapper.toRecord(habit, sortIndex: index),
    ]);
    final loaded = await database.habitDao.loadAll();

    expect(fixtures, isNotEmpty);
    expect(loaded.map(HabitMapper.toEntity), fixtures);
  });
}
