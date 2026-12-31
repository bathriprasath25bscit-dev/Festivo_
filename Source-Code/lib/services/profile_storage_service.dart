import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/validators.dart';
import '../models/app_settings.dart';
import '../models/user_profile.dart';

/// Persists local user profile and app settings with safe validation.
class ProfileStorageService {
  Future<UserProfile> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final decoded = FestivoValidators.safeDecodeJsonMap(
      prefs.getString(AppConstants.userProfileStorageKey),
    );
    if (decoded == null) return const UserProfile();
    final parsed = UserProfile.fromMap(decoded);
    if (FestivoValidators.validateDisplayName(parsed.displayName) != null) {
      return parsed.copyWith(displayName: 'Festivo Explorer');
    }
    return parsed;
  }

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.userProfileStorageKey,
      jsonEncode(profile.toMap()),
    );
  }

  Future<AppSettings> loadAppSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final decoded = FestivoValidators.safeDecodeJsonMap(
      prefs.getString(AppConstants.appSettingsStorageKey),
    );
    if (decoded == null) return const AppSettings();
    return AppSettings.fromMap(decoded);
  }

  Future<void> saveAppSettings(AppSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.appSettingsStorageKey,
      jsonEncode(settings.toMap()),
    );
  }
}
