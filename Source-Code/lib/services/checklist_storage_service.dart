import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../models/festival.dart';

/// Persists completed checklist task IDs and user-created preparation activities locally.
class ChecklistStorageService {
  Future<Set<String>> loadCompletedTaskIds() async {
    final prefs = await SharedPreferences.getInstance();
    final items = prefs.getStringList(AppConstants.checklistStorageKey) ?? const [];
    return items.toSet();
  }

  Future<void> saveCompletedTaskIds(Set<String> taskIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(AppConstants.checklistStorageKey, taskIds.toList());
  }

  Future<Map<String, List<ChecklistTask>>> loadCustomTasksByFestival() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.customTasksStorageKey);
    if (raw == null || raw.isEmpty) return {};

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final result = <String, List<ChecklistTask>>{};
    for (final entry in decoded.entries) {
      final list = entry.value as List<dynamic>;
      result[entry.key] = list
          .map((item) => ChecklistTask.fromMap(Map<String, Object?>.from(item as Map)))
          .toList();
    }
    return result;
  }

  Future<void> saveCustomTasksByFestival(Map<String, List<ChecklistTask>> tasksByFestival) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = <String, List<Map<String, Object?>>>{
      for (final entry in tasksByFestival.entries)
        if (entry.value.isNotEmpty)
          entry.key: entry.value.map((task) => task.toMap()).toList(),
    };
    await prefs.setString(AppConstants.customTasksStorageKey, jsonEncode(encoded));
  }
}
