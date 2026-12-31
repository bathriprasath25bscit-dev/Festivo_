import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/validators.dart';
import '../models/reminder_settings.dart';

/// Persists notification preferences and user-created reminders locally with safe validation.
class ReminderStorageService {
  Future<SharedPreferences>? _prefsFuture;
  Future<SharedPreferences> get _prefs =>
      _prefsFuture ??= SharedPreferences.getInstance();

  Future<ReminderSettings> loadSettings() async {
    final prefs = await _prefs;
    final decoded = FestivoValidators.safeDecodeJsonMap(
      prefs.getString(AppConstants.reminderSettingsStorageKey),
    );
    if (decoded == null) return const ReminderSettings();
    final parsed = ReminderSettings.fromMap(decoded);
    return parsed.copyWith(
      daysBefore: parsed.daysBefore.clamp(0, 30),
      hour: parsed.hour.clamp(0, 23),
      minute: parsed.minute.clamp(0, 59),
    );
  }

  Future<void> saveSettings(ReminderSettings settings) async {
    final prefs = await _prefs;
    await prefs.setString(
      AppConstants.reminderSettingsStorageKey,
      jsonEncode(settings.toMap()),
    );
  }

  Future<List<UserReminder>> loadUserReminders() async {
    final prefs = await _prefs;
    final list = FestivoValidators.safeDecodeJsonList(
      prefs.getString(AppConstants.userRemindersStorageKey),
    );
    if (list == null) return const [];

    final reminders = <UserReminder>[];
    for (final item in list) {
      if (item is! Map) continue;
      try {
        final reminder = UserReminder.fromMap(Map<String, Object?>.from(item));
        if (reminder.id.isNotEmpty &&
            FestivoValidators.validateReminderNote(reminder.title) == null) {
          reminders.add(reminder);
        }
      } catch (_) {
        // Skip malformed reminder entries instead of crashing.
      }
    }
    return reminders;
  }

  Future<void> saveUserReminders(List<UserReminder> reminders) async {
    final prefs = await _prefs;
    await prefs.setString(
      AppConstants.userRemindersStorageKey,
      jsonEncode(reminders.map((r) => r.toMap()).toList()),
    );
  }
}
