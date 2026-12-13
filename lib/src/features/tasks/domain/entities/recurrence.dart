import 'package:freezed_annotation/freezed_annotation.dart';

part 'recurrence.freezed.dart';

/// How a task repeats after being completed.
@freezed
sealed class Recurrence with _$Recurrence {
  const new _();

  /// Every day.
  const factory daily() = DailyRecurrence;

  /// On the given weekdays, from [DateTime.monday] to [DateTime.sunday].
  const factory weekly(Set<int> weekdays) = WeeklyRecurrence;

  /// On a day of each month.
  const factory monthly(int monthDay) = MonthlyRecurrence;

  /// Reads the stored form; anything unknown means no recurrence.
  static Recurrence? fromJson(Object? json) {
    if (json is! Map) return null;
    return switch (json['kind']) {
      'daily' => const Recurrence.daily(),
      'weekly' => Recurrence.weekly({
        for (final day in (json['weekdays'] as List<Object?>? ?? const []))
          (day! as num).toInt(),
      }),
      'monthly' => Recurrence.monthly((json['monthDay'] as num?)?.toInt() ?? 1),
      _ => null,
    };
  }

  /// The stored form.
  Map<String, Object?> toJson() => switch (this) {
    DailyRecurrence() => {'kind': 'daily'},
    WeeklyRecurrence(:final weekdays) => {
      'kind': 'weekly',
      'weekdays': weekdays.toList()..sort(),
    },
    MonthlyRecurrence(:final monthDay) => {
      'kind': 'monthly',
      'monthDay': monthDay,
    },
  };
}
