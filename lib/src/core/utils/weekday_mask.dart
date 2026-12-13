/// Stores weekdays, from [DateTime.monday] to [DateTime.sunday], in the bits
/// of an integer: bit 0 is Monday.
abstract final class WeekdayMask {
  /// The bits of [weekdays].
  static int encode(Set<int> weekdays) =>
      weekdays.fold(0, (mask, day) => mask | 1 << (day - 1));

  /// The weekdays of [mask].
  static Set<int> decode(int mask) => {
    for (var day = DateTime.monday; day <= DateTime.sunday; day++)
      if (mask & 1 << (day - 1) != 0) day,
  };
}
