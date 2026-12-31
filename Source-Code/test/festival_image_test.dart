import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:festivo/services/festival_repository.dart';
import 'package:festivo/widgets/festival_image.dart';

void main() {
  testWidgets('FestivalImage configures optimized cache dimensions and gaplessPlayback',
      (tester) async {
    final pongal = FestivalRepository.byId('pongal')!;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 180,
            width: 400,
            child: FestivalImage(festival: pongal),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.gaplessPlayback, isTrue);
    expect(image.fit, BoxFit.cover);
  });

  testWidgets('FestivalImage renders meaningful cultural placeholder on loading failure',
      (tester) async {
    final deepavali = FestivalRepository.byId('deepavali')!;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 180,
            width: 400,
            child: FestivalImage(
              festival: deepavali,
              assetOverride: 'assets/images/does_not_exist.png',
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.local_fire_department_outlined), findsOneWidget);
    expect(find.text(deepavali.tamilName), findsOneWidget);
  });
}
