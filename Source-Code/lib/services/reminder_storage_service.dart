import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../models/reminder_settings.dart';

/// Persists notification preferences and user-created reminders locally.
class ReminderStorageService {
  Future<ReminderSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.reminderSettingsStorageKey);
    if (raw == null || raw.isEmpty) return const ReminderSettings();
    return ReminderSettings.fromMap(
      Map<String, Object?>.from(jsonDecode(raw) as Map),
    );
  }

  Future<void> saveSettings(ReminderSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.reminderSettingsStorageKey,
      jsonEncode(settings.toMap()),
    );
  }

  Future<List<UserReminder>> loadUserReminders() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.userRemindersStorageKey);
    if (raw == null || raw.isEmpty) return const [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => UserReminder.fromMap(Map<String, Object?>.from(item as Map)))
        .toList();
  }

  Future<void> saveUserReminders(List<UserReminder> reminders) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.userRemindersStorageKey,
      jsonEncode(reminders.map((r) => r.toMap()).toList()),
    );
  }
}
