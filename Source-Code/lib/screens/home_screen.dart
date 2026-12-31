import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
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
    final s = widget.controller.strings;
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
              title: s.appName,
              subtitle: s.appTagline,
              festivalCount: widget.controller.allFestivals.length,
            ),
            const SizedBox(height: 20),
            SectionHeader(
              title: s.festivalCountdown,
              subtitle: s.festivalCountdownSub,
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
              title: s.upcomingFestivals,
              subtitle: s.upcomingFestivalsSub,
              trailing: TextButton(
                onPressed: () => widget.onSelectTab(AppTab.calendar),
                child: Text(s.navCalendar),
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
                title: s.completedInYear(now.year),
                subtitle: s.completedInYearSub,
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
            SectionHeader(
              title: s.quickActions,
              subtitle: s.quickActionsSub,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ActionChip(
                  avatar: Icon(Icons.celebration_outlined, size: 18, color: festivo.kungumam),
                  label: Text(s.browseFestivals),
                  onPressed: () => widget.onSelectTab(AppTab.festivals),
                ),
                ActionChip(
                  avatar: Icon(Icons.calendar_month_outlined, size: 18, color: festivo.peacockTeal),
                  label: Text(s.viewCalendar),
                  onPressed: () => widget.onSelectTab(AppTab.calendar),
                ),
                ActionChip(
                  avatar: Icon(Icons.checklist_outlined, size: 18, color: festivo.manjalGold),
                  label: Text('${s.planActivities} ($doneTasks/$totalTasks)'),
                  onPressed: () => widget.onSelectTab(AppTab.activities),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SectionHeader(
              title: s.favoriteFestivals,
              subtitle: s.favoriteFestivalsSub,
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
                  title: Text(s.noFavoritesYet),
                  subtitle: Text(s.noFavoritesHint),
                  trailing: TextButton(
                    onPressed: () => widget.onSelectTab(AppTab.festivals),
                    child: Text(s.browse),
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
                  onShare: () => widget.controller.shareFestival(festival),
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
              title: s.featuredCelebrations,
              subtitle: s.featuredCelebrationsSub,
              trailing: TextButton(
                onPressed: () => widget.onSelectTab(AppTab.festivals),
                child: Text(s.seeAll),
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
                    label: Text(s.categoryLabel(category)),
                    selected: _featuredCategory == category,
                    onSelected: (_) => setState(() => _featuredCategory = category),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AnimatedSwitcher(
              duration: AppSpacing.fastAnimation,
              child: Column(
                key: ValueKey(_featuredCategory),
                children: [
                  for (final festival in featured) ...[
                    FestivalCard(
                      festival: festival,
                      completedTasks: widget.controller.completedCountFor(festival),
                      isFavorite: widget.controller.isFavorite(festival.id),
                      onToggleFavorite: () => widget.controller.toggleFavorite(festival.id),
                      onShare: () => widget.controller.shareFestival(festival),
                      onTap: () => AppRoutes.openFestivalDetail(
                        context,
                        festival: festival,
                        controller: widget.controller,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
