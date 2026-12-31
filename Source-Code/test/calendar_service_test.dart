import 'package:flutter_test/flutter_test.dart';

import 'package:festivo/services/festival_calendar_service.dart';

void main() {
  test('FestivalCalendarService computes month lengths and leap years', () {
    expect(FestivalCalendarService.daysInMonth(2026, 2), 28);
    expect(FestivalCalendarService.daysInMonth(2028, 2), 29);
    expect(FestivalCalendarService.daysInMonth(2026, 1), 31);
    expect(FestivalCalendarService.daysInMonth(2026, 4), 30);
  });

  test('FestivalCalendarService handles month navigation wrap-around', () {
    final prev = FestivalCalendarService.previousMonth(2026, 1);
    expect(prev.year, 2025);
    expect(prev.month, 12);

    final next = FestivalCalendarService.nextMonth(2026, 12);
    expect(next.year, 2027);
    expect(next.month, 1);
  });

  test('FestivalCalendarService groups festivals by month and year', () {
    final janFestivals = FestivalCalendarService.festivalsInMonth(2026, 1);
    expect(janFestivals.map((f) => f.id), contains('pongal'));

    final octByDay = FestivalCalendarService.festivalsByDayInMonth(2026, 10);
    expect(octByDay[11]?.first.id, 'navaratri');
    expect(octByDay[29]?.first.id, 'deepavali');

    final yearly = FestivalCalendarService.festivalsByMonthInYear(2026);
    expect(yearly.length, 12);
    expect(yearly[4]?.map((f) => f.id), containsAll(['puthandu', 'chithirai_thiruvizha']));
  });
}
