import 'package:flutter_test/flutter_test.dart';

import 'package:festivo/models/festival.dart';
import 'package:festivo/services/festival_calendar_service.dart';
import 'package:festivo/services/festival_repository.dart';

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

  test('Festival status and yearly countdown calculations handle ongoing, upcoming, and completed', () {
    final pongal = FestivalRepository.byId('pongal')!;

    // Before Pongal 2026
    expect(pongal.statusOn(DateTime(2026, 1, 10)), FestivalStatus.upcoming);
    expect(pongal.daysUntil(DateTime(2026, 1, 10)), 4);

    // During 4-day Pongal (Jan 14 - Jan 17)
    expect(pongal.statusOn(DateTime(2026, 1, 16)), FestivalStatus.ongoing);
    expect(pongal.daysUntil(DateTime(2026, 1, 16)), 0);

    // After Pongal 2026 -> completed in 2026, next occurrence rolls to Jan 14, 2027
    final dec31 = DateTime(2026, 12, 31);
    expect(pongal.statusOn(dec31), FestivalStatus.completed);
    expect(pongal.nextOccurrence(dec31), DateTime(2027, 1, 14));
    expect(pongal.daysUntil(dec31), 14);

    // On Dec 31, 2026, all 10 festivals in 2026 are completed and upcomingInYear is empty
    expect(FestivalCalendarService.completedInYear(dec31).length, 10);
    expect(FestivalCalendarService.upcomingInYear(dec31), isEmpty);
  });
}
