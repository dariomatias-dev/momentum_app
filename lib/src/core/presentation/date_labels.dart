import 'package:intl/intl.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';

/// Dates, times and repetitions as shown to the user.
extension DateLabels on AppLocalizations {
  /// The short name of a [weekday], from [DateTime.monday].
  String weekdayShort(int weekday) => [
    weekdayShortMonday,
    weekdayShortTuesday,
    weekdayShortWednesday,
    weekdayShortThursday,
    weekdayShortFriday,
    weekdayShortSaturday,
    weekdayShortSunday,
  ][weekday - 1];

  /// The full name of a [weekday], from [DateTime.monday].
  String weekdayLong(int weekday) => [
    weekdayLongMonday,
    weekdayLongTuesday,
    weekdayLongWednesday,
    weekdayLongThursday,
    weekdayLongFriday,
    weekdayLongSaturday,
    weekdayLongSunday,
  ][weekday - 1];

  /// The single letter of a [weekday], from [DateTime.monday].
  String weekdayLetter(int weekday) => [
    weekdayLetterMonday,
    weekdayLetterTuesday,
    weekdayLetterWednesday,
    weekdayLetterThursday,
    weekdayLetterFriday,
    weekdayLetterSaturday,
    weekdayLetterSunday,
  ][weekday - 1];

  /// The abbreviated name of [month], from 1 to 12.
  String monthShort(int month) => [
    monthShortJanuary,
    monthShortFebruary,
    monthShortMarch,
    monthShortApril,
    monthShortMay,
    monthShortJune,
    monthShortJuly,
    monthShortAugust,
    monthShortSeptember,
    monthShortOctober,
    monthShortNovember,
    monthShortDecember,
  ][month - 1];

  /// [day] with its abbreviated month, as in "12 Nov".
  String dayMonth(DateTime day) => dateDayMonth(day.day, monthShort(day.month));

  /// [day] in full, for the head of the day.
  String heroDate(DateTime day) =>
      _capitalized(DateFormat.MMMMEEEEd(localeName).format(day));

  /// [day] as seen from [now]: today, a day around it, or its date.
  String relativeDay(DateTime day, {required DateTime now}) {
    final away = Dates.daysBetween(now, day);
    return switch (away) {
      0 => dayToday,
      1 => dayTomorrow,
      -1 => dayYesterday,
      > 1 && < 7 => _capitalized(DateFormat.EEEE(localeName).format(day)),
      < -1 && > -7 => dayDaysAgo(-away),
      _ => DateFormat(dateShortPattern, localeName).format(day),
    };
  }

  /// The greeting for the hour of [now].
  String greeting(DateTime now) => switch (now.hour) {
    < 5 => greetingDawn,
    < 12 => greetingMorning,
    < 18 => greetingAfternoon,
    _ => greetingEvening,
  };

  /// How [recurrence] repeats.
  String recurrence(Recurrence recurrence) => switch (recurrence) {
    DailyRecurrence() => recurrenceDaily,
    WeeklyRecurrence(:final weekdays) => _weekly(weekdays),
    MonthlyRecurrence(:final monthDay) => recurrenceMonthly(monthDay),
  };

  String _weekly(Set<int> weekdays) {
    if (weekdays.length == DateTime.daysPerWeek) return recurrenceDaily;
    final workDays =
        weekdays.length == 5 &&
        !weekdays.contains(DateTime.saturday) &&
        !weekdays.contains(DateTime.sunday);
    if (workDays) return recurrenceWeekdays;
    final sorted = weekdays.toList()..sort();
    return recurrenceWeekly(sorted.map(weekdayShort).join(', '));
  }

  /// The days a habit is kept on.
  String habitSchedule(Set<int> weekdays) {
    if (weekdays.length == DateTime.daysPerWeek) return habitScheduleEveryDay;
    const weekend = {DateTime.saturday, DateTime.sunday};
    if (weekdays.length == weekend.length && weekdays.containsAll(weekend)) {
      return habitScheduleWeekends;
    }
    if (weekdays.length == 5 && !weekdays.any(weekend.contains)) {
      return recurrenceWeekdays;
    }
    final sorted = weekdays.toList()..sort();
    return sorted.map(weekdayShort).join(' · ');
  }
}

/// "08:30" for [minutes] after midnight.
String clockLabel(int minutes) =>
    '${(minutes ~/ 60).toString().padLeft(2, '0')}:'
    '${(minutes % 60).toString().padLeft(2, '0')}';

String _capitalized(String text) =>
    text.substring(0, 1).toUpperCase() + text.substring(1);
