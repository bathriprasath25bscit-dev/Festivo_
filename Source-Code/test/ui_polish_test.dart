import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:festivo/app.dart';
import 'package:festivo/providers/festivo_controller.dart';
import 'package:festivo/services/checklist_storage_service.dart';
import 'package:festivo/widgets/checklist_progress_card.dart';
import 'package:festivo/widgets/state_feedback_view.dart';

class _ThrowOnceChecklistStorage extends ChecklistStorageService {
  bool shouldThrow = true;

  @override
  Future<Set<String>> loadCompletedTaskIds() async {
    if (shouldThrow) {
      throw Exception('Disk read failed');
    }
    return <String>{};
  }
}

void main() {
  testWidgets('EmptyStateView, ErrorStateView, and LoadingStateView render and handle actions',
      (tester) async {
    var retried = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              const LoadingStateView(message: 'Preparing festivals...'),
              const EmptyStateView(
                icon: Icons.event_busy,
                title: 'Nothing here',
                message: 'Try a different filter.',
              ),
              ErrorStateView(
                message: 'Storage unavailable',
                onRetry: () => retried = true,
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Preparing festivals...'), findsOneWidget);
    expect(find.text('Nothing here'), findsOneWidget);
    expect(find.text('Something went wrong'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    expect(retried, isTrue);
  });

  test('FestivoController records errorMessage on storage failure and clears on retryInit',
      () async {
    SharedPreferences.setMockInitialValues({});
    final storage = _ThrowOnceChecklistStorage();
    final controller = FestivoController(storage: storage);

    await controller.init();
    expect(controller.errorMessage, isNotNull);

    storage.shouldThrow = false;
    await controller.retryInit();
    expect(controller.errorMessage, isNull);
    controller.dispose();
  });

  testWidgets('ChecklistProgressCard animates smoothly to target percentage', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ChecklistProgressCard(
            completedTasks: 2,
            totalTasks: 4,
            completedFestivals: 1,
            totalFestivals: 10,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('50%'), findsOneWidget);
    expect(find.text('2 of 4 tasks completed'), findsOneWidget);
  });

  testWidgets('CalendarScreen shows EmptyStateView for months without listed festivals',
      (tester) async {
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const FestivoApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Calendar')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Yearly'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('May'));
    await tester.pumpAndSettle();

    final emptyTitle = find.text('No festivals in May');
    await tester.scrollUntilVisible(
      emptyTitle,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(emptyTitle, findsOneWidget);
  });
}
