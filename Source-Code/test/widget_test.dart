import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:festivo/app.dart';
import 'package:festivo/providers/festivo_controller.dart';
import 'package:festivo/routes/app_routes.dart';
import 'package:festivo/services/festival_repository.dart';
import 'package:festivo/widgets/festival_card.dart';

void main() {
  testWidgets('Bottom navigation switches across all 5 tabs and wide rail', (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    expect(navBar, findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Home')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Festivals')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Calendar')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Activities')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Profile')), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Festivals')));
    await tester.pumpAndSettle();
    expect(find.text('Tamil Festivals'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Calendar')));
    await tester.pumpAndSettle();
    expect(find.text('Celebration Dates'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Activities')));
    await tester.pumpAndSettle();
    expect(find.text('Activity Planner'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();
    expect(find.text('Cultural Profile'), findsOneWidget);

    // Wide viewport uses NavigationRail
    tester.view.physicalSize = const Size(1100, 800);
    await tester.pumpAndSettle();
    expect(find.byType(NavigationRail), findsOneWidget);
  });

  testWidgets('Quick actions and festival detail route navigation work', (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    // Quick action jumps from Home to Festivals
    final mainScroll = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(find.text('Browse Festivals'), 200, scrollable: mainScroll);
    await tester.tap(find.text('Browse Festivals'));
    await tester.pumpAndSettle();
    expect(find.text('Tamil Festivals'), findsOneWidget);

    // Tapping a festival opens FestivalDetailScreen and back pops cleanly
    await tester.tap(find.text('Thai Pongal').first);
    await tester.pumpAndSettle();
    expect(find.text('Cultural Significance'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Tamil Festivals'), findsOneWidget);
  });

  test('AppRoutes.onGenerateRoute resolves festival detail route', () {
    final controller = FestivoController();
    final festival = FestivalRepository.festivals.first;

    final route = AppRoutes.onGenerateRoute(
      RouteSettings(name: AppRoutes.festivalDetail, arguments: festival),
      controller: controller,
    );
    expect(route, isNotNull);

    final unknown = AppRoutes.onGenerateRoute(
      const RouteSettings(name: '/unknown'),
      controller: controller,
    );
    expect(unknown, isNull);
    controller.dispose();
  });

  testWidgets('Dashboard renders countdowns, upcoming strip, and interactive featured filter',
      (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    expect(find.text('Festival Countdown'), findsOneWidget);
    expect(find.text('Upcoming Festivals'), findsOneWidget);

    final mainScroll = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(find.text('Quick Actions'), 200, scrollable: mainScroll);
    expect(find.text('Quick Actions'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Featured Celebrations'), 200, scrollable: mainScroll);
    expect(find.text('Featured Celebrations'), findsOneWidget);

    // Filter featured celebrations by Harvest
    final harvestChip = find.widgetWithText(ChoiceChip, 'Harvest');
    await tester.scrollUntilVisible(harvestChip, 200, scrollable: mainScroll);
    await tester.tap(harvestChip);
    await tester.pumpAndSettle();
    expect(find.text('Thai Pongal'), findsWidgets);
  });

  testWidgets('Festivals explorer searches, filters, and opens detailed information page',
      (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Festivals')));
    await tester.pumpAndSettle();

    // Search for Deepavali
    await tester.enterText(find.byType(TextField), 'Deepavali');
    await tester.pumpAndSettle();
    expect(find.text('1 shown'), findsOneWidget);
    expect(
      find.descendant(of: find.byType(FestivalCard), matching: find.text('Deepavali')),
      findsOneWidget,
    );

    // Clear search
    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('10 shown'), findsOneWidget);

    // Open Pongal detail page and toggle a checklist task
    await tester.tap(find.text('Thai Pongal').first);
    await tester.pumpAndSettle();

    expect(find.text('4 days'), findsOneWidget);
    expect(find.text('History & Origins'), findsOneWidget);
    expect(find.text('Cultural Significance'), findsOneWidget);

    final foodsFinder = find.text('Traditional Food');
    await tester.ensureVisible(foodsFinder);
    expect(foodsFinder, findsOneWidget);

    final ritualsFinder = find.text('Rituals');
    await tester.ensureVisible(ritualsFinder);
    expect(ritualsFinder, findsOneWidget);

    expect(find.text('Planning Checklist (0/4 completed)'), findsOneWidget);

    final taskFinder = find.text('Buy fresh sugarcane stalks and turmeric');
    await tester.ensureVisible(taskFinder);
    await tester.pumpAndSettle();
    await tester.tap(taskFinder);
    await tester.pumpAndSettle();

    expect(find.text('Planning Checklist (1/4 completed)'), findsOneWidget);
  });

  testWidgets('Calendar supports monthly navigation, year selection, and yearly overview',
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

    expect(find.text('Monthly'), findsOneWidget);
    expect(find.text('Yearly'), findsOneWidget);

    // Select year 2028
    await tester.tap(find.byType(DropdownButton<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2028').last);
    await tester.pumpAndSettle();

    // Switch to Yearly view and tap April to jump to April 2028 in Monthly view
    await tester.tap(find.text('Yearly'));
    await tester.pumpAndSettle();
    expect(find.text('April'), findsOneWidget);

    await tester.tap(find.text('April'));
    await tester.pumpAndSettle();
    expect(find.text('April 2028'), findsOneWidget);
    expect(find.text('Tamil Puthandu'), findsOneWidget);

    // Navigate to Next month (May 2028)
    await tester.tap(find.byTooltip('Next month'));
    await tester.pumpAndSettle();
    expect(find.text('May 2028'), findsOneWidget);
  });

  testWidgets('CountdownCard and HomeScreen handle upcoming and completed festivals',
      (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final now = DateTime.now();
    expect(find.text('Festival Countdown'), findsOneWidget);

    final mainScroll = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Completed in ${now.year}'),
      200,
      scrollable: mainScroll,
    );
    expect(find.text('Completed in ${now.year}'), findsOneWidget);
  });

  testWidgets('Search handles festival name, English month, empty state, and Clear Search',
      (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Festivals')));
    await tester.pumpAndSettle();

    // Search by English month name
    await tester.enterText(find.byType(TextField), 'October');
    await tester.pumpAndSettle();
    expect(find.text('2 shown'), findsOneWidget);

    // Search with no results triggers empty state + Clear Search button
    await tester.enterText(find.byType(TextField), 'ZzzUnknown');
    await tester.pumpAndSettle();
    expect(find.text('No festivals found'), findsOneWidget);

    await tester.tap(find.text('Clear Search'));
    await tester.pumpAndSettle();
    expect(find.text('10 shown'), findsOneWidget);
  });

  testWidgets('Month and category filters combine with clear-filter options', (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Festivals')));
    await tester.pumpAndSettle();

    // Filter by month Jan -> 1 shown (Thai Pongal)
    await tester.tap(find.widgetWithText(FilterChip, 'Jan'));
    await tester.pumpAndSettle();
    expect(find.text('1 shown'), findsOneWidget);
    expect(find.text('Thai Pongal'), findsWidgets);

    // Combine with New Year category -> 0 shown + Clear All Filters button
    await tester.tap(find.widgetWithText(ChoiceChip, 'New Year'));
    await tester.pumpAndSettle();
    expect(find.text('No festivals found'), findsOneWidget);

    await tester.tap(find.text('Clear All Filters'));
    await tester.pumpAndSettle();
    expect(find.text('10 shown'), findsOneWidget);
  });

  testWidgets('Bookmarking a festival adds it to Favorite Festivals section', (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Festivals')));
    await tester.pumpAndSettle();

    // Bookmark the first festival (Thai Pongal)
    await tester.tap(find.byTooltip('Bookmark festival').first);
    await tester.pumpAndSettle();

    // Return to Home and verify Favorite Festivals shows 1 saved
    await tester.tap(find.descendant(of: navBar, matching: find.text('Home')));
    await tester.pumpAndSettle();

    final mainScroll = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Favorite Festivals'),
      200,
      scrollable: mainScroll,
    );
    expect(find.text('Favorite Festivals'), findsOneWidget);
    expect(find.text('1 saved'), findsOneWidget);
  });

  testWidgets('Planner creates, edits, completes, and deletes custom preparation activities',
      (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Activities')));
    await tester.pumpAndSettle();

    // Create a custom activity for Thai Pongal
    await tester.tap(find.byTooltip('Add activity to Thai Pongal'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Make kolam powder');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('Make kolam powder'), findsOneWidget);

    // Edit the custom activity
    await tester.tap(find.byTooltip('Edit Make kolam powder'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Prepare rice flour kolam');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Prepare rice flour kolam'), findsOneWidget);

    // Complete it
    await tester.tap(find.text('Prepare rice flour kolam'));
    await tester.pumpAndSettle();
    expect(find.text('1/5 done'), findsOneWidget);

    // Delete it
    await tester.tap(find.byTooltip('Delete Prepare rice flour kolam'));
    await tester.pumpAndSettle();
    expect(find.text('Prepare rice flour kolam'), findsNothing);
    expect(find.text('0/4 done'), findsOneWidget);
  });

  testWidgets('Festival detail checklist supports adding custom items and resetting completion',
      (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Festivals')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Thai Pongal').first);
    await tester.pumpAndSettle();

    final addBtn = find.byTooltip('Add checklist item');
    await tester.ensureVisible(addBtn);
    await tester.pumpAndSettle();
    await tester.tap(addBtn);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Polish brass lamp');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Planning Checklist (0/5 completed)'), findsOneWidget);

    final newTask = find.text('Polish brass lamp');
    await tester.ensureVisible(newTask);
    await tester.tap(newTask);
    await tester.pumpAndSettle();
    expect(find.text('Planning Checklist (1/5 completed)'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    expect(find.text('Planning Checklist (0/5 completed)'), findsOneWidget);
  });

  testWidgets('Planner and Profile display Overall Preparation Progress card', (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Activities')));
    await tester.pumpAndSettle();
    expect(find.text('Overall Preparation Progress'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();
    expect(find.text('Overall Preparation Progress'), findsWidgets);
    expect(find.text('Notifications & Reminders'), findsOneWidget);
  });

  testWidgets('Profile configures reminder lead time and adds custom reminder', (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();

    final leadChip = find.widgetWithText(ChoiceChip, '3 days before');
    await tester.ensureVisible(leadChip);
    await tester.pumpAndSettle();
    await tester.tap(leadChip);
    await tester.pumpAndSettle();

    final addReminderBtn = find.text('Add Reminder');
    await tester.ensureVisible(addReminderBtn);
    await tester.pumpAndSettle();
    await tester.tap(addReminderBtn);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Buy clay lamps');
    await tester.tap(find.text('Schedule'));
    await tester.pumpAndSettle();

    expect(find.text('Buy clay lamps'), findsOneWidget);
  });

  testWidgets('Profile allows editing display name and cultural preferences without sign-in',
      (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();

    expect(find.text('Festivo Explorer'), findsOneWidget);
    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Bathri');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Bathri'), findsOneWidget);
  });

  testWidgets('Profile App Settings updates ThemeMode and dashboard preferences', (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();

    final darkBtn = find.text('Dark');
    await tester.scrollUntilVisible(
      darkBtn,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    await tester.tap(darkBtn);
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });

  testWidgets('Language switching translates navigation, labels, and core content to Tamil',
      (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();

    final tamilBtn = find.text('தமிழ்');
    await tester.scrollUntilVisible(
      tamilBtn,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    await tester.tap(tamilBtn);
    await tester.pumpAndSettle();

    // Bottom navigation translates to Tamil
    expect(find.descendant(of: navBar, matching: find.text('முகப்பு')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('விழாக்கள்')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('நாட்காட்டி')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('செயல்பாடுகள்')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('சுயவிவரம்')), findsOneWidget);

    // Core Home & Festivals content translates to Tamil
    await tester.tap(find.descendant(of: navBar, matching: find.text('முகப்பு')));
    await tester.pumpAndSettle();
    expect(find.text('ஃபெஸ்டிவோ'), findsOneWidget);
    expect(find.text('விழா கவுண்டவுன்'), findsOneWidget);
  });
}
