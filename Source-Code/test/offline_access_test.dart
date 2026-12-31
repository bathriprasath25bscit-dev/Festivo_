import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:festivo/app.dart';
import 'package:festivo/providers/festivo_controller.dart';
import 'package:festivo/services/checklist_storage_service.dart';
import 'package:festivo/services/festival_repository.dart';

class _FailingChecklistStorage extends ChecklistStorageService {
  @override
  Future<Set<String>> loadCompletedTaskIds() async {
    throw Exception('Simulated offline storage read error');
  }
}

void main() {
  test('Festivals info, favorites, and activities work completely offline across sessions', () async {
    SharedPreferences.setMockInitialValues({});

    // Session 1: Save favorites and custom/completed activities locally
    final session1 = FestivoController();
    await session1.init();

    expect(session1.allFestivals.length, 10);
    final pongal = FestivalRepository.byId('pongal')!;
    expect(pongal.history, isNotEmpty);
    expect(pongal.traditionalFoods, isNotEmpty);
    expect(pongal.rituals, isNotEmpty);
    expect(pongal.guideSteps, isNotEmpty);

    await session1.toggleFavorite('pongal');
    await session1.addActivity('pongal', 'Offline kolam prep');
    final added = session1.tasksFor(pongal).last;
    await session1.toggleTask(added.id);
    session1.dispose();

    // Session 2: Restore all data offline from SharedPreferences
    final session2 = FestivoController();
    await session2.init();
    expect(session2.isInitialized, isTrue);
    expect(session2.favoriteFestivals.map((f) => f.id), ['pongal']);
    expect(session2.tasksFor(pongal).any((t) => t.title == 'Offline kolam prep'), isTrue);
    expect(session2.isTaskCompleted(added.id), isTrue);
    session2.dispose();
  });

  test('FestivoController falls back gracefully if local storage throws during init', () async {
    SharedPreferences.setMockInitialValues({});
    final controller = FestivoController(storage: _FailingChecklistStorage());

    await controller.init();
    expect(controller.isInitialized, isTrue);
    expect(controller.allFestivals.length, 10);
    controller.dispose();
  });

  testWidgets('Profile displays Offline-First Storage indicator', (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();

    final offlineTile = find.text('Offline-First Storage');
    await tester.scrollUntilVisible(
      offlineTile,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(offlineTile, findsOneWidget);
  });
}
