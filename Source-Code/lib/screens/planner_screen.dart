import 'package:material_ui/material_ui.dart';

import '../core/utils/validators.dart';
import '../models/festival.dart';
import '../providers/festivo_controller.dart';
import '../widgets/checklist_progress_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

/// Interactive celebration planner supporting create, edit, complete, and delete of activities.
class PlannerScreen extends StatelessWidget {
  const PlannerScreen({super.key, required this.controller});

  final FestivoController controller;

  Future<void> _showActivityDialog(
    BuildContext context, {
    required Festival festival,
    ChecklistTask? existing,
  }) async {
    final isEditing = existing != null;

    final result = await showDialog<String>(
      context: context,
      builder: (_) => _ActivityDialog(
        title: isEditing ? 'Edit Activity' : 'Add Activity for ${festival.name}',
        initialValue: existing?.title ?? '',
        confirmLabel: isEditing ? 'Save' : 'Add',
      ),
    );

    if (result == null || result.trim().isEmpty) return;
    if (isEditing) {
      await controller.editActivity(festival.id, existing.id, result);
    } else {
      await controller.addActivity(festival.id, result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final s = controller.strings;
    final festivals = controller.allFestivals;

    return SafeArea(
      child: ResponsiveContainer(
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 16),
          itemCount: festivals.length + 1,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            if (index == 0) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(
                    title: s.activityPlanner,
                    subtitle: s.activityPlannerSub,
                  ),
                  const SizedBox(height: 12),
                  ChecklistProgressCard(
                    title: s.overallProgress,
                    completedTasks: controller.totalCompletedCount,
                    totalTasks: controller.totalTaskCount,
                    completedFestivals: controller.completedFestivalsCount,
                    totalFestivals: festivals.length,
                  ),
                ],
              );
            }

            final festival = festivals[index - 1];
            final tasks = controller.tasksFor(festival);
            final completed = controller.completedCountFor(festival);
            final total = tasks.length;

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            festival.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          '$completed/$total done',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (completed > 0)
                          IconButton(
                            tooltip: 'Reset ${festival.name} checklist',
                            icon: const Icon(Icons.refresh, size: 20),
                            onPressed: () => controller.resetChecklistFor(festival),
                          ),
                        IconButton(
                          tooltip: 'Add activity to ${festival.name}',
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: () => _showActivityDialog(context, festival: festival),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: total == 0 ? 0 : completed / total,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 8),
                    for (final task in tasks)
                      Row(
                        children: [
                          Expanded(
                            child: CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                              value: controller.isTaskCompleted(task.id),
                              title: Text(task.title),
                              onChanged: (_) => controller.toggleTask(task.id),
                            ),
                          ),
                          if (task.isCustom) ...[
                            IconButton(
                              tooltip: 'Edit ${task.title}',
                              icon: const Icon(Icons.edit_outlined, size: 18),
                              onPressed: () => _showActivityDialog(
                                context,
                                festival: festival,
                                existing: task,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Delete ${task.title}',
                              icon: const Icon(Icons.delete_outline, size: 18),
                              onPressed: () => controller.deleteActivity(festival.id, task.id),
                            ),
                          ],
                        ],
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ActivityDialog extends StatefulWidget {
  const _ActivityDialog({
    required this.title,
    required this.initialValue,
    required this.confirmLabel,
  });

  final String title;
  final String initialValue;
  final String confirmLabel;

  @override
  State<_ActivityDialog> createState() => _ActivityDialogState();
}

class _ActivityDialogState extends State<_ActivityDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pop(_controller.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          autofocus: true,
          maxLength: FestivoValidators.maxActivityLength,
          validator: FestivoValidators.validateActivityTitle,
          decoration: const InputDecoration(
            labelText: 'Preparation activity',
            hintText: 'e.g., Buy mango leaf garlands',
          ),
          onFieldSubmitted: (_) => _submit(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}
