/// Calendar date math of the domain.
///
/// A date is a local [DateTime] at midnight. The functions count calendar
/// days, never spans of 24 hours, so daylight saving changes don't shift
/// them.
abstract final class Dates {
  /// [date] without its time.
  static DateTime dayOf(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// The day [days] after [date].
  static DateTime addDays(DateTime date, int days) =>
      DateTime(date.year, date.month, date.day + days);

  /// Whether both fall on the same day.
  static bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Days from [from] to [to], negative when [to] is earlier.
  static int daysBetween(DateTime from, DateTime to) {
    // In UTC every day has 24 hours.
    DateTime utc(DateTime date) =>
        DateTime.utc(date.year, date.month, date.day);
    return utc(to).difference(utc(from)).inDays;
  }

  /// Monday of the ISO week of [date].
  static DateTime startOfWeek(DateTime date) =>
      addDays(date, DateTime.monday - date.weekday);

  /// `yyyy-MM-dd`, the form dates are stored in.
  static String key(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  /// The date of a [key].
  static DateTime parseKey(String key) {
    final [year, month, day] = key.split('-').map(int.parse).toList();
    return DateTime(year, month, day);
  }
}
