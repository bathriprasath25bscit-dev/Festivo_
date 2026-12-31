import 'dart:convert';

/// Input, festival date, and stored-data validation utilities for Festivo.
abstract final class FestivoValidators {
  static const int maxActivityLength = 80;
  static const int minDisplayNameLength = 2;
  static const int maxDisplayNameLength = 40;
  static const int maxReminderLength = 100;

  /// Validates a preparation activity or checklist item title.
  static String? validateActivityTitle(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) {
      return 'Please enter an activity name';
    }
    if (trimmed.length > maxActivityLength) {
      return 'Keep activity under $maxActivityLength characters';
    }
    return null;
  }

  /// Validates a user profile display name.
  static String? validateDisplayName(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) {
      return 'Display name cannot be empty';
    }
    if (trimmed.length < minDisplayNameLength) {
      return 'Enter at least $minDisplayNameLength characters';
    }
    if (trimmed.length > maxDisplayNameLength) {
      return 'Keep display name under $maxDisplayNameLength characters';
    }
    return null;
  }

  /// Validates a custom festival reminder note.
  static String? validateReminderNote(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) {
      return 'Please enter a reminder note';
    }
    if (trimmed.length > maxReminderLength) {
      return 'Keep reminder under $maxReminderLength characters';
    }
    return null;
  }

  /// Returns whether [year]/[month]/[day] is a valid Gregorian calendar date.
  static bool isValidCalendarDate(int year, int month, int day) {
    if (year < 1900 || year > 2100) return false;
    if (month < 1 || month > 12) return false;
    final maxDay = DateTime(year, month + 1, 0).day;
    return day >= 1 && day <= maxDay;
  }

  /// Clamps [month] and [day] into a valid [DateTime] for [year] to prevent crashes.
  static DateTime clampFestivalDate(int year, int month, int day) {
    final safeYear = year.clamp(1900, 2100);
    final safeMonth = month.clamp(1, 12);
    final maxDay = DateTime(safeYear, safeMonth + 1, 0).day;
    final safeDay = day.clamp(1, maxDay);
    return DateTime(safeYear, safeMonth, safeDay);
  }

  /// Safely decodes a JSON object from local storage, returning null if corrupted.
  static Map<String, Object?>? safeDecodeJsonMap(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return Map<String, Object?>.from(decoded);
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  /// Safely decodes a JSON list from local storage, returning null if corrupted.
  static List<dynamic>? safeDecodeJsonList(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded;
      }
    } catch (_) {
      return null;
    }
    return null;
  }
}
