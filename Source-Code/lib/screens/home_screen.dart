import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../providers/festivo_controller.dart';
import '../routes/app_routes.dart';
import '../services/festival_calendar_service.dart';
import '../services/festival_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/countdown_card.dart';
import '../widgets/festival_card.dart';
import '../widgets/festive_hero_banner.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import '../widgets/upcoming_festival_tile.dart';

/// Home dashboard featuring countdowns, upcoming/completed festivals, featured celebrations, and quick actions.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    required this.onSelectTab,
  });

  final FestivoController controller;
  final ValueChanged<AppTab> onSelectTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _featuredCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;
    final now = DateTime.now();
    final upcoming = FestivalRepository.upcomingFrom(now);
    final nextFestival = upcoming.first;
    final nextDate = nextFestival.nextOccurrence(now);
    final completedThisYear = FestivalCalendarService.completedInYear(now);
    final favorites = widget.controller.favoriteFestivals;

    final featured = widget.controller.allFestivals
        .where((f) => _featuredCategory == 'All' || f.category == _featuredCategory)
        .take(2)
        .toList();

    final totalTasks = widget.controller.allFestivals.fold<int>(
      0,
      (sum, f) => sum + widget.controller.tasksFor(f).length,
    );
    final doneTasks = widget.controller.allFestivals.fold<int>(
      0,
      (sum, f) => sum + widget.controller.completedCountFor(f),
    );

    return SafeArea(
      child: ResponsiveContainer(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            FestiveHeroBanner(
              title: AppConstants.appName,
              subtitle: AppConstants.tagline,
              festivalCount: widget.controller.allFestivals.length,
            ),
            const SizedBox(height: 20),
            const SectionHeader(
              title: 'Festival Countdown',
              subtitle: 'Calculated from configured yearly celebration dates',
            ),
            const SizedBox(height: 10),
            CountdownCard(
              festival: nextFestival,
              daysRemaining: nextFestival.daysUntil(now),
              targetDateLabel: FestivalCalendarService.formatShortDate(nextDate),
              status: nextFestival.statusOn(now),
              onTap: () => AppRoutes.openFestivalDetail(
                context,
                festival: nextFestival,
                controller: widget.controller,
              ),
            ),
            const SizedBox(height: 22),
            SectionHeader(
              title: 'Upcoming Festivals',
              subtitle: 'Next occurrences sorted by days remaining',
              trailing: TextButton(
                onPressed: () => widget.onSelectTab(AppTab.calendar),
                child: const Text('Calendar'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 120,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: upcoming.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final festival = upcoming[index];
                  return UpcomingFestivalTile(
                    festival: festival,
                    daysRemaining: festival.daysUntil(now),
                    onTap: () => AppRoutes.openFestivalDetail(
                      context,
                      festival: festival,
                      controller: widget.controller,
                    ),
                  );
                },
              ),
            ),
            if (widget.controller.appSettings.showCompletedFestivals &&
                completedThisYear.isNotEmpty) ...[
              const SizedBox(height: 22),
              SectionHeader(
                title: 'Completed in ${now.year}',
                subtitle: 'Celebrations already observed this year',
                trailing: Text(
                  '${completedThisYear.length} completed',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              for (final festival in completedThisYear.take(2)) ...[
                Card(
                  child: ListTile(
                    leading: Icon(Icons.check_circle_outline, color: festivo.peacockTeal),
                    title: Text(
                      festival.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      'Observed ${FestivalCalendarService.formatShortDate(festival.occurrenceForYear(now.year))} • Next in ${festival.daysUntil(now)} days',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => AppRoutes.openFestivalDetail(
                      context,
                      festival: festival,
                      controller: widget.controller,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ],
            const SizedBox(height: 18),
            const SectionHeader(
              title: 'Quick Actions',
              subtitle: 'Jump directly to festivals, dates, or activity checklists',
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ActionChip(
                  avatar: Icon(Icons.celebration_outlined, size: 18, color: festivo.kungumam),
                  label: const Text('Browse Festivals'),
                  onPressed: () => widget.onSelectTab(AppTab.festivals),
                ),
                ActionChip(
                  avatar: Icon(Icons.calendar_month_outlined, size: 18, color: festivo.peacockTeal),
                  label: const Text('View Calendar'),
                  onPressed: () => widget.onSelectTab(AppTab.calendar),
                ),
                ActionChip(
                  avatar: Icon(Icons.checklist_outlined, size: 18, color: festivo.manjalGold),
                  label: Text('Plan Activities ($doneTasks/$totalTasks)'),
                  onPressed: () => widget.onSelectTab(AppTab.activities),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SectionHeader(
              title: 'Favorite Festivals',
              subtitle: 'Your bookmarked celebrations',
              trailing: Text(
                '${favorites.length} saved',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.primary,
                ),
              ),
            ),
            const SizedBox(height: 10),
            if (favorites.isEmpty)
              Card(
                child: ListTile(
                  leading: Icon(Icons.bookmark_border, color: festivo.kungumam),
                  title: const Text('No favorite festivals yet'),
                  subtitle: const Text('Tap the bookmark icon on any festival to save it here.'),
                  trailing: TextButton(
                    onPressed: () => widget.onSelectTab(AppTab.festivals),
                    child: const Text('Browse'),
                  ),
                ),
              )
            else
              for (final festival in favorites) ...[
                FestivalCard(
                  festival: festival,
                  completedTasks: widget.controller.completedCountFor(festival),
                  isFavorite: true,
                  onToggleFavorite: () => widget.controller.toggleFavorite(festival.id),
                  onTap: () => AppRoutes.openFestivalDetail(
                    context,
                    festival: festival,
                    controller: widget.controller,
                  ),
                ),
                const SizedBox(height: 12),
              ],
            const SizedBox(height: 18),
            SectionHeader(
              title: 'Featured Celebrations',
              subtitle: 'Filter highlights by Tamil festival category',
              trailing: TextButton(
                onPressed: () => widget.onSelectTab(AppTab.festivals),
                child: const Text('See all'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: FestivalRepository.categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = FestivalRepository.categories[index];
                  return ChoiceChip(
                    label: Text(category),
                    selected: _featuredCategory == category,
                    onSelected: (_) => setState(() => _featuredCategory = category),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            for (final festival in featured) ...[
              FestivalCard(
                festival: festival,
                completedTasks: widget.controller.completedCountFor(festival),
                isFavorite: widget.controller.isFavorite(festival.id),
                onToggleFavorite: () => widget.controller.toggleFavorite(festival.id),
                onTap: () => AppRoutes.openFestivalDetail(
                  context,
                  festival: festival,
                  controller: widget.controller,
                ),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}
