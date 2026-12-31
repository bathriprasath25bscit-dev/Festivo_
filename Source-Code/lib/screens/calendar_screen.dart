import 'package:material_ui/material_ui.dart';

import '../providers/festivo_controller.dart';
import '../routes/app_routes.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

/// Displays celebration dates and Tamil calendar months for each festival.
class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key, required this.controller});

  final FestivoController controller;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final festivals = controller.allFestivals;

    return SafeArea(
      child: ResponsiveContainer(
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 16),
          itemCount: festivals.length + 1,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            if (index == 0) {
              return const Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: SectionHeader(
                  title: 'Celebration Dates',
                  subtitle: 'Tamil calendar months and seasonal observance windows.',
                ),
              );
            }

            final festival = festivals[index - 1];
            return Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: const Icon(Icons.event_outlined),
                ),
                title: Text(
                  festival.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text('${festival.tamilMonth} • ${festival.dateLabel}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => AppRoutes.openFestivalDetail(
                  context,
                  festival: festival,
                  controller: controller,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
