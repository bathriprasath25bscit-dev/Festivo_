import 'package:material_ui/material_ui.dart';

import '../models/festival.dart';
import '../providers/festivo_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_layout.dart';

/// Detailed view of a festival's banner image, metadata, significance, traditions, guide, and checklist.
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
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final tasks = controller.tasksFor(festival);
        final completed = controller.completedCountFor(festival);
        final total = tasks.length;

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                foregroundColor: Colors.white,
                backgroundColor: festivo.kungumam,
                actions: [
                  IconButton(
                    tooltip: controller.isFavorite(festival.id)
                        ? 'Remove favorite'
                        : 'Bookmark festival',
                    icon: Icon(
                      controller.isFavorite(festival.id)
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                    ),
                    onPressed: () => controller.toggleFavorite(festival.id),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    festival.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  background: Stack(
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
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.25),
                              Colors.black.withValues(alpha: 0.65),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: ResponsiveContainer(
                  maxWidth: 840,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${festival.tamilName} • ${festival.tamilMonth}',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: festivo.kungumam,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _MetaPill(
                              icon: Icons.category_outlined,
                              label: festival.category,
                            ),
                            _MetaPill(
                              icon: Icons.calendar_today_outlined,
                              label: festival.dateLabel,
                            ),
                            _MetaPill(
                              icon: Icons.schedule_outlined,
                              label: festival.durationDays == 1
                                  ? '1 day'
                                  : '${festival.durationDays} days',
                            ),
                            _MetaPill(
                              icon: Icons.place_outlined,
                              label: festival.region,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        if (festival.history.isNotEmpty) ...[
                          _SectionCard(
                            title: 'History & Origins',
                            child: Text(festival.history, style: theme.textTheme.bodyMedium),
                          ),
                          const SizedBox(height: 12),
                        ],
                        _SectionCard(
                          title: 'Cultural Significance',
                          child: Text(festival.significance, style: theme.textTheme.bodyMedium),
                        ),
                        if (festival.traditionalFoods.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          _SectionCard(
                            title: 'Traditional Food',
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (final food in festival.traditionalFoods)
                                  Chip(
                                    avatar: Icon(
                                      Icons.restaurant_outlined,
                                      size: 16,
                                      color: festivo.kungumam,
                                    ),
                                    label: Text(food),
                                  ),
                              ],
                            ),
                          ),
                        ],
                        if (festival.rituals.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          _SectionCard(
                            title: 'Rituals',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final ritual in festival.rituals)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 6),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Icon(
                                          Icons.auto_awesome_outlined,
                                          size: 16,
                                          color: festivo.manjalGold,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(child: Text(ritual)),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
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
                          title: 'Planning Checklist ($completed/$total completed)',
                          child: Column(
                            children: [
                              LinearProgressIndicator(
                                value: total == 0 ? 0 : completed / total,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              const SizedBox(height: 8),
                              for (final task in tasks)
                                CheckboxListTile(
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                  value: controller.isTaskCompleted(task.id),
                                  title: Text(
                                    task.title,
                                    style: TextStyle(
                                      color: colors.onSurface,
                                    ),
                                  ),
                                  onChanged: (_) => controller.toggleTask(task.id),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colors.primary),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium,
            ),
          ),
        ],
      ),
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
