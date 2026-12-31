import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:festivo/app.dart';

void main() {
  testWidgets('Festivo shell renders cultural UI on compact and wide layouts', (tester) async {
    SharedPreferences.setMockInitialValues({});

    // Compact mobile viewport (NavigationBar)
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    expect(find.text('Festivo'), findsOneWidget);
    expect(find.text('Explore Celebrations'), findsOneWidget);
    expect(find.text('Thai Pongal'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.text('Dates'));
    await tester.pumpAndSettle();
    expect(find.text('Celebration Dates'), findsOneWidget);

    await tester.tap(find.text('Planner'));
    await tester.pumpAndSettle();
    expect(find.text('Activity Planner'), findsOneWidget);

    // Wide tablet/desktop viewport (NavigationRail)
    tester.view.physicalSize = const Size(1100, 800);
    await tester.pumpAndSettle();
    expect(find.byType(NavigationRail), findsOneWidget);
  });
}
