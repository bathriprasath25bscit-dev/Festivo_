import 'package:material_ui/material_ui.dart';

import '../models/festival.dart';
import '../theme/app_theme.dart';

/// Compact horizontal card for upcoming Tamil festivals with countdown badge.
class UpcomingFestivalTile extends StatelessWidget {
  const UpcomingFestivalTile({
    super.key,
    required this.festival,
    required this.daysRemaining,
    this.onTap,
  });

  final Festival festival;
  final int daysRemaining;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;

    return SizedBox(
      width: 210,
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: festivo.sandalwood,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    daysRemaining == 0 ? 'Today' : 'In $daysRemaining days',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: festivo.kungumam,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      festival.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${festival.tamilMonth} • ${festival.dateLabel}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
