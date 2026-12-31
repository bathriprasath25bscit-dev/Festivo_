import 'package:material_ui/material_ui.dart';

import '../core/constants/app_spacing.dart';
import '../models/festival.dart';
import '../providers/festivo_controller.dart';
import '../routes/app_routes.dart';
import '../services/festival_calendar_service.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import '../widgets/state_feedback_view.dart';

enum CalendarViewMode { monthly, yearly }

/// Monthly and yearly calendar showing Tamil festivals with month navigation and year selection.
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key, required this.controller});

  final FestivoController controller;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  CalendarViewMode _viewMode = CalendarViewMode.monthly;
  late int _selectedYear;
  late int _selectedMonth;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedYear = FestivalCalendarService.availableYears.contains(now.year)
        ? now.year
        : FestivalCalendarService.availableYears.first;
    _selectedMonth = now.month;
  }

  void _stepMonth(int delta) {
    final target = delta < 0
        ? FestivalCalendarService.previousMonth(_selectedYear, _selectedMonth)
        : FestivalCalendarService.nextMonth(_selectedYear, _selectedMonth);
    setState(() {
      _selectedYear = target.year;
      _selectedMonth = target.month;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;
    final s = widget.controller.strings;
    final yearOptions = List<int>.from(FestivalCalendarService.availableYears);
    if (!yearOptions.contains(_selectedYear)) {
      yearOptions.add(_selectedYear);
      yearOptions.sort();
    }

    return SafeArea(
      child: ResponsiveContainer(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            SectionHeader(
              title: s.celebrationDates,
              subtitle: s.celebrationDatesSub,
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SegmentedButton<CalendarViewMode>(
                  segments: [
                    ButtonSegment(
                      value: CalendarViewMode.monthly,
                      icon: const Icon(Icons.calendar_view_month, size: 18),
                      label: Text(s.monthly),
                    ),
                    ButtonSegment(
                      value: CalendarViewMode.yearly,
                      icon: const Icon(Icons.grid_view, size: 18),
                      label: Text(s.yearly),
                    ),
                  ],
                  selected: {_viewMode},
                  onSelectionChanged: (selection) {
                    setState(() => _viewMode = selection.first);
                  },
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: festivo.cardBorder),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      value: _selectedYear,
                      isDense: true,
                      items: [
                        for (final y in yearOptions)
                          DropdownMenuItem(value: y, child: Text('$y')),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedYear = value);
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            AnimatedSwitcher(
              duration: AppSpacing.fastAnimation,
              child: _viewMode == CalendarViewMode.monthly
                  ? _MonthlyCalendarView(
                      key: ValueKey('monthly-$_selectedYear-$_selectedMonth'),
                      year: _selectedYear,
                      month: _selectedMonth,
                      onPreviousMonth: () => _stepMonth(-1),
                      onNextMonth: () => _stepMonth(1),
                      onOpenFestival: (festival) => AppRoutes.openFestivalDetail(
                        context,
                        festival: festival,
                        controller: widget.controller,
                      ),
                    )
                  : _YearlyCalendarView(
                      key: ValueKey('yearly-$_selectedYear'),
                      year: _selectedYear,
                      onSelectMonth: (month) {
                        setState(() {
                          _selectedMonth = month;
                          _viewMode = CalendarViewMode.monthly;
                        });
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthlyCalendarView extends StatelessWidget {
  const _MonthlyCalendarView({
    super.key,
    required this.year,
    required this.month,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onOpenFestival,
  });

  final int year;
  final int month;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final ValueChanged<Festival> onOpenFestival;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;

    final monthName = FestivalCalendarService.monthNames[month - 1];
    final daysCount = FestivalCalendarService.daysInMonth(year, month);
    final leadingOffset = FestivalCalendarService.firstWeekdayOffset(year, month);
    final byDay = FestivalCalendarService.festivalsByDayInMonth(year, month);
    final monthFestivals = FestivalCalendarService.festivalsInMonth(year, month);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      tooltip: 'Previous month',
                      icon: const Icon(Icons.chevron_left),
                      onPressed: onPreviousMonth,
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          '$monthName $year',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Next month',
                      icon: const Icon(Icons.chevron_right),
                      onPressed: onNextMonth,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    for (final label in FestivalCalendarService.weekdayLabels)
                      Expanded(
                        child: Center(
                          child: Text(
                            label,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colors.onSurfaceVariant,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: leadingOffset + daysCount,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    mainAxisSpacing: 6,
                    crossAxisSpacing: 6,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    if (index < leadingOffset) {
                      return const SizedBox.shrink();
                    }
                    final day = index - leadingOffset + 1;
                    final dayFestivals = byDay[day] ?? const [];
                    final hasFestival = dayFestivals.isNotEmpty;

                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: hasFestival ? () => onOpenFestival(dayFestivals.first) : null,
                      child: Container(
                        decoration: BoxDecoration(
                          color: hasFestival ? festivo.sandalwood : null,
                          borderRadius: BorderRadius.circular(12),
                          border: hasFestival
                              ? Border.all(color: festivo.kungumam, width: 1.5)
                              : null,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '$day',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: hasFestival ? FontWeight.w800 : FontWeight.w500,
                                color: hasFestival ? festivo.kungumam : colors.onSurface,
                              ),
                            ),
                            if (hasFestival)
                              Container(
                                margin: const EdgeInsets.only(top: 2),
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: festivo.kungumam,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Festivals in $monthName',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        if (monthFestivals.isEmpty)
          Card(
            child: EmptyStateView(
              icon: Icons.event_busy_outlined,
              title: 'No festivals in $monthName',
              message: 'Select another month or switch to Yearly view to explore all celebrations.',
            ),
          )
        else
          for (final festival in monthFestivals) ...[
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                leading: CircleAvatar(
                  backgroundColor: festivo.sandalwood,
                  foregroundColor: festivo.kungumam,
                  child: Text(
                    '${festival.day}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                title: Text(
                  festival.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  '${festival.tamilName} • ${FestivalCalendarService.formatShortDate(festival.occurrenceForYear(year))}',
                ),
                trailing: Text(
                  switch (festival.statusOn(DateTime.now())) {
                    FestivalStatus.ongoing => 'Ongoing',
                    FestivalStatus.upcoming => 'Upcoming',
                    FestivalStatus.completed => 'Completed',
                  },
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: festival.isCompletedInYear(DateTime.now())
                        ? colors.onSurfaceVariant
                        : festivo.kungumam,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                onTap: () => onOpenFestival(festival),
              ),
            ),
            const SizedBox(height: 10),
          ],
      ],
    );
  }
}

class _YearlyCalendarView extends StatelessWidget {
  const _YearlyCalendarView({
    super.key,
    required this.year,
    required this.onSelectMonth,
  });

  final int year;
  final ValueChanged<int> onSelectMonth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;
    final byMonth = FestivalCalendarService.festivalsByMonthInYear(year);

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900
            ? 4
            : constraints.maxWidth >= 600
                ? 3
                : 2;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 12,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 126,
          ),
          itemBuilder: (context, index) {
            final month = index + 1;
            final monthName = FestivalCalendarService.monthNames[index];
            final festivals = byMonth[month] ?? const [];

            return Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => onSelectMonth(month),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              monthName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          if (festivals.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                              decoration: BoxDecoration(
                                color: festivo.sandalwood,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '${festivals.length}',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: festivo.kungumam,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      if (festivals.isEmpty)
                        Text(
                          'No listed festivals',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        )
                      else
                        for (final f in festivals.take(2))
                          Padding(
                            padding: const EdgeInsets.only(bottom: 3),
                            child: Text(
                              '• ${f.name}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: festivo.kungumam,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
