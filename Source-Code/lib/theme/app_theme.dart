import 'package:material_ui/material_ui.dart';

/// Material 3 light and dark themes inspired by Tamil cultural colors.
abstract final class AppTheme {
  static const Color seed = Color(0xFFB83B1D);
  static const Color turmericGold = Color(0xFFD49A2A);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          secondary: turmericGold,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFDF8F3),
        cardTheme: const CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          secondary: turmericGold,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF161210),
        cardTheme: const CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
      );
}
