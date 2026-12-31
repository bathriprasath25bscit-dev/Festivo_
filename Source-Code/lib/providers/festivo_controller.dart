import 'package:flutter/foundation.dart';

import '../models/festival.dart';
import '../services/checklist_storage_service.dart';
import '../services/favorites_storage_service.dart';
import '../services/festival_calendar_service.dart';
import '../services/festival_repository.dart';

/// Manages festival search, month/category filtering, favorites, and checklist state.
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
  Set<String> _favoriteIds = <String>{};
  bool _initialized = false;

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
