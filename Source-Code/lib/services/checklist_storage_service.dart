import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/validators.dart';
import '../models/festival.dart';

/// Persists completed checklist task IDs and user-created preparation activities locally.
class ChecklistStorageService {
  Future<SharedPreferences>? _prefsFuture;
  Future<SharedPreferences> get _prefs =>
      _prefsFuture ??= SharedPreferences.getInstance();

  Future<Set<String>> loadCompletedTaskIds() async {
    final prefs = await _prefs;
    final items = prefs.getStringList(AppConstants.checklistStorageKey) ?? const [];
    return items.where((id) => id.trim().isNotEmpty).toSet();
  }

  Future<void> saveCompletedTaskIds(Set<String> taskIds) async {
    final prefs = await _prefs;
    await prefs.setStringList(AppConstants.checklistStorageKey, taskIds.toList());
  }

  Future<Map<String, List<ChecklistTask>>> loadCustomTasksByFestival() async {
    final prefs = await _prefs;
    final decoded = FestivoValidators.safeDecodeJsonMap(
      prefs.getString(AppConstants.customTasksStorageKey),
    );
    if (decoded == null) return {};

    final result = <String, List<ChecklistTask>>{};
    for (final entry in decoded.entries) {
      final rawList = entry.value;
      if (rawList is! List) continue;
      final validTasks = <ChecklistTask>[];
      for (final item in rawList) {
        if (item is Map) {
          final task = ChecklistTask.fromMap(Map<String, Object?>.from(item));
          if (task.id.isNotEmpty &&
              FestivoValidators.validateActivityTitle(task.title) == null) {
            validTasks.add(task);
          }
        }
      }
      if (validTasks.isNotEmpty) {
        result[entry.key] = validTasks;
      }
    }
    return result;
  }

  Future<void> saveCustomTasksByFestival(Map<String, List<ChecklistTask>> tasksByFestival) async {
    final prefs = await _prefs;
    final encoded = <String, List<Map<String, Object?>>>{
      for (final entry in tasksByFestival.entries)
        if (entry.value.isNotEmpty)
          entry.key: entry.value.map((task) => task.toMap()).toList(),
    };
    await prefs.setString(AppConstants.customTasksStorageKey, jsonEncode(encoded));
  }
}
