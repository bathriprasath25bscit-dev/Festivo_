import 'package:material_ui/material_ui.dart';

import '../models/festival.dart';
import '../theme/app_theme.dart';

/// Spotlight countdown card for the next upcoming or ongoing Tamil festival.
class CountdownCard extends StatelessWidget {
  const CountdownCard({
    super.key,
    required this.festival,
    required this.daysRemaining,
    required this.targetDateLabel,
    this.status = FestivalStatus.upcoming,
    this.onTap,
  });

  final Festival festival;
  final int daysRemaining;
  final String targetDateLabel;
  final FestivalStatus status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;

    final statusLabel = switch (status) {
      FestivalStatus.ongoing => 'Happening Now',
      FestivalStatus.upcoming =>
        daysRemaining == 1 ? 'Upcoming • 1 day left' : 'Upcoming • $daysRemaining days left',
      FestivalStatus.completed =>
        'Next Year • $daysRemaining ${daysRemaining == 1 ? 'day' : 'days'} away',
    };

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 72,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: festivo.sandalwood,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      daysRemaining == 0 ? 'NOW' : '$daysRemaining',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: festivo.kungumam,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      daysRemaining == 0
                          ? 'LIVE'
                          : daysRemaining == 1
                              ? 'DAY'
                              : 'DAYS',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: festivo.kungumam,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      statusLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: festivo.peacockTeal,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(festival.name, style: theme.textTheme.titleLarge),
                    const SizedBox(height: 2),
                    Text(
                      '${festival.tamilName} • $targetDateLabel',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, size: 16, color: festivo.kungumam),
            ],
          ),
        ),
      ),
    );
  }
}
