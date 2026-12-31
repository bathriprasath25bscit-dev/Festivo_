import 'package:material_ui/material_ui.dart';

/// Custom cultural color tokens exposed via `Theme.of(context).extension<FestivoColors>()`.
@immutable
class FestivoColors extends ThemeExtension<FestivoColors> {
  const FestivoColors({
    required this.kungumam,
    required this.manjalGold,
    required this.peacockTeal,
    required this.sandalwood,
    required this.cardBorder,
    required this.heroGradientStart,
    required this.heroGradientEnd,
  });

  final Color kungumam;
  final Color manjalGold;
  final Color peacockTeal;
  final Color sandalwood;
  final Color cardBorder;
  final Color heroGradientStart;
  final Color heroGradientEnd;

  static const light = FestivoColors(
    kungumam: Color(0xFFB83B1D),
    manjalGold: Color(0xFFD49A2A),
    peacockTeal: Color(0xFF1E6B7B),
    sandalwood: Color(0xFFF6ECE0),
    cardBorder: Color(0xFFEADBC8),
    heroGradientStart: Color(0xFFB83B1D),
    heroGradientEnd: Color(0xFFD49A2A),
  );

  static const dark = FestivoColors(
    kungumam: Color(0xFFE57354),
    manjalGold: Color(0xFFE8B84B),
    peacockTeal: Color(0xFF5FB0C0),
    sandalwood: Color(0xFF261F1B),
    cardBorder: Color(0xFF3A2F29),
    heroGradientStart: Color(0xFF8C2A12),
    heroGradientEnd: Color(0xFF9E6E14),
  );

  @override
  FestivoColors copyWith({
    Color? kungumam,
    Color? manjalGold,
    Color? peacockTeal,
    Color? sandalwood,
    Color? cardBorder,
    Color? heroGradientStart,
    Color? heroGradientEnd,
  }) {
    return FestivoColors(
      kungumam: kungumam ?? this.kungumam,
      manjalGold: manjalGold ?? this.manjalGold,
      peacockTeal: peacockTeal ?? this.peacockTeal,
      sandalwood: sandalwood ?? this.sandalwood,
      cardBorder: cardBorder ?? this.cardBorder,
      heroGradientStart: heroGradientStart ?? this.heroGradientStart,
      heroGradientEnd: heroGradientEnd ?? this.heroGradientEnd,
    );
  }

  @override
  FestivoColors lerp(ThemeExtension<FestivoColors>? other, double t) {
    if (other is! FestivoColors) return this;
    return FestivoColors(
      kungumam: Color.lerp(kungumam, other.kungumam, t)!,
      manjalGold: Color.lerp(manjalGold, other.manjalGold, t)!,
      peacockTeal: Color.lerp(peacockTeal, other.peacockTeal, t)!,
      sandalwood: Color.lerp(sandalwood, other.sandalwood, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      heroGradientStart: Color.lerp(heroGradientStart, other.heroGradientStart, t)!,
      heroGradientEnd: Color.lerp(heroGradientEnd, other.heroGradientEnd, t)!,
    );
  }
}

/// Material 3 light and dark themes inspired by Tamil cultural colors and modern typography.
abstract final class AppTheme {
  static const Color seed = Color(0xFFB83B1D);
  static const Color turmericGold = Color(0xFFD49A2A);
  static const Color peacockTeal = Color(0xFF1E6B7B);

  static TextTheme _buildTextTheme(TextTheme base) {
    return base.copyWith(
      displaySmall: base.displaySmall?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
        height: 1.15,
      ),
      headlineMedium: base.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
        height: 1.2,
      ),
      headlineSmall: base.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.1,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: base.bodyLarge?.copyWith(height: 1.5),
      bodyMedium: base.bodyMedium?.copyWith(height: 1.45),
      labelLarge: base.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    );
  }

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      secondary: turmericGold,
      tertiary: peacockTeal,
      brightness: Brightness.light,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFFFDF8F3),
      textTheme: _buildTextTheme(ThemeData.light().textTheme),
      extensions: const [FestivoColors.light],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: const Color(0xFFFDF8F3),
        foregroundColor: colorScheme.onSurface,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          side: BorderSide(color: FestivoColors.light.cardBorder),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        side: BorderSide(color: FestivoColors.light.cardBorder),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFFFAF2E8),
        indicatorColor: colorScheme.primaryContainer,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      secondary: turmericGold,
      tertiary: peacockTeal,
      brightness: Brightness.dark,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFF161210),
      textTheme: _buildTextTheme(ThemeData.dark().textTheme),
      extensions: const [FestivoColors.dark],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: const Color(0xFF161210),
        foregroundColor: colorScheme.onSurface,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          side: BorderSide(color: FestivoColors.dark.cardBorder),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        side: BorderSide(color: FestivoColors.dark.cardBorder),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF1E1815),
        indicatorColor: colorScheme.primaryContainer,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
    );
  }
}
