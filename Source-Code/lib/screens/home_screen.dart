import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../providers/festivo_controller.dart';
import '../routes/app_routes.dart';
import '../services/festival_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/countdown_card.dart';
import '../widgets/festival_card.dart';
import '../widgets/festive_hero_banner.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import '../widgets/upcoming_festival_tile.dart';

/// Home dashboard featuring countdowns, upcoming festivals, featured celebrations, and quick actions.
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
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;
    final now = DateTime.now();
    final upcoming = FestivalRepository.upcomingFrom(now);
    final nextFestival = upcoming.first;

    final featured = widget.controller.allFestivals
        .where((f) => _featuredCategory == 'All' || f.category == _featuredCategory)
        .take(2)
        .toList();

    final totalTasks = widget.controller.allFestivals.fold<int>(
      0,
      (sum, f) => sum + f.checklist.length,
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
              subtitle: 'Tap to view traditions and celebration guide',
            ),
            const SizedBox(height: 10),
            CountdownCard(
              festival: nextFestival,
              daysRemaining: nextFestival.daysUntil(now),
              onTap: () => AppRoutes.openFestivalDetail(
                context,
                festival: nextFestival,
                controller: widget.controller,
              ),
            ),
            const SizedBox(height: 22),
            SectionHeader(
              title: 'Upcoming Festivals',
              subtitle: 'Tap any upcoming celebration for details',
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
            const SizedBox(height: 22),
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
