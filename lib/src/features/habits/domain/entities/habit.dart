import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/core/utils/dates.dart';

part 'habit.freezed.dart';

/// Something to repeat on chosen weekdays, once or a number of times a day.
///
/// Days are kept as date keys, see [Dates.key].
@freezed
abstract class Habit with _$Habit {
  /// A habit.
  const factory({
    required String id,
    required String name,
    required DateTime createdAt,
    @Default('star') String iconKey,
    @Default(255) double hue,
    @Default('cookie9') String shapeKey,

    /// From [DateTime.monday] to [DateTime.sunday].
    @Default(<int>{1, 2, 3, 4, 5, 6, 7}) Set<int> weekdays,

    /// Days on which the target was reached.
    @Default(<String>{}) Set<String> completions,

    /// Times a day it takes to complete.
    @Default(1) int target,

    /// What a counter counts, such as glasses.
    @Default('') String unit,

    /// Count of the days started but not completed.
    @Default(<String, int>{}) Map<String, int> progress,

    /// Days taken off.
    @Default(<String>{}) Set<String> skips,

    /// Time to be reminded, in minutes after midnight.
    int? reminder,
  }) = _Habit;

  const new _();

  /// Reads the stored form.
  // A block body keeps freezed from generating its own serialization.
  factory fromJson(Map<String, Object?> json) {
    Iterable<Object> list(String key) =>
        (json[key] as List<Object?>? ?? const []).cast<Object>();
    final progress = json['progress'] as Map<Object?, Object?>? ?? const {};
    return Habit(
      id: json['id']! as String,
      name: json['name']! as String,
      iconKey: json['icon'] as String? ?? 'star',
      hue: (json['hue'] as num?)?.toDouble() ?? 255,
      shapeKey: json['shape'] as String? ?? 'cookie9',
      weekdays: {for (final day in list('weekdays')) (day as num).toInt()},
      completions: {...list('completions').cast<String>()},
      target: (json['target'] as num?)?.toInt() ?? 1,
      unit: json['unit'] as String? ?? '',
      progress: {
        for (final MapEntry(:key, :value) in progress.entries)
          key! as String: (value! as num).toInt(),
      },
      skips: {...list('skips').cast<String>()},
      reminder: (json['reminder'] as num?)?.toInt(),
      createdAt: DateTime.parse(json['createdAt']! as String),
    );
  }

  /// Whether it takes more than once a day.
  bool get isCounter => target > 1;

  /// Whether [day] is one of its weekdays.
  bool isScheduledOn(DateTime day) => weekdays.contains(day.weekday);

  /// Whether [day] was taken off.
  bool isSkippedOn(DateTime day) => skips.contains(Dates.key(day));

  /// Whether it is expected on [day].
  bool isDueOn(DateTime day) => isScheduledOn(day) && !isSkippedOn(day);

  /// Whether the target was reached on [day].
  bool isDoneOn(DateTime day) => completions.contains(Dates.key(day));

  /// Times done on [day].
  int countOn(DateTime day) {
    final key = Dates.key(day);
    return completions.contains(key) ? target : progress[key] ?? 0;
  }

  /// Share of the target reached on [day], from 0 to 1.
  double ratioOn(DateTime day) => countOn(day) / target;

  /// Sets the count of [day], limited to the target. Any count ends a day
  /// off.
  Habit withCount(DateTime day, int count) {
    final key = Dates.key(day);
    final limited = count.clamp(0, target);
    final done = {...completions}..remove(key);
    final partial = {...progress}..remove(key);
    if (limited >= target) {
      done.add(key);
    } else if (limited > 0) {
      partial[key] = limited;
    }
    return copyWith(
      completions: done,
      progress: partial,
      skips: limited > 0 ? ({...skips}..remove(key)) : skips,
    );
  }

  /// Completes [day], or clears it when already done.
  Habit toggled(DateTime day) => withCount(day, isDoneOn(day) ? 0 : target);

  /// Counts once more on [day], starting over after the target.
  Habit incremented(DateTime day) =>
      withCount(day, isDoneOn(day) ? 0 : countOn(day) + 1);

  /// Takes [day] off, clearing its count, or brings it back.
  Habit skipToggled(DateTime day) {
    final key = Dates.key(day);
    if (skips.contains(key)) return copyWith(skips: {...skips}..remove(key));
    return withCount(day, 0).copyWith(skips: {...skips, key});
  }

  /// The stored form. Empty optional values are left out.
  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'icon': iconKey,
    'hue': hue,
    'shape': shapeKey,
    'weekdays': weekdays.toList()..sort(),
    'completions': completions.toList()..sort(),
    if (target > 1) 'target': target,
    if (unit.isNotEmpty) 'unit': unit,
    if (progress.isNotEmpty) 'progress': progress,
    if (skips.isNotEmpty) 'skips': skips.toList()..sort(),
    'reminder': ?reminder,
    'createdAt': createdAt.toIso8601String(),
  };
}
