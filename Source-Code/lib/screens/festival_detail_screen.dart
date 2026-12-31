import 'package:material_ui/material_ui.dart';

import '../core/utils/validators.dart';
import '../models/festival.dart';
import '../providers/festivo_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/festival_image.dart';
import '../widgets/responsive_layout.dart';

/// Detailed view of a festival's banner image, metadata, significance, traditions, guide, and checklist.
class FestivalDetailScreen extends StatelessWidget {
  const FestivalDetailScreen({
    super.key,
    required this.festival,
    required this.controller,
  });

  final Festival festival;
  final FestivoController controller;

  Future<void> _showChecklistDialog(
    BuildContext context, {
    ChecklistTask? existing,
  }) async {
    final isEditing = existing != null;
    final result = await showDialog<String>(
      context: context,
      builder: (_) => _ChecklistItemDialog(
        title: isEditing ? 'Edit Checklist Item' : 'Add Checklist Item',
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
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final tasks = controller.tasksFor(festival);
        final completed = controller.completedCountFor(festival);
        final total = tasks.length;

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                foregroundColor: Colors.white,
                backgroundColor: festivo.kungumam,
                actions: [
                  IconButton(
                    tooltip: controller.strings.shareFestival,
                    icon: const Icon(Icons.share_outlined),
                    onPressed: () => controller.shareFestival(festival),
                  ),
                  IconButton(
                    tooltip: controller.isFavorite(festival.id)
                        ? 'Remove favorite'
                        : 'Bookmark festival',
                    icon: Icon(
                      controller.isFavorite(festival.id)
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                    ),
                    onPressed: () => controller.toggleFavorite(festival.id),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    festival.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      FestivalImage(
                        festival: festival,
                        cacheWidth: 1200,
                        cacheHeight: 540,
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.25),
                              Colors.black.withValues(alpha: 0.65),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: ResponsiveContainer(
                  maxWidth: 840,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${festival.tamilName} • ${festival.tamilMonth}',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: festivo.kungumam,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _MetaPill(
                              icon: Icons.category_outlined,
                              label: festival.category,
                            ),
                            _MetaPill(
                              icon: Icons.calendar_today_outlined,
                              label: festival.dateLabel,
                            ),
                            _MetaPill(
                              icon: Icons.schedule_outlined,
                              label: festival.durationDays == 1
                                  ? '1 day'
                                  : '${festival.durationDays} days',
                            ),
                            _MetaPill(
                              icon: Icons.place_outlined,
                              label: festival.region,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        if (festival.history.isNotEmpty) ...[
                          _SectionCard(
                            title: 'History & Origins',
                            child: Text(festival.history, style: theme.textTheme.bodyMedium),
                          ),
                          const SizedBox(height: 12),
                        ],
                        _SectionCard(
                          title: 'Cultural Significance',
                          child: Text(festival.significance, style: theme.textTheme.bodyMedium),
                        ),
                        if (festival.traditionalFoods.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          _SectionCard(
                            title: 'Traditional Food',
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (final food in festival.traditionalFoods)
                                  Chip(
                                    avatar: Icon(
                                      Icons.restaurant_outlined,
                                      size: 16,
                                      color: festivo.kungumam,
                                    ),
                                    label: Text(food),
                                  ),
                              ],
                            ),
                          ),
                        ],
                        if (festival.rituals.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          _SectionCard(
                            title: 'Rituals',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final ritual in festival.rituals)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 6),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Icon(
                                          Icons.auto_awesome_outlined,
                                          size: 16,
                                          color: festivo.manjalGold,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(child: Text(ritual)),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        _SectionCard(
                          title: 'Traditions',
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              for (final item in festival.traditions)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text('• '),
                                      Expanded(child: Text(item)),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        _SectionCard(
                          title: 'Simple Celebration Guide',
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              for (var i = 0; i < festival.guideSteps.length; i++)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Text('${i + 1}. ${festival.guideSteps[i]}'),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        _SectionCard(
                          title: 'Planning Checklist ($completed/$total completed)',
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (completed > 0)
                                TextButton(
                                  onPressed: () => controller.resetChecklistFor(festival),
                                  child: const Text('Reset'),
                                ),
                              IconButton(
                                tooltip: 'Add checklist item',
                                icon: const Icon(Icons.add_circle_outline),
                                onPressed: () => _showChecklistDialog(context),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              LinearProgressIndicator(
                                value: controller.completionProgressFor(festival),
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
                                        title: Text(
                                          task.title,
                                          style: TextStyle(
                                            color: colors.onSurface,
                                          ),
                                        ),
                                        onChanged: (_) => controller.toggleTask(task.id),
                                      ),
                                    ),
                                    if (task.isCustom) ...[
                                      IconButton(
                                        tooltip: 'Edit ${task.title}',
                                        icon: const Icon(Icons.edit_outlined, size: 18),
                                        onPressed: () => _showChecklistDialog(
                                          context,
                                          existing: task,
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Delete ${task.title}',
                                        icon: const Icon(Icons.delete_outline, size: 18),
                                        onPressed: () => controller.deleteActivity(
                                          festival.id,
                                          task.id,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colors.primary),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.child,
    this.trailing,
  });

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

class _ChecklistItemDialog extends StatefulWidget {
  const _ChecklistItemDialog({
    required this.title,
    required this.initialValue,
    required this.confirmLabel,
  });

  final String title;
  final String initialValue;
  final String confirmLabel;

  @override
  State<_ChecklistItemDialog> createState() => _ChecklistItemDialogState();
}

class _ChecklistItemDialogState extends State<_ChecklistItemDialog> {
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
            labelText: 'Checklist item',
            hintText: 'e.g., Arrange brass kuthuvilakku',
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
