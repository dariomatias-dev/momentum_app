import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'habits_filter.freezed.dart';
part 'habits_filter.g.dart';

/// Which habits the list is about.
enum HabitStatusFilter {
  /// Every habit.
  all,

  /// The habits of today's weekday, days off included.
  today,

  /// The habits expected today and not done yet.
  pending,

  /// The habits done today.
  done,
}

/// What narrows the list of habits.
@freezed
abstract class HabitsFilter with _$HabitsFilter {
  /// Everything, unless said otherwise.
  const factory({
    @Default(HabitStatusFilter.all) HabitStatusFilter status,
    @Default('') String query,
  }) = _HabitsFilter;

  const new _();

  /// Whether habits may be hidden, which rules out reordering them.
  bool get isNarrowed =>
      status != HabitStatusFilter.all || query.trim().isNotEmpty;

  /// Whether [habit] passes on [day]. The search looks at the name, ignoring
  /// case.
  bool matches(Habit habit, DateTime day) {
    final wanted = query.trim().toLowerCase();
    if (!habit.name.toLowerCase().contains(wanted)) return false;
    return switch (status) {
      HabitStatusFilter.all => true,
      HabitStatusFilter.today => habit.isScheduledOn(day),
      HabitStatusFilter.pending => habit.isDueOn(day) && !habit.isDoneOn(day),
      HabitStatusFilter.done => habit.isDoneOn(day),
    };
  }
}

/// The filter chosen on the habits screen.
@Riverpod(keepAlive: true)
class HabitsFiltering extends _$HabitsFiltering {
  @override
  HabitsFilter build() => const HabitsFilter();

  /// Shows the habits of [status].
  void showStatus(HabitStatusFilter status) =>
      state = state.copyWith(status: status);

  /// Narrows to what matches [query].
  void search(String query) => state = state.copyWith(query: query);
}
