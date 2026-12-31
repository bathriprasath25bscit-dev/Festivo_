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
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    required this.onSelectTab,
  });

  final FestivoController controller;
  final ValueChanged<AppTab> onSelectTab;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;
    final now = DateTime.now();
    final upcoming = FestivalRepository.upcomingFrom(now);
    final nextFestival = upcoming.first;
    final featured = controller.allFestivals.take(2).toList();

    return SafeArea(
      child: ResponsiveContainer(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            FestiveHeroBanner(
              title: AppConstants.appName,
              subtitle: AppConstants.tagline,
              festivalCount: controller.allFestivals.length,
            ),
            const SizedBox(height: 20),
            const SectionHeader(
              title: 'Festival Countdown',
              subtitle: 'Soonest celebration on the Tamil calendar',
            ),
            const SizedBox(height: 10),
            CountdownCard(
              festival: nextFestival,
              daysRemaining: nextFestival.daysUntil(now),
            ),
            const SizedBox(height: 22),
            SectionHeader(
              title: 'Upcoming Festivals',
              subtitle: 'Plan ahead for seasonal observances',
              trailing: TextButton(
                onPressed: () => onSelectTab(AppTab.calendar),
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
                  onPressed: () => onSelectTab(AppTab.festivals),
                ),
                ActionChip(
                  avatar: Icon(Icons.calendar_month_outlined, size: 18, color: festivo.peacockTeal),
                  label: const Text('View Calendar'),
                  onPressed: () => onSelectTab(AppTab.calendar),
                ),
                ActionChip(
                  avatar: Icon(Icons.checklist_outlined, size: 18, color: festivo.manjalGold),
                  label: const Text('Plan Activities'),
                  onPressed: () => onSelectTab(AppTab.activities),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SectionHeader(
              title: 'Featured Celebrations',
              subtitle: 'Highlights from the Tamil festival year',
              trailing: TextButton(
                onPressed: () => onSelectTab(AppTab.festivals),
                child: const Text('See all'),
              ),
            ),
            const SizedBox(height: 12),
            for (final festival in featured) ...[
              FestivalCard(
                festival: festival,
                completedTasks: controller.completedCountFor(festival),
                onTap: () => AppRoutes.openFestivalDetail(
                  context,
                  festival: festival,
                  controller: controller,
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
