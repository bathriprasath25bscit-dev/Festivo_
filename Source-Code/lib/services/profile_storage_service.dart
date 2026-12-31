import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/validators.dart';
import '../models/app_settings.dart';
import '../models/user_profile.dart';

/// Persists local user profile and app settings with safe validation.
class ProfileStorageService {
  Future<SharedPreferences>? _prefsFuture;
  Future<SharedPreferences> get _prefs =>
      _prefsFuture ??= SharedPreferences.getInstance();

  Future<UserProfile> loadProfile() async {
    final prefs = await _prefs;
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
    final prefs = await _prefs;
    await prefs.setString(
      AppConstants.userProfileStorageKey,
      jsonEncode(profile.toMap()),
    );
  }

  Future<AppSettings> loadAppSettings() async {
    final prefs = await _prefs;
    final decoded = FestivoValidators.safeDecodeJsonMap(
      prefs.getString(AppConstants.appSettingsStorageKey),
    );
    if (decoded == null) return const AppSettings();
    return AppSettings.fromMap(decoded);
  }

  Future<void> saveAppSettings(AppSettings settings) async {
    final prefs = await _prefs;
    await prefs.setString(
      AppConstants.appSettingsStorageKey,
      jsonEncode(settings.toMap()),
    );
  }
}
