import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:festivo/app.dart';
import 'package:festivo/providers/festivo_controller.dart';
import 'package:festivo/routes/app_routes.dart';
import 'package:festivo/services/festival_repository.dart';

void main() {
  testWidgets('Bottom navigation switches across all 5 tabs and wide rail', (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Festivals'), findsOneWidget);
    expect(find.text('Calendar'), findsOneWidget);
    expect(find.text('Activities'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.text('Festivals'));
    await tester.pumpAndSettle();
    expect(find.text('Tamil Festivals'), findsOneWidget);

    await tester.tap(find.text('Calendar'));
    await tester.pumpAndSettle();
    expect(find.text('Celebration Dates'), findsOneWidget);

    await tester.tap(find.text('Activities'));
    await tester.pumpAndSettle();
    expect(find.text('Activity Planner'), findsOneWidget);

    await tester.tap(find.text('Profile'));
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
}
