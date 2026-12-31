import 'package:material_ui/material_ui.dart';

import '../providers/festivo_controller.dart';
import '../routes/app_routes.dart';
import '../services/festival_calendar_service.dart';
import '../services/festival_repository.dart';
import '../widgets/festival_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

/// Festivals directory screen with search, month & category filters, and empty states.
class FestivalsScreen extends StatefulWidget {
  const FestivalsScreen({super.key, required this.controller});

  final FestivoController controller;

  @override
  State<FestivalsScreen> createState() => _FestivalsScreenState();
}

class _FestivalsScreenState extends State<FestivalsScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.controller.searchQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearAll() {
    _searchController.clear();
    widget.controller.clearFilters();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final s = widget.controller.strings;
    final festivals = widget.controller.filteredFestivals;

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
                        SectionHeader(
                          title: s.tamilFestivals,
                          subtitle: s.tamilFestivalsSub,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (widget.controller.hasActiveFilters)
                                TextButton(
                                  onPressed: _clearAll,
                                  child: Text(s.clearFilters),
                                ),
                              Text(
                                '${festivals.length} shown',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: colors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: _searchController,
                          onChanged: widget.controller.setSearchQuery,
                          decoration: InputDecoration(
                            hintText: s.searchHint,
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: widget.controller.searchQuery.isEmpty
                                ? null
                                : IconButton(
                                    tooltip: 'Clear search',
                                    icon: const Icon(Icons.close),
                                    onPressed: () {
                                      _searchController.clear();
                                      widget.controller.clearSearch();
                                    },
                                  ),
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
                              final selected = widget.controller.selectedCategory == category;
                              return ChoiceChip(
                                label: Text(s.categoryLabel(category)),
                                selected: selected,
                                onSelected: (_) => widget.controller.setCategory(category),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 38,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: FestivalCalendarService.shortMonthNames.length + 1,
                            separatorBuilder: (_, _) => const SizedBox(width: 8),
                            itemBuilder: (context, index) {
                              if (index == 0) {
                                return FilterChip(
                                  label: Text(s.allMonths),
                                  selected: widget.controller.selectedMonth == null,
                                  onSelected: (_) => widget.controller.setMonth(null),
                                );
                              }
                              final month = index;
                              final label = FestivalCalendarService.shortMonthNames[index - 1];
                              return FilterChip(
                                label: Text(label),
                                selected: widget.controller.selectedMonth == month,
                                onSelected: (_) => widget.controller.setMonth(
                                  widget.controller.selectedMonth == month ? null : month,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (festivals.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 48,
                              color: colors.onSurfaceVariant,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              s.noFestivalsFound,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              s.noFestivalsHint,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            if (widget.controller.hasActiveFilters) ...[
                              const SizedBox(height: 14),
                              FilledButton.tonalIcon(
                                onPressed: _clearAll,
                                icon: const Icon(Icons.clear_all),
                                label: Text(
                                  widget.controller.selectedCategory == 'All' &&
                                          widget.controller.selectedMonth == null
                                      ? s.clearSearch
                                      : s.clearAllFilters,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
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
                          completedTasks: widget.controller.completedCountFor(festival),
                          isFavorite: widget.controller.isFavorite(festival.id),
                          onToggleFavorite: () => widget.controller.toggleFavorite(festival.id),
                          onShare: () => widget.controller.shareFestival(festival),
                          onTap: () => AppRoutes.openFestivalDetail(
                            context,
                            festival: festival,
                            controller: widget.controller,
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
                        mainAxisExtent: 340,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final festival = festivals[index];
                          return FestivalCard(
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
