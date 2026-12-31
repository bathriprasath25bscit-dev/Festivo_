import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:festivo/core/l10n/app_strings.dart';
import 'package:festivo/providers/festivo_controller.dart';
import 'package:festivo/screens/festival_detail_screen.dart';
import 'package:festivo/services/festival_repository.dart';
import 'package:festivo/services/festival_share_service.dart';

class _FakeShareBackend implements ShareBackend {
  final List<({String text, String subject})> shared = [];

  @override
  Future<void> shareText({required String text, required String subject}) async {
    shared.add((text: text, subject: subject));
  }
}

void main() {
  test('FestivalShareService formats festival info, dates, foods, rituals, and guide', () {
    final pongal = FestivalRepository.byId('pongal')!;
    final text = FestivalShareService.formatFestivalSummary(
      pongal,
      language: AppLanguage.english,
      reference: DateTime(2026, 12, 31),
    );

    expect(text, contains('Thai Pongal (தைப் பொங்கல்)'));
    expect(text, contains('Celebration Date: Jan 14 – Jan 17'));
    expect(text, contains('Jan 14, 2027'));
    expect(text, contains('Cultural Significance:'));
    expect(text, contains('Traditional Foods:'));
    expect(text, contains('Rituals:'));
    expect(text, contains('Celebration Guide:'));
    expect(text, contains('— Festivo'));

    final tamilText = FestivalShareService.formatFestivalSummary(
      pongal,
      language: AppLanguage.tamil,
      reference: DateTime(2026, 12, 31),
    );
    expect(tamilText, contains('கொண்டாட்டத் தேதி:'));
    expect(tamilText, contains('பாரம்பரிய உணவுகள்:'));
  });

  testWidgets('FestivalDetailScreen invokes native sharing via controller', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final fakeShare = _FakeShareBackend();
    final controller = FestivoController(
      shareService: FestivalShareService(backend: fakeShare),
    );
    await controller.init();

    final pongal = FestivalRepository.byId('pongal')!;
    await tester.pumpWidget(
      MaterialApp(
        home: FestivalDetailScreen(festival: pongal, controller: controller),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Share festival'));
    await tester.pumpAndSettle();

    expect(fakeShare.shared.length, 1);
    expect(fakeShare.shared.first.subject, contains('Thai Pongal'));
    expect(fakeShare.shared.first.text, contains('Thai Pongal (தைப் பொங்கல்)'));
    controller.dispose();
  });
}
