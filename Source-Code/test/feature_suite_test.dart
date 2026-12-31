import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:festivo/app.dart';
import 'package:festivo/models/festival.dart';
import 'package:festivo/providers/festivo_controller.dart';
import 'package:festivo/routes/app_routes.dart';
import 'package:festivo/services/festival_calendar_service.dart';
import 'package:festivo/services/festival_repository.dart';
import 'package:festivo/widgets/countdown_card.dart';

void main() {
  group('Navigation unit & widget tests', () {
    test('AppRoutes.onGenerateRoute rejects invalid argument types', () {
      final controller = FestivoController();
      final badRoute = AppRoutes.onGenerateRoute(
        const RouteSettings(name: AppRoutes.festivalDetail, arguments: 'invalid'),
        controller: controller,
      );
      expect(badRoute, isNull);
      controller.dispose();
    });

    testWidgets('Wide NavigationRail navigates across all 5 destinations', (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.physicalSize = const Size(1100, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const FestivoApp());
      await tester.pumpAndSettle();

      final rail = find.byType(NavigationRail);
      expect(rail, findsOneWidget);

      await tester.tap(find.descendant(of: rail, matching: find.text('Festivals')));
      await tester.pumpAndSettle();
      expect(find.text('Tamil Festivals'), findsOneWidget);

      await tester.tap(find.descendant(of: rail, matching: find.text('Calendar')));
      await tester.pumpAndSettle();
      expect(find.text('Celebration Dates'), findsOneWidget);

      await tester.tap(find.descendant(of: rail, matching: find.text('Activities')));
      await tester.pumpAndSettle();
      expect(find.text('Activity Planner'), findsOneWidget);

      await tester.tap(find.descendant(of: rail, matching: find.text('Profile')));
      await tester.pumpAndSettle();
      expect(find.text('Cultural Profile'), findsOneWidget);
    });
  });

  group('Calendar unit & widget tests', () {
    test('FestivalCalendarService computes weekday offset and mid-year stepping', () {
      // Jan 1, 2026 is Thursday -> Sunday-based offset is 4
      expect(FestivalCalendarService.firstWeekdayOffset(2026, 1), 4);
      final midPrev = FestivalCalendarService.previousMonth(2026, 6);
      expect(midPrev, (year: 2026, month: 5));
      final midNext = FestivalCalendarService.nextMonth(2026, 6);
      expect(midNext, (year: 2026, month: 7));
    });

    testWidgets('Calendar steps backward across year boundary and opens festival from grid',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const FestivoApp());
      await tester.pumpAndSettle();

      final navBar = find.byType(NavigationBar);
      await tester.tap(find.descendant(of: navBar, matching: find.text('Calendar')));
      await tester.pumpAndSettle();

      // Jump to January 2026 via Yearly view
      await tester.tap(find.text('Yearly'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('January'));
      await tester.pumpAndSettle();
      expect(find.text('January 2026'), findsOneWidget);

      // Step backward to December 2025
      await tester.tap(find.byTooltip('Previous month'));
      await tester.pumpAndSettle();
      expect(find.text('December 2025'), findsOneWidget);

      // Step forward back to January 2026 and tap day 14 (Thai Pongal) in grid
      await tester.tap(find.byTooltip('Next month'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('14').first);
      await tester.pumpAndSettle();
      expect(find.text('Cultural Significance'), findsOneWidget);
    });
  });

  group('Countdown unit & widget tests', () {
    test('Mid-year upcomingInYear and completedInYear partition festivals accurately', () {
      final aug1 = DateTime(2026, 8, 1);
      final upcoming = FestivalCalendarService.upcomingInYear(aug1);
      final completed = FestivalCalendarService.completedInYear(aug1);

      expect(upcoming.first.id, 'aadi_perukku');
      expect(upcoming.length + completed.length, FestivalRepository.festivals.length);
      expect(completed.any((f) => f.id == 'pongal'), isTrue);
    });

    testWidgets('CountdownCard renders ongoing, upcoming, and completed statuses',
        (tester) async {
      final pongal = FestivalRepository.byId('pongal')!;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                CountdownCard(
                  festival: pongal,
                  daysRemaining: 0,
                  targetDateLabel: 'Jan 14, 2026',
                  status: FestivalStatus.ongoing,
                ),
                CountdownCard(
                  festival: pongal,
                  daysRemaining: 5,
                  targetDateLabel: 'Jan 14, 2027',
                  status: FestivalStatus.upcoming,
                ),
                CountdownCard(
                  festival: pongal,
                  daysRemaining: 14,
                  targetDateLabel: 'Jan 14, 2027',
                  status: FestivalStatus.completed,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Happening Now'), findsOneWidget);
      expect(find.text('Upcoming • 5 days left'), findsOneWidget);
      expect(find.text('Next Year • 14 days away'), findsOneWidget);
    });
  });

  group('Favorites unit & widget tests', () {
    testWidgets('Bookmarking on Detail page syncs with Home Favorite Festivals and removes cleanly',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const FestivoApp());
      await tester.pumpAndSettle();

      // Open Thai Pongal from Home and bookmark it in SliverAppBar
      await tester.tap(find.text('Thai Pongal').first);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Bookmark festival'));
      await tester.pumpAndSettle();

      await tester.pageBack();
      await tester.pumpAndSettle();

      final mainScroll = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('1 saved'),
        200,
        scrollable: mainScroll,
      );
      expect(find.text('1 saved'), findsOneWidget);

      // Remove favorite from Home card
      await tester.drag(mainScroll, const Offset(0, 200));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Remove favorite').first);
      await tester.pumpAndSettle();
      expect(find.text('0 saved'), findsOneWidget);
    });
  });

  group('Activities unit & widget tests', () {
    test('resetChecklistFor isolates reset to the selected festival', () async {
      SharedPreferences.setMockInitialValues({});
      final controller = FestivoController();
      await controller.init();

      final pongal = FestivalRepository.byId('pongal')!;
      final puthandu = FestivalRepository.byId('puthandu')!;

      await controller.toggleTask(pongal.checklist.first.id);
      await controller.toggleTask(puthandu.checklist.first.id);
      expect(controller.completedCountFor(pongal), 1);
      expect(controller.completedCountFor(puthandu), 1);

      await controller.resetChecklistFor(pongal);
      expect(controller.completedCountFor(pongal), 0);
      expect(controller.completedCountFor(puthandu), 1);
      controller.dispose();
    });
  });
}
