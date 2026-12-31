import 'package:material_ui/material_ui.dart';

import '../models/festival.dart';
import '../theme/app_theme.dart';

/// Displays a summary card for a Tamil festival.
class FestivalCard extends StatelessWidget {
  const FestivalCard({
    super.key,
    required this.festival,
    required this.completedTasks,
    required this.onTap,
  });

  final Festival festival;
  final int completedTasks;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: festivo.sandalwood,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      festival.category,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: festivo.kungumam,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(Icons.calendar_today_outlined, size: 14, color: festivo.peacockTeal),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      festival.dateLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(festival.name, style: theme.textTheme.titleLarge),
              const SizedBox(height: 2),
              Text(
                '${festival.tamilName} • ${festival.tamilMonth}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: festivo.kungumam,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                festival.shortDescription,
                maxLines: 3,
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
      ),
    );
  }
}
