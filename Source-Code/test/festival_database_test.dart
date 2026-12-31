import 'package:flutter_test/flutter_test.dart';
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
}
