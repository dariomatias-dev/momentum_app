import 'package:momentum/src/core/database/database_providers.dart';
import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/features/habits/data/repositories/habit_repository_impl.dart';
import 'package:momentum/src/features/habits/domain/repositories/habit_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'habit_data_providers.g.dart';

/// Where the app keeps its habits.
@Riverpod(keepAlive: true)
HabitRepository habitRepository(Ref ref) => HabitRepositoryImpl(
  ref.watch(appDatabaseProvider).habitDao,
  ref.watch(errorReporterProvider),
);
