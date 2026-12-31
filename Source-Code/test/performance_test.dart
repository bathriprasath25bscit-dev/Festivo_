import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:festivo/core/l10n/app_strings.dart';
import 'package:festivo/providers/festivo_controller.dart';
import 'package:festivo/services/festival_repository.dart';
import 'package:festivo/widgets/festival_card.dart';

void main() {
  test('FestivoController memoizes filteredFestivals until filter state changes', () async {
    SharedPreferences.setMockInitialValues({});
    final controller = FestivoController();
    await controller.init();

    final firstRead = controller.filteredFestivals;
    final secondRead = controller.filteredFestivals;
    expect(identical(firstRead, secondRead), isTrue);

    controller.setCategory('Lights');
    final lightsRead = controller.filteredFestivals;
    expect(identical(firstRead, lightsRead), isFalse);
    expect(lightsRead.length, 2);

    controller.clearFilters();
    expect(controller.filteredFestivals.length, 10);
    controller.dispose();
  });

  test('appShellNotifier avoids MaterialApp rebuilds on favorites, tasks, and search changes',
      () async {
    SharedPreferences.setMockInitialValues({});
    final controller = FestivoController();
    await controller.init();

    var shellBuilds = 0;
    controller.appShellNotifier.addListener(() => shellBuilds++);

    await controller.toggleFavorite('pongal');
    await controller.toggleTask('pongal_1');
    controller.setSearchQuery('Pongal');
    controller.setCategory('Harvest');
    expect(shellBuilds, 0);

    await controller.updateAppSettings(themeMode: ThemeMode.dark);
    expect(shellBuilds, 1);

    await controller.updateAppSettings(language: AppLanguage.tamil);
    expect(shellBuilds, 2);
    controller.dispose();
  });

  testWidgets('FestivalCard isolates repaints with RepaintBoundary during scrolling',
      (tester) async {
    final pongal = FestivalRepository.byId('pongal')!;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FestivalCard(
            festival: pongal,
            completedTasks: 1,
            onTap: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(FestivalCard),
        matching: find.byType(RepaintBoundary),
      ),
      findsWidgets,
    );
  });
}
