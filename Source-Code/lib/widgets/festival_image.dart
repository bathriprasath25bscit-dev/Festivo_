import 'package:material_ui/material_ui.dart';

import '../models/festival.dart';
import '../theme/app_theme.dart';

/// Pre-warms Flutter's in-memory ImageCache for bundled festival banners.
abstract final class FestivalImageCache {
  static const List<String> _bundledAssets = [
    'assets/images/harvest.png',
    'assets/images/new_year.png',
    'assets/images/lights.png',
    'assets/images/devotional.png',
    'assets/images/cultural.png',
  ];

  static Future<void> precacheAll(BuildContext context) {
    return Future.wait(
      _bundledAssets.map((path) async {
        try {
          await precacheImage(
            ResizeImage(AssetImage(path), width: 800, height: 360),
            context,
          );
        } catch (_) {
          // Ignore precache failures in headless/test environments.
        }
      }),
    );
  }
}

/// Optimized festival banner image with memory-capped decoding, caching, and meaningful fallback placeholders.
class FestivalImage extends StatelessWidget {
  const FestivalImage({
    super.key,
    required this.festival,
    this.cacheWidth = 800,
    this.cacheHeight = 360,
    this.assetOverride,
  });

  final Festival festival;
  final int cacheWidth;
  final int cacheHeight;
  final String? assetOverride;

  IconData _categoryIcon(FestivalCategory category) => switch (category) {
        FestivalCategory.harvest => Icons.grass_outlined,
        FestivalCategory.newYear => Icons.wb_sunny_outlined,
        FestivalCategory.lights => Icons.local_fire_department_outlined,
        FestivalCategory.devotional => Icons.temple_hindu_outlined,
        FestivalCategory.cultural => Icons.music_note_outlined,
      };

  Widget _buildPlaceholder(BuildContext context, FestivoColors festivo) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [festivo.heroGradientStart, festivo.heroGradientEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _categoryIcon(festival.categoryType),
              color: Colors.white.withValues(alpha: 0.9),
              size: 32,
            ),
            const SizedBox(height: 4),
            Text(
              festival.tamilName,
              style: theme.textTheme.labelMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.92),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final festivo = Theme.of(context).extension<FestivoColors>() ?? FestivoColors.light;

    return Image.asset(
      assetOverride ?? festival.imageAsset,
      fit: BoxFit.cover,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
      gaplessPlayback: true,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded || frame != null) {
          return child;
        }
        return _buildPlaceholder(context, festivo);
      },
      errorBuilder: (context, _, _) => _buildPlaceholder(context, festivo),
    );
  }
}
