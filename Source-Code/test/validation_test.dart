import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:festivo/app.dart';
import 'package:festivo/core/constants/app_constants.dart';
import 'package:festivo/core/utils/validators.dart';
import 'package:festivo/models/festival.dart';
import 'package:festivo/providers/festivo_controller.dart';
import 'package:festivo/services/festival_repository.dart';

void main() {
  test('FestivoValidators validates dates, activities, display names, and reminders', () {
    expect(FestivoValidators.isValidCalendarDate(2028, 2, 29), isTrue);
    expect(FestivoValidators.isValidCalendarDate(2026, 2, 29), isFalse);
    expect(FestivoValidators.isValidCalendarDate(2026, 4, 31), isFalse);
    expect(FestivoValidators.isValidCalendarDate(2026, 13, 1), isFalse);

    // Clamping prevents out-of-range dates from crashing
    expect(FestivoValidators.clampFestivalDate(2026, 13, 40), DateTime(2026, 12, 31));
    expect(FestivoValidators.clampFestivalDate(2026, 2, 30), DateTime(2026, 2, 28));

    expect(FestivoValidators.validateActivityTitle('   '), isNotNull);
    expect(FestivoValidators.validateActivityTitle('Buy flowers'), isNull);

    expect(FestivoValidators.validateDisplayName(' '), isNotNull);
    expect(FestivoValidators.validateDisplayName('A'), isNotNull);
    expect(FestivoValidators.validateDisplayName('Bathri'), isNull);

    expect(FestivoValidators.validateReminderNote(''), isNotNull);
    expect(FestivoValidators.validateReminderNote('Prepare kolam'), isNull);
  });

  test('All repository festivals have valid calendar dates and safe clamping', () {
    for (final festival in FestivalRepository.festivals) {
      expect(
        FestivoValidators.isValidCalendarDate(2026, festival.month, festival.day),
        isTrue,
        reason: 'Invalid date for ${festival.id}',
      );
    }

    const invalidFestival = Festival(
      id: 'bad',
      name: 'Bad',
      tamilName: 'Bad',
      dateLabel: 'Invalid',
      tamilMonth: 'Thai',
      category: 'Harvest',
      month: 2,
      day: 31,
      durationDays: 0,
      shortDescription: 'Test',
      significance: 'Test',
      traditions: [],
      guideSteps: [],
      checklist: [],
    );
    expect(invalidFestival.occurrenceForYear(2026), DateTime(2026, 2, 28));
    expect(invalidFestival.endDateForYear(2026), DateTime(2026, 2, 28));
  });

  test('FestivoController recovers cleanly from corrupted SharedPreferences entries', () async {
    SharedPreferences.setMockInitialValues({
      AppConstants.customTasksStorageKey: '{corrupted-json',
      AppConstants.reminderSettingsStorageKey: '[not-a-map]',
      AppConstants.userRemindersStorageKey: '{"not":"a-list"}',
      AppConstants.userProfileStorageKey: '{bad-profile',
      AppConstants.appSettingsStorageKey: '12345',
    });

    final controller = FestivoController();
    await controller.init();

    expect(controller.isInitialized, isTrue);
    expect(controller.userProfile.displayName, 'Festivo Explorer');
    expect(controller.userReminders, isEmpty);
    expect(controller.allFestivals.length, 10);

    // Invalid inputs are rejected without crashing or saving
    await controller.addActivity('pongal', '   ');
    await controller.updateProfile(displayName: ' ');
    expect(controller.userProfile.displayName, 'Festivo Explorer');
    controller.dispose();
  });

  testWidgets('Planner and Profile dialogs show validation errors on empty submit',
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

    await tester.tap(find.byTooltip('Add activity to Thai Pongal'));
    await tester.pumpAndSettle();

    // Submit empty activity -> stays open with validation error
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter an activity name'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    // Profile empty display name validation
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), '  ');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Display name cannot be empty'), findsOneWidget);
  });
}
