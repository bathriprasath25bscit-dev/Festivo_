import '../models/festival.dart';
import 'festival_repository.dart';

/// Date and calendar helper utilities for monthly and yearly Tamil festival views.
abstract final class FestivalCalendarService {
  static const List<String> monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static const List<String> shortMonthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String> weekdayLabels = [
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
  ];

  static const List<int> availableYears = [2025, 2026, 2027, 2028, 2029, 2030];

  /// Returns the number of days in [month] (1-12) for [year].
  static int daysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  /// Returns the Sunday-based weekday index (0 = Sun .. 6 = Sat) of the 1st of [month].
  static int firstWeekdayOffset(int year, int month) {
    final weekday = DateTime(year, month, 1).weekday; // Mon=1 .. Sun=7
    return weekday % 7;
  }

  /// Steps one month backward, wrapping January to December of the previous year.
  static ({int year, int month}) previousMonth(int year, int month) {
    if (month <= 1) {
      return (year: year - 1, month: 12);
    }
    return (year: year, month: month - 1);
  }

  /// Steps one month forward, wrapping December to January of the next year.
  static ({int year, int month}) nextMonth(int year, int month) {
    if (month >= 12) {
      return (year: year + 1, month: 1);
    }
    return (year: year, month: month + 1);
  }

  /// Returns all festivals occurring in [month] (1-12), sorted by day.
  static List<Festival> festivalsInMonth(int year, int month) {
    final list = FestivalRepository.festivals
        .where((festival) => festival.month == month)
        .toList();
    list.sort((a, b) => a.day.compareTo(b.day));
    return list;
  }

  /// Maps day-of-month (1..daysInMonth) to festivals starting on that day.
  static Map<int, List<Festival>> festivalsByDayInMonth(int year, int month) {
    final map = <int, List<Festival>>{};
    for (final festival in festivalsInMonth(year, month)) {
      map.putIfAbsent(festival.day, () => <Festival>[]).add(festival);
    }
    return map;
  }

  /// Maps month (1..12) to festivals occurring in that month for [year].
  static Map<int, List<Festival>> festivalsByMonthInYear(int year) {
    return {
      for (var m = 1; m <= 12; m++) m: festivalsInMonth(year, m),
    };
  }

  /// Returns festivals in [reference]'s year that are ongoing or upcoming, sorted soonest first.
  static List<Festival> upcomingInYear(DateTime reference) {
    final list = FestivalRepository.festivals
        .where((f) => !f.isCompletedInYear(reference))
        .toList();
    list.sort((a, b) => a.daysUntil(reference).compareTo(b.daysUntil(reference)));
    return list;
  }

  /// Returns festivals in [reference]'s year that have already completed, most recent first.
  static List<Festival> completedInYear(DateTime reference) {
    final list = FestivalRepository.festivals
        .where((f) => f.isCompletedInYear(reference))
        .toList();
    list.sort(
      (a, b) => b.endDateForYear(reference.year).compareTo(a.endDateForYear(reference.year)),
    );
    return list;
  }

  /// Formats a [DateTime] as e.g. "Jan 14, 2027".
  static String formatShortDate(DateTime date) {
    return '${shortMonthNames[date.month - 1]} ${date.day}, ${date.year}';
  }
}
