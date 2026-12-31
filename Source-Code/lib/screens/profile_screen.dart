import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../providers/festivo_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

/// User profile and celebration planning summary screen.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.controller});

  final FestivoController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;

    final totalTasks = controller.allFestivals.fold<int>(
      0,
      (sum, festival) => sum + festival.checklist.length,
    );
    final completedTasks = controller.allFestivals.fold<int>(
      0,
      (sum, festival) => sum + controller.completedCountFor(festival),
    );

    return SafeArea(
      child: ResponsiveContainer(
        maxWidth: 720,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            const SectionHeader(
              title: 'Cultural Profile',
              subtitle: 'Your Tamil festival planning progress and app preferences',
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: festivo.sandalwood,
                      foregroundColor: festivo.kungumam,
                      child: const Icon(Icons.person_outline, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Festivo Explorer', style: theme.textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text(
                            'Celebrating Tamil traditions & seasonal heritage',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: Icon(Icons.checklist_rounded, color: festivo.manjalGold),
                title: const Text('Checklist Progress'),
                subtitle: Text('$completedTasks of $totalTasks preparation tasks completed'),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: Icon(Icons.auto_stories_outlined, color: festivo.peacockTeal),
                title: const Text(AppConstants.appName),
                subtitle: const Text('Version 1.0.0 • com.bathri.festivo'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
