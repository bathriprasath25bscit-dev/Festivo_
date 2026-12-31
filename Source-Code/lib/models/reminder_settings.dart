/// User-configurable settings for upcoming festival notifications.
class ReminderSettings {
  const ReminderSettings({
    this.enabled = true,
    this.daysBefore = 1,
    this.hour = 8,
    this.minute = 0,
  });

  final bool enabled;
  final int daysBefore;
  final int hour;
  final int minute;

  static const List<int> leadDayOptions = [0, 1, 3, 7];

  String get formattedTime {
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;
    final displayMinute = minute.toString().padLeft(2, '0');
    return '$displayHour:$displayMinute $period';
  }

  ReminderSettings copyWith({
    bool? enabled,
    int? daysBefore,
    int? hour,
    int? minute,
  }) {
    return ReminderSettings(
      enabled: enabled ?? this.enabled,
      daysBefore: daysBefore ?? this.daysBefore,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
    );
  }

  Map<String, Object?> toMap() => {
        'enabled': enabled,
        'daysBefore': daysBefore,
        'hour': hour,
        'minute': minute,
      };

  factory ReminderSettings.fromMap(Map<String, Object?> map) => ReminderSettings(
        enabled: (map['enabled'] as bool?) ?? true,
        daysBefore: (map['daysBefore'] as int?) ?? 1,
        hour: (map['hour'] as int?) ?? 8,
        minute: (map['minute'] as int?) ?? 0,
      );
}

/// A user-created custom reminder for a Tamil festival.
class UserReminder {
  const UserReminder({
    required this.id,
    required this.festivalId,
    required this.title,
    required this.scheduledAt,
  });

  final String id;
  final String festivalId;
  final String title;
  final DateTime scheduledAt;

  int get notificationId => id.hashCode & 0x7fffffff;

  Map<String, Object?> toMap() => {
        'id': id,
        'festivalId': festivalId,
        'title': title,
        'scheduledAt': scheduledAt.toIso8601String(),
      };

  factory UserReminder.fromMap(Map<String, Object?> map) => UserReminder(
        id: map['id']! as String,
        festivalId: map['festivalId']! as String,
        title: map['title']! as String,
        scheduledAt: DateTime.parse(map['scheduledAt']! as String),
      );
}
