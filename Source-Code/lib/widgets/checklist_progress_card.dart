import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Displays overall checklist completion progress across all Tamil festivals.
class ChecklistProgressCard extends StatelessWidget {
  const ChecklistProgressCard({
    super.key,
    required this.completedTasks,
    required this.totalTasks,
    required this.completedFestivals,
    required this.totalFestivals,
    this.title = 'Overall Preparation Progress',
  });

  final int completedTasks;
  final int totalTasks;
  final int completedFestivals;
  final int totalFestivals;
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;
    final progress = totalTasks == 0 ? 0.0 : completedTasks / totalTasks;
    final percent = (progress * 100).round();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.trending_up_rounded, color: festivo.kungumam),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: festivo.sandalwood,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$percent%',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: festivo.kungumam,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                spacing: 12,
                runSpacing: 4,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  Text(
                    '$completedTasks of $totalTasks tasks completed',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    '$completedFestivals/$totalFestivals festivals ready',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: festivo.peacockTeal,
                      fontWeight: FontWeight.w600,
                    ),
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
