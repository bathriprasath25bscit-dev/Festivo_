import 'package:material_ui/material_ui.dart';

import '../providers/festivo_controller.dart';
import '../routes/app_routes.dart';

/// Displays celebration dates and Tamil calendar months for each festival.
class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key, required this.controller});

  final FestivoController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivals = controller.allFestivals;

    return SafeArea(
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: festivals.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Celebration Dates',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tamil calendar months and seasonal observance windows.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            );
          }

          final festival = festivals[index - 1];
          return Card(
            color: colors.surfaceContainerLow,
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
    );
  }
}
