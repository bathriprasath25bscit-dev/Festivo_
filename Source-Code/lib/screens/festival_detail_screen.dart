import 'package:material_ui/material_ui.dart';

import '../models/festival.dart';
import '../providers/festivo_controller.dart';
import '../widgets/responsive_layout.dart';

/// Detailed view of a festival's cultural significance, traditions, guide, and checklist.
class FestivalDetailScreen extends StatelessWidget {
  const FestivalDetailScreen({
    super.key,
    required this.festival,
    required this.controller,
  });

  final Festival festival;
  final FestivoController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(title: Text(festival.name)),
          body: ResponsiveContainer(
            maxWidth: 840,
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                Text(
                  '${festival.tamilName} • ${festival.tamilMonth}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Celebration Window: ${festival.dateLabel}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                _SectionCard(
                  title: 'Cultural Significance',
                  child: Text(festival.significance, style: theme.textTheme.bodyMedium),
                ),
                const SizedBox(height: 12),
                _SectionCard(
                  title: 'Traditions',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final item in festival.traditions)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('• '),
                              Expanded(child: Text(item)),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _SectionCard(
                  title: 'Simple Celebration Guide',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < festival.guideSteps.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text('${i + 1}. ${festival.guideSteps[i]}'),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _SectionCard(
                  title: 'Planning Checklist',
                  child: Column(
                    children: [
                      for (final task in festival.checklist)
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          value: controller.isTaskCompleted(task.id),
                          title: Text(task.title),
                          onChanged: (_) => controller.toggleTask(task.id),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}
