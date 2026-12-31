import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:festivo/models/festival.dart';
import 'package:festivo/providers/festivo_controller.dart';
import 'package:festivo/services/festival_repository.dart';

void main() {
  test('Festival database contains 10 complete Tamil festivals with history, foods, and rituals', () {
    const festivals = FestivalRepository.festivals;
    expect(festivals.length, 10);

    final ids = <String>{};
    for (final festival in festivals) {
      expect(ids.add(festival.id), isTrue, reason: 'Duplicate ID: ${festival.id}');
      expect(festival.name.trim(), isNotEmpty);
      expect(festival.tamilName.trim(), isNotEmpty);
      expect(festival.dateLabel.trim(), isNotEmpty);
      expect(festival.tamilMonth.trim(), isNotEmpty);
      expect(festival.shortDescription.trim(), isNotEmpty);
      expect(festival.history.trim(), isNotEmpty);
      expect(festival.significance.trim(), isNotEmpty);
      expect(festival.traditionalFoods, isNotEmpty);
      expect(festival.rituals, isNotEmpty);
      expect(festival.traditions, isNotEmpty);
      expect(festival.guideSteps, isNotEmpty);
      expect(festival.checklist, isNotEmpty);
    }
  });

  test('Festival serialization and repository queries work', () {
    final pongal = FestivalRepository.byId('pongal');
    expect(pongal, isNotNull);
    expect(pongal!.categoryType, FestivalCategory.harvest);

    final roundTrip = Festival.fromMap(pongal.toMap());
    expect(roundTrip.id, pongal.id);
    expect(roundTrip.name, pongal.name);
    expect(roundTrip.history, pongal.history);
    expect(roundTrip.traditionalFoods, pongal.traditionalFoods);
    expect(roundTrip.rituals, pongal.rituals);
    expect(roundTrip.durationDays, pongal.durationDays);
    expect(roundTrip.checklist.length, pongal.checklist.length);

    final lights = FestivalRepository.byCategory(FestivalCategory.lights);
    expect(lights.map((f) => f.id), containsAll(['deepavali', 'karthigai']));

    final upcoming = FestivalRepository.upcomingFrom(DateTime(2026, 4, 1));
    expect(upcoming.first.id, 'puthandu');
  });

  test('FestivoController persists bookmarked favorites locally', () async {
    SharedPreferences.setMockInitialValues({});

    final first = FestivoController();
    await first.init();
    expect(first.favoriteFestivals, isEmpty);

    await first.toggleFavorite('pongal');
    await first.toggleFavorite('deepavali');
    expect(first.isFavorite('pongal'), isTrue);
    expect(first.favoriteFestivals.map((f) => f.id), containsAll(['pongal', 'deepavali']));
    first.dispose();

    // New controller instance restores persisted favorites from SharedPreferences
    final second = FestivoController();
    await second.init();
    expect(second.isFavorite('pongal'), isTrue);
    expect(second.isFavorite('deepavali'), isTrue);
    await second.toggleFavorite('pongal');
    expect(second.isFavorite('pongal'), isFalse);
    second.dispose();
  });

  test('FestivoController creates, edits, completes, deletes, and persists custom activities',
      () async {
    SharedPreferences.setMockInitialValues({});
    final pongal = FestivalRepository.byId('pongal')!;

    final first = FestivoController();
    await first.init();
    final baseCount = first.tasksFor(pongal).length;

    await first.addActivity('pongal', 'Buy mango leaf garlands');
    expect(first.tasksFor(pongal).length, baseCount + 1);
    final customTask = first.tasksFor(pongal).last;
    expect(customTask.isCustom, isTrue);

    await first.editActivity('pongal', customTask.id, 'Buy fresh mango leaves');
    expect(first.tasksFor(pongal).last.title, 'Buy fresh mango leaves');

    await first.toggleTask(customTask.id);
    expect(first.isTaskCompleted(customTask.id), isTrue);
    first.dispose();

    // Verify persistence in a fresh controller
    final second = FestivoController();
    await second.init();
    expect(second.tasksFor(pongal).length, baseCount + 1);
    expect(second.tasksFor(pongal).last.title, 'Buy fresh mango leaves');
    expect(second.isTaskCompleted(customTask.id), isTrue);

    await second.deleteActivity('pongal', customTask.id);
    expect(second.tasksFor(pongal).length, baseCount);
    expect(second.isTaskCompleted(customTask.id), isFalse);
    second.dispose();
  });

  test('FestivoController computes overall checklist progress and completed festivals', () async {
    SharedPreferences.setMockInitialValues({});
    final controller = FestivoController();
    await controller.init();

    expect(controller.totalCompletedCount, 0);
    expect(controller.overallProgress, 0.0);
    expect(controller.completedFestivalsCount, 0);

    final puthandu = FestivalRepository.byId('puthandu')!;
    for (final task in puthandu.checklist) {
      await controller.toggleTask(task.id);
    }

    expect(controller.completedCountFor(puthandu), puthandu.checklist.length);
    expect(controller.completionProgressFor(puthandu), 1.0);
    expect(controller.completedFestivalsCount, 1);
    expect(controller.totalCompletedCount, puthandu.checklist.length);
    expect(controller.overallProgress, greaterThan(0));
    controller.dispose();
  });

  test('FestivoController updates and persists local user profile without registration', () async {
    SharedPreferences.setMockInitialValues({});
    final first = FestivoController();
    await first.init();
    expect(first.userProfile.displayName, 'Festivo Explorer');

    await first.updateProfile(
      displayName: 'Bathri',
      region: 'Singapore',
      preferredCategory: 'Harvest',
    );
    expect(first.userProfile.displayName, 'Bathri');
    expect(first.userProfile.region, 'Singapore');
    first.dispose();

    final second = FestivoController();
    await second.init();
    expect(second.userProfile.displayName, 'Bathri');
    expect(second.userProfile.region, 'Singapore');
    expect(second.userProfile.preferredCategory, 'Harvest');
    second.dispose();
  });

  test('FestivoController updates and persists AppSettings locally', () async {
    SharedPreferences.setMockInitialValues({});
    final first = FestivoController();
    await first.init();
    expect(first.appSettings.themeMode, ThemeMode.system);
    expect(first.appSettings.showCompletedFestivals, isTrue);

    await first.updateAppSettings(
      themeMode: ThemeMode.dark,
      showCompletedFestivals: false,
      showTamilScript: false,
    );
    expect(first.appSettings.themeMode, ThemeMode.dark);
    first.dispose();

    final second = FestivoController();
    await second.init();
    expect(second.appSettings.themeMode, ThemeMode.dark);
    expect(second.appSettings.showCompletedFestivals, isFalse);
    expect(second.appSettings.showTamilScript, isFalse);
    second.dispose();
  });
}
