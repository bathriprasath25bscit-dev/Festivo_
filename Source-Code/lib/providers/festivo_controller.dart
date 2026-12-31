import 'package:flutter/foundation.dart';

import '../models/festival.dart';
import '../services/checklist_storage_service.dart';
import '../services/favorites_storage_service.dart';
import '../services/festival_calendar_service.dart';
import '../services/festival_repository.dart';

/// Manages festival search, filtering, favorites, and preparation activity checklists.
class FestivoController extends ChangeNotifier {
  FestivoController({
    ChecklistStorageService? storage,
    FavoritesStorageService? favoritesStorage,
  })  : _storage = storage ?? ChecklistStorageService(),
        _favoritesStorage = favoritesStorage ?? FavoritesStorageService();

  final ChecklistStorageService _storage;
  final FavoritesStorageService _favoritesStorage;

  String _selectedCategory = 'All';
  int? _selectedMonth;
  String _searchQuery = '';
  Set<String> _completedTaskIds = <String>{};
  Map<String, List<ChecklistTask>> _customTasksByFestival = {};
  Set<String> _favoriteIds = <String>{};
  bool _initialized = false;
  int _nextTaskSeq = 1;

  String get selectedCategory => _selectedCategory;
  int? get selectedMonth => _selectedMonth;
  String get searchQuery => _searchQuery;
  bool get hasActiveSearch => _searchQuery.trim().isNotEmpty;
  bool get hasActiveFilters =>
      _selectedCategory != 'All' || _selectedMonth != null || hasActiveSearch;
  bool get isInitialized => _initialized;

  List<Festival> get allFestivals => FestivalRepository.festivals;

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  List<Festival> get favoriteFestivals =>
      allFestivals.where((festival) => _favoriteIds.contains(festival.id)).toList();

  List<Festival> get filteredFestivals {
    final query = _searchQuery.trim().toLowerCase();
    return allFestivals.where((festival) {
      final matchesCategory =
          _selectedCategory == 'All' || festival.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (_selectedMonth != null && festival.month != _selectedMonth) {
        return false;
      }
      if (query.isEmpty) return true;
      final englishMonth =
          FestivalCalendarService.monthNames[festival.month - 1].toLowerCase();
      return festival.name.toLowerCase().contains(query) ||
          festival.tamilName.toLowerCase().contains(query) ||
          festival.tamilMonth.toLowerCase().contains(query) ||
          englishMonth.contains(query) ||
          festival.shortDescription.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> init() async {
    if (_initialized) return;
    _completedTaskIds = await _storage.loadCompletedTaskIds();
    _customTasksByFestival = await _storage.loadCustomTasksByFestival();
    _favoriteIds = await _favoritesStorage.loadFavoriteIds();
    _initialized = true;
    notifyListeners();
  }

  void setCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void setMonth(int? month) {
    if (_selectedMonth == month) return;
    _selectedMonth = month;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void clearSearch() {
    setSearchQuery('');
  }

  void clearFilters() {
    if (!hasActiveFilters) return;
    _selectedCategory = 'All';
    _selectedMonth = null;
    _searchQuery = '';
    notifyListeners();
  }

  bool isFavorite(String festivalId) => _favoriteIds.contains(festivalId);

  Future<void> toggleFavorite(String festivalId) async {
    final updated = Set<String>.from(_favoriteIds);
    if (updated.contains(festivalId)) {
      updated.remove(festivalId);
    } else {
      updated.add(festivalId);
    }
    _favoriteIds = updated;
    notifyListeners();
    await _favoritesStorage.saveFavoriteIds(updated);
  }

  /// Returns built-in and user-created preparation tasks for [festival].
  List<ChecklistTask> tasksFor(Festival festival) {
    final custom = _customTasksByFestival[festival.id] ?? const <ChecklistTask>[];
    return [...festival.checklist, ...custom];
  }

  bool isTaskCompleted(String taskId) => _completedTaskIds.contains(taskId);

  int completedCountFor(Festival festival) =>
      tasksFor(festival).where((task) => _completedTaskIds.contains(task.id)).length;

  double completionProgressFor(Festival festival) {
    final tasks = tasksFor(festival);
    if (tasks.isEmpty) return 0;
    return completedCountFor(festival) / tasks.length;
  }

  int get totalTaskCount =>
      allFestivals.fold<int>(0, (sum, f) => sum + tasksFor(f).length);

  int get totalCompletedCount =>
      allFestivals.fold<int>(0, (sum, f) => sum + completedCountFor(f));

  double get overallProgress =>
      totalTaskCount == 0 ? 0 : totalCompletedCount / totalTaskCount;

  int get completedFestivalsCount => allFestivals.where((f) {
        final tasks = tasksFor(f);
        return tasks.isNotEmpty && completedCountFor(f) == tasks.length;
      }).length;

  Future<void> resetChecklistFor(Festival festival) async {
    final taskIds = tasksFor(festival).map((t) => t.id).toSet();
    final updated = Set<String>.from(_completedTaskIds)..removeAll(taskIds);
    if (updated.length == _completedTaskIds.length) return;
    _completedTaskIds = updated;
    notifyListeners();
    await _storage.saveCompletedTaskIds(updated);
  }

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

  Future<void> addActivity(String festivalId, String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    final id = 'custom_${festivalId}_${DateTime.now().microsecondsSinceEpoch}_${_nextTaskSeq++}';
    final task = ChecklistTask(id: id, title: trimmed, isCustom: true);
    final updatedList = List<ChecklistTask>.from(
      _customTasksByFestival[festivalId] ?? const <ChecklistTask>[],
    )..add(task);
    _customTasksByFestival = {
      ..._customTasksByFestival,
      festivalId: updatedList,
    };
    notifyListeners();
    await _storage.saveCustomTasksByFestival(_customTasksByFestival);
  }

  Future<void> editActivity(String festivalId, String taskId, String newTitle) async {
    final trimmed = newTitle.trim();
    if (trimmed.isEmpty) return;
    final current = _customTasksByFestival[festivalId];
    if (current == null) return;
    final updatedList = current
        .map((task) => task.id == taskId ? task.copyWith(title: trimmed) : task)
        .toList();
    _customTasksByFestival = {
      ..._customTasksByFestival,
      festivalId: updatedList,
    };
    notifyListeners();
    await _storage.saveCustomTasksByFestival(_customTasksByFestival);
  }

  Future<void> deleteActivity(String festivalId, String taskId) async {
    final current = _customTasksByFestival[festivalId];
    if (current == null) return;
    final updatedList = current.where((task) => task.id != taskId).toList();
    final updatedMap = Map<String, List<ChecklistTask>>.from(_customTasksByFestival);
    if (updatedList.isEmpty) {
      updatedMap.remove(festivalId);
    } else {
      updatedMap[festivalId] = updatedList;
    }
    _customTasksByFestival = updatedMap;
    if (_completedTaskIds.contains(taskId)) {
      _completedTaskIds = Set<String>.from(_completedTaskIds)..remove(taskId);
      await _storage.saveCompletedTaskIds(_completedTaskIds);
    }
    notifyListeners();
    await _storage.saveCustomTasksByFestival(_customTasksByFestival);
  }
}
