import 'package:flutter_test/flutter_test.dart';

import 'package:festivo/services/notification_service.dart';

class _FakeNotificationBackend implements NotificationBackend {
  bool initialized = false;
  NotificationPermissionStatus status = NotificationPermissionStatus.denied;
  final List<({int id, String title, String body, DateTime scheduledAt})> scheduled = [];
  final List<int> cancelled = [];
  bool clearedAll = false;

  @override
  Future<void> initialize() async {
    initialized = true;
  }

  @override
  Future<NotificationPermissionStatus> checkPermissionStatus() async => status;

  @override
  Future<NotificationPermissionStatus> requestPermission() async {
    status = NotificationPermissionStatus.granted;
    return status;
  }

  @override
  Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
  }) async {
    scheduled.add((id: id, title: title, body: body, scheduledAt: scheduledAt));
  }

  @override
  Future<void> cancel(int id) async {
    cancelled.add(id);
  }

  @override
  Future<void> cancelAll() async {
    clearedAll = true;
    scheduled.clear();
  }
}

void main() {
  test('NotificationService initializes, checks, and requests permissions', () async {
    final backend = _FakeNotificationBackend();
    final service = NotificationService(backend: backend);

    await service.initialize();
    expect(service.isInitialized, isTrue);
    expect(backend.initialized, isTrue);
    expect(service.permissionStatus, NotificationPermissionStatus.denied);

    final granted = await service.requestPermission();
    expect(granted, NotificationPermissionStatus.granted);
    expect(service.permissionStatus, NotificationPermissionStatus.granted);
  });

  test('NotificationService schedules and cancels reminders through backend', () async {
    final backend = _FakeNotificationBackend();
    final service = NotificationService(backend: backend);

    final when = DateTime(2027, 1, 13, 8, 0);
    await service.scheduleReminder(
      id: 101,
      title: 'Thai Pongal tomorrow',
      body: 'Prepare sugarcane and kolam.',
      scheduledAt: when,
    );

    expect(backend.scheduled.length, 1);
    expect(backend.scheduled.first.id, 101);

    await service.cancelReminder(101);
    expect(backend.cancelled, [101]);

    await service.cancelAllReminders();
    expect(backend.clearedAll, isTrue);
    expect(backend.scheduled, isEmpty);
  });
}
