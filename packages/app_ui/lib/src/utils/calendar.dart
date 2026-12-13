/// Date math for calendar views.
///
/// It counts calendar days, not spans of 24 hours, so daylight saving changes
/// don't shift dates.
abstract final class Calendar {
  /// [date] at midnight.
  static DateTime dayOf(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// The day [days] after [date], at midnight.
  static DateTime addDays(DateTime date, int days) =>
      DateTime(date.year, date.month, date.day + days);

  /// Monday of the week of [date].
  static DateTime startOfWeek(DateTime date) =>
      addDays(date, -(date.weekday - DateTime.monday));

  /// Whether both fall on the same day.
  static bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
