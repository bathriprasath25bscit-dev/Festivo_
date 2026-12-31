import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

/// Persists bookmarked festival IDs locally using SharedPreferences with cached instance.
class FavoritesStorageService {
  Future<SharedPreferences>? _prefsFuture;
  Future<SharedPreferences> get _prefs =>
      _prefsFuture ??= SharedPreferences.getInstance();

  Future<Set<String>> loadFavoriteIds() async {
    final prefs = await _prefs;
    final items = prefs.getStringList(AppConstants.favoritesStorageKey) ?? const [];
    return items.toSet();
  }

  Future<void> saveFavoriteIds(Set<String> festivalIds) async {
    final prefs = await _prefs;
    await prefs.setStringList(AppConstants.favoritesStorageKey, festivalIds.toList());
  }
}
