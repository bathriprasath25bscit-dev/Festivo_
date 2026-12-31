import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:festivo/app.dart';

void main() {
  testWidgets('Festivo shell renders navigation and Tamil festivals', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    expect(find.text('Festivo'), findsOneWidget);
    expect(find.text('Thai Pongal'), findsOneWidget);
    expect(
      find.descendant(of: find.byType(NavigationBar), matching: find.text('Explore')),
      findsOneWidget,
    );
    expect(find.text('Dates'), findsOneWidget);
    expect(find.text('Planner'), findsOneWidget);

    await tester.tap(find.text('Dates'));
    await tester.pumpAndSettle();
    expect(find.text('Celebration Dates'), findsOneWidget);

    await tester.tap(find.text('Planner'));
    await tester.pumpAndSettle();
    expect(find.text('Activity Planner'), findsOneWidget);
  });
}
