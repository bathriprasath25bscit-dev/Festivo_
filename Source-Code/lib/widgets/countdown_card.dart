import 'package:material_ui/material_ui.dart';

import '../models/festival.dart';
import '../theme/app_theme.dart';

/// Spotlight countdown card for the next upcoming Tamil festival.
class CountdownCard extends StatelessWidget {
  const CountdownCard({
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
    final countdownLabel = daysRemaining == 0
        ? 'Today'
        : daysRemaining == 1
            ? '1 day'
            : '$daysRemaining days';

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
                      daysRemaining == 1 ? 'DAY' : 'DAYS',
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
                      'Next Celebration • $countdownLabel away',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: festivo.peacockTeal,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(festival.name, style: theme.textTheme.titleLarge),
                    const SizedBox(height: 2),
                    Text(
                      '${festival.tamilName} • ${festival.dateLabel}',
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
