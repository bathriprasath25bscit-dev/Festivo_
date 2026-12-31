import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../providers/festivo_controller.dart';
import '../routes/app_routes.dart';
import '../services/festival_repository.dart';
import '../widgets/festival_card.dart';
import '../widgets/festive_hero_banner.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

/// Home screen for exploring Tamil festivals by search and category.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.controller});

  final FestivoController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivals = controller.filteredFestivals;

    return SafeArea(
      child: ResponsiveContainer(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final columns = ResponsiveBreakpoints.gridColumns(constraints.maxWidth);

            return CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.only(top: 16, bottom: 12),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FestiveHeroBanner(
                          title: AppConstants.appName,
                          subtitle: AppConstants.tagline,
                          festivalCount: controller.allFestivals.length,
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          onChanged: controller.setSearchQuery,
                          decoration: InputDecoration(
                            hintText: 'Search Tamil festivals or months...',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: colors.surfaceContainerLow,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 40,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: FestivalRepository.categories.length,
                            separatorBuilder: (_, _) => const SizedBox(width: 8),
                            itemBuilder: (context, index) {
                              final category = FestivalRepository.categories[index];
                              final selected = controller.selectedCategory == category;
                              return ChoiceChip(
                                label: Text(category),
                                selected: selected,
                                onSelected: (_) => controller.setCategory(category),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                        SectionHeader(
                          title: 'Explore Celebrations',
                          subtitle: 'Tap a festival for traditions, guides & checklists',
                          trailing: Text(
                            '${festivals.length} shown',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (festivals.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Text('No festivals match your search.'),
                    ),
                  )
                else if (columns == 1)
                  SliverPadding(
                    padding: const EdgeInsets.only(bottom: 24),
                    sliver: SliverList.separated(
                      itemCount: festivals.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final festival = festivals[index];
                        return FestivalCard(
                          festival: festival,
                          completedTasks: controller.completedCountFor(festival),
                          onTap: () => AppRoutes.openFestivalDetail(
                            context,
                            festival: festival,
                            controller: controller,
                          ),
                        );
                      },
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.only(bottom: 24),
                    sliver: SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        mainAxisExtent: 235,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final festival = festivals[index];
                          return FestivalCard(
                            festival: festival,
                            completedTasks: controller.completedCountFor(festival),
                            onTap: () => AppRoutes.openFestivalDetail(
                              context,
                              festival: festival,
                              controller: controller,
                            ),
                          );
                        },
                        childCount: festivals.length,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
