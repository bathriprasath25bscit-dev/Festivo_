import 'package:flutter/foundation.dart';

import '../models/festival.dart';
import '../services/checklist_storage_service.dart';
import '../services/festival_repository.dart';

/// Manages festival filtering, search, and checklist completion state.
class FestivoController extends ChangeNotifier {
  FestivoController({ChecklistStorageService? storage})
      : _storage = storage ?? ChecklistStorageService();

  final ChecklistStorageService _storage;

  String _selectedCategory = 'All';
  String _searchQuery = '';
  Set<String> _completedTaskIds = <String>{};
  bool _initialized = false;

  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isInitialized => _initialized;

  List<Festival> get allFestivals => FestivalRepository.festivals;

  List<Festival> get filteredFestivals {
    final query = _searchQuery.trim().toLowerCase();
    return allFestivals.where((festival) {
      final matchesCategory =
          _selectedCategory == 'All' || festival.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;
      return festival.name.toLowerCase().contains(query) ||
          festival.tamilName.toLowerCase().contains(query) ||
          festival.tamilMonth.toLowerCase().contains(query) ||
          festival.shortDescription.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> init() async {
    if (_initialized) return;
    _completedTaskIds = await _storage.loadCompletedTaskIds();
    _initialized = true;
    notifyListeners();
  }

  void setCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  bool isTaskCompleted(String taskId) => _completedTaskIds.contains(taskId);

  int completedCountFor(Festival festival) =>
      festival.checklist.where((task) => _completedTaskIds.contains(task.id)).length;

  Future<void> toggleTask(String taskId) async {
    final updated = Set<String>.from(_completedTaskIds);
    if (updated.contains(taskId)) {
      updated.remove(taskId);
    } else {
      updated.add(taskId);
    }
    _completedTaskIds = updated;
    notifyListeners();
    await _storage.saveCompletedTaskIds(updated);
  }
}
