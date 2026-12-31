import 'package:material_ui/material_ui.dart';

import '../models/festival.dart';
import '../theme/app_theme.dart';

/// Displays a summary card with banner image for a Tamil festival.
class FestivalCard extends StatelessWidget {
  const FestivalCard({
    super.key,
    required this.festival,
    required this.completedTasks,
    required this.onTap,
    this.isFavorite = false,
    this.onToggleFavorite,
    this.onShare,
  });

  final Festival festival;
  final int completedTasks;
  final VoidCallback onTap;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onShare;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 112,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    festival.imageAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [festivo.heroGradientStart, festivo.heroGradientEnd],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    top: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        festival.category,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  if (onToggleFavorite != null || onShare != null)
                    Positioned(
                      right: 8,
                      top: 6,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (onShare != null)
                            Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: Material(
                                color: Colors.black.withValues(alpha: 0.45),
                                shape: const CircleBorder(),
                                child: IconButton(
                                  tooltip: 'Share ${festival.name}',
                                  icon: const Icon(
                                    Icons.share_outlined,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  onPressed: onShare,
                                ),
                              ),
                            ),
                          if (onToggleFavorite != null)
                            Material(
                              color: Colors.black.withValues(alpha: 0.45),
                              shape: const CircleBorder(),
                              child: IconButton(
                                tooltip: isFavorite ? 'Remove favorite' : 'Bookmark festival',
                                icon: Icon(
                                  isFavorite ? Icons.bookmark : Icons.bookmark_border,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                onPressed: onToggleFavorite,
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.calendar_today_outlined, size: 14, color: festivo.peacockTeal),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          festival.dateLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(festival.name, style: theme.textTheme.titleLarge),
                  const SizedBox(height: 2),
                  Text(
                    '${festival.tamilName} • ${festival.tamilMonth}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: festivo.kungumam,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    festival.shortDescription,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.checklist_outlined, size: 16, color: festivo.manjalGold),
                      const SizedBox(width: 6),
                      Text(
                        '$completedTasks/${festival.checklist.length} planned',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Explore',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: festivo.kungumam,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.arrow_forward_rounded, size: 16, color: festivo.kungumam),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
