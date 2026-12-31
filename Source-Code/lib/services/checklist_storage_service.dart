import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

/// Persists completed festival checklist task IDs locally.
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
}
