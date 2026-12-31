import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// Permission state for local notifications.
enum NotificationPermissionStatus {
  granted,
  denied,
  unknown,
}

/// Abstract backend for scheduling and cancelling local notifications.
abstract class NotificationBackend {
  Future<void> initialize();
  Future<NotificationPermissionStatus> requestPermission();
  Future<NotificationPermissionStatus> checkPermissionStatus();
  Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
  });
  Future<void> cancel(int id);
  Future<void> cancelAll();
}

/// Production backend powered by `flutter_local_notifications`.
class FlutterNotificationBackend implements NotificationBackend {
  FlutterNotificationBackend({FlutterLocalNotificationsPlugin? plugin})
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  static const AndroidNotificationDetails _androidDetails =
      AndroidNotificationDetails(
    'festivo_reminders',
    'Festival Reminders',
    channelDescription: 'Upcoming Tamil festival alerts and preparation reminders',
    importance: Importance.high,
    priority: Priority.high,
  );

  static const NotificationDetails _platformDetails = NotificationDetails(
    android: _androidDetails,
  );

  @override
  Future<void> initialize() async {
    if (_initialized) return;
    tz.initializeTimeZones();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidInit);
    await _plugin.initialize(settings: settings);
    _initialized = true;
  }

  @override
  Future<NotificationPermissionStatus> requestPermission() async {
    if (kIsWeb) return NotificationPermissionStatus.granted;
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return NotificationPermissionStatus.unknown;

    final granted = await android.requestNotificationsPermission();
    if (granted == null) return NotificationPermissionStatus.unknown;
    return granted
        ? NotificationPermissionStatus.granted
        : NotificationPermissionStatus.denied;
  }

  @override
  Future<NotificationPermissionStatus> checkPermissionStatus() async {
    if (kIsWeb) return NotificationPermissionStatus.granted;
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return NotificationPermissionStatus.unknown;

    final enabled = await android.areNotificationsEnabled();
    if (enabled == null) return NotificationPermissionStatus.unknown;
    return enabled
        ? NotificationPermissionStatus.granted
        : NotificationPermissionStatus.denied;
  }

  @override
  Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
  }) async {
    if (!_initialized) {
      await initialize();
    }
    if (kIsWeb) return;
    final target = tz.TZDateTime.from(scheduledAt, tz.local);
    if (!target.isAfter(tz.TZDateTime.now(tz.local))) return;

    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: target,
      notificationDetails: _platformDetails,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  @override
  Future<void> cancel(int id) async {
    if (kIsWeb) return;
    await _plugin.cancel(id: id);
  }

  @override
  Future<void> cancelAll() async {
    if (kIsWeb) return;
    await _plugin.cancelAll();
  }
}

/// Coordinates local notification initialization, permissions, and scheduling.
class NotificationService {
  NotificationService({NotificationBackend? backend})
      : _backend = backend ?? FlutterNotificationBackend();

  final NotificationBackend _backend;
  bool _initialized = false;
  NotificationPermissionStatus _permissionStatus =
      NotificationPermissionStatus.unknown;

  bool get isInitialized => _initialized;
  NotificationPermissionStatus get permissionStatus => _permissionStatus;

  Future<void> initialize() async {
    if (_initialized) return;
    try {
      await _backend.initialize();
      _permissionStatus = await _backend.checkPermissionStatus();
    } catch (_) {
      // Keep app usable in headless/test environments without platform channels.
    }
    _initialized = true;
  }

  Future<NotificationPermissionStatus> requestPermission() async {
    try {
      _permissionStatus = await _backend.requestPermission();
    } catch (_) {
      _permissionStatus = NotificationPermissionStatus.unknown;
    }
    return _permissionStatus;
  }

  Future<void> scheduleReminder({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
  }) async {
    try {
      if (!_initialized) {
        await initialize();
      }
      await _backend.schedule(
        id: id,
        title: title,
        body: body,
        scheduledAt: scheduledAt,
      );
    } catch (_) {
      // Ignore platform channel errors in headless/test environments.
    }
  }

  Future<void> cancelReminder(int id) async {
    try {
      await _backend.cancel(id);
    } catch (_) {}
  }

  Future<void> cancelAllReminders() async {
    try {
      await _backend.cancelAll();
    } catch (_) {}
  }
}
