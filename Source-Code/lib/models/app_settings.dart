import 'package:material_ui/material_ui.dart';

import '../core/l10n/app_strings.dart';

/// User-configurable application settings persisted locally.
class AppSettings {
  const AppSettings({
    this.themeMode = ThemeMode.system,
    this.showCompletedFestivals = true,
    this.showTamilScript = true,
    this.language = AppLanguage.english,
  });

  final ThemeMode themeMode;
  final bool showCompletedFestivals;
  final bool showTamilScript;
  final AppLanguage language;

  AppSettings copyWith({
    ThemeMode? themeMode,
    bool? showCompletedFestivals,
    bool? showTamilScript,
    AppLanguage? language,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      showCompletedFestivals: showCompletedFestivals ?? this.showCompletedFestivals,
      showTamilScript: showTamilScript ?? this.showTamilScript,
      language: language ?? this.language,
    );
  }

  Map<String, Object?> toMap() => {
        'themeMode': themeMode.name,
        'showCompletedFestivals': showCompletedFestivals,
        'showTamilScript': showTamilScript,
        'language': language.code,
      };

  factory AppSettings.fromMap(Map<String, Object?> map) {
    final modeName = map['themeMode'] as String?;
    final mode = ThemeMode.values.firstWhere(
      (m) => m.name == modeName,
      orElse: () => ThemeMode.system,
    );
    return AppSettings(
      themeMode: mode,
      showCompletedFestivals: (map['showCompletedFestivals'] as bool?) ?? true,
      showTamilScript: (map['showTamilScript'] as bool?) ?? true,
      language: AppLanguage.fromCode(map['language'] as String?),
    );
  }
}
