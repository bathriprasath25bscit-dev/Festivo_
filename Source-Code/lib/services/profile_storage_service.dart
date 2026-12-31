import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../models/user_profile.dart';

/// Persists local user profile preferences without requiring account registration.
class ProfileStorageService {
  Future<UserProfile> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.userProfileStorageKey);
    if (raw == null || raw.isEmpty) return const UserProfile();
    return UserProfile.fromMap(
      Map<String, Object?>.from(jsonDecode(raw) as Map),
    );
  }

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.userProfileStorageKey,
      jsonEncode(profile.toMap()),
    );
  }
}
