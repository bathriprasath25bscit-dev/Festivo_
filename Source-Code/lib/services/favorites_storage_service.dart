import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

/// Persists bookmarked festival IDs locally using SharedPreferences.
class FavoritesStorageService {
  Future<Set<String>> loadFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final items = prefs.getStringList(AppConstants.favoritesStorageKey) ?? const [];
    return items.toSet();
  }

  Future<void> saveFavoriteIds(Set<String> festivalIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(AppConstants.favoritesStorageKey, festivalIds.toList());
  }
}
