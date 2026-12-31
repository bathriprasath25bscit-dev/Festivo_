import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/l10n/app_strings.dart';
import '../core/utils/validators.dart';
import '../models/reminder_settings.dart';
import '../models/user_profile.dart';
import '../providers/festivo_controller.dart';
import '../services/festival_calendar_service.dart';
import '../services/festival_repository.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';
import '../widgets/checklist_progress_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

/// User profile, preparation progress, and configurable festival notification reminders.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.controller});

  final FestivoController controller;

  Future<void> _showEditProfileDialog(BuildContext context) async {
    final result = await showDialog<UserProfile>(
      context: context,
      builder: (_) => _EditProfileDialog(initial: controller.userProfile),
    );
    if (result == null) return;
    await controller.updateProfile(
      displayName: result.displayName,
      region: result.region,
      preferredCategory: result.preferredCategory,
    );
  }

  Future<void> _showAddReminderDialog(BuildContext context) async {
    final result = await showDialog<({String festivalId, String title, int daysFromNow})>(
      context: context,
      builder: (_) => const _AddReminderDialog(),
    );
    if (result == null || result.title.trim().isEmpty) return;

    final now = DateTime.now();
    final target = now.add(Duration(days: result.daysFromNow));
    final scheduledAt = DateTime(
      target.year,
      target.month,
      target.day,
      controller.reminderSettings.hour,
      controller.reminderSettings.minute,
    );
    await controller.addUserReminder(
      festivalId: result.festivalId,
      title: result.title,
      scheduledAt: scheduledAt,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final festivo = theme.extension<FestivoColors>() ?? FestivoColors.light;
    final s = controller.strings;

    final totalTasks = controller.totalTaskCount;
    final completedTasks = controller.totalCompletedCount;
    final settings = controller.reminderSettings;
    final permissionLabel = switch (controller.notificationPermission) {
      NotificationPermissionStatus.granted => 'Allowed',
      NotificationPermissionStatus.denied => 'Blocked',
      NotificationPermissionStatus.unknown => 'Not requested',
    };

    return SafeArea(
      child: ResponsiveContainer(
        maxWidth: 720,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            SectionHeader(
              title: s.culturalProfile,
              subtitle: s.culturalProfileSub,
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
                          Text(
                            controller.userProfile.displayName,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${controller.userProfile.region} • Focus: ${controller.userProfile.preferredCategory}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Edit profile',
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => _showEditProfileDialog(context),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            ChecklistProgressCard(
              title: s.overallProgress,
              completedTasks: completedTasks,
              totalTasks: totalTasks,
              completedFestivals: controller.completedFestivalsCount,
              totalFestivals: controller.allFestivals.length,
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.notifications_active_outlined, color: festivo.kungumam),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            s.notificationsAndReminders,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: controller.requestNotificationPermission,
                          child: Text(
                            controller.notificationPermission ==
                                    NotificationPermissionStatus.granted
                                ? 'Allowed'
                                : 'Allow',
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Permission: $permissionLabel • Time: ${settings.formattedTime}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Upcoming festival reminders'),
                      subtitle: const Text('Schedule alerts for upcoming Tamil festivals'),
                      value: settings.enabled,
                      onChanged: (value) => controller.updateReminderSettings(enabled: value),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Notify me before festival',
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final days in ReminderSettings.leadDayOptions)
                          ChoiceChip(
                            label: Text(
                              days == 0
                                  ? 'On day'
                                  : days == 1
                                      ? '1 day before'
                                      : '$days days before',
                            ),
                            selected: settings.daysBefore == days,
                            onSelected: (_) =>
                                controller.updateReminderSettings(daysBefore: days),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Reminder time',
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final hour in [8, 12, 18])
                          ChoiceChip(
                            label: Text(
                              ReminderSettings(hour: hour).formattedTime,
                            ),
                            selected: settings.hour == hour,
                            onSelected: (_) =>
                                controller.updateReminderSettings(hour: hour, minute: 0),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            s.customReminders,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        FilledButton.tonalIcon(
                          onPressed: () => _showAddReminderDialog(context),
                          icon: const Icon(Icons.add_alarm, size: 18),
                          label: Text(s.addReminder),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (controller.userReminders.isEmpty)
                      Text(
                        'No custom reminders yet. Add one for shopping, kolam, or temple visits.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      )
                    else
                      for (final reminder in controller.userReminders)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(Icons.alarm_outlined, color: festivo.peacockTeal),
                          title: Text(reminder.title),
                          subtitle: Text(
                            '${FestivalRepository.byId(reminder.festivalId)?.name ?? 'Festival'} • ${FestivalCalendarService.formatShortDate(reminder.scheduledAt)}',
                          ),
                          trailing: IconButton(
                            tooltip: 'Delete ${reminder.title}',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => controller.deleteUserReminder(reminder.id),
                          ),
                        ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.tune_outlined, color: festivo.peacockTeal),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            s.appSettings,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      s.languageLabel,
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<AppLanguage>(
                        segments: const [
                          ButtonSegment(
                            value: AppLanguage.english,
                            label: Text('English'),
                          ),
                          ButtonSegment(
                            value: AppLanguage.tamil,
                            label: Text('தமிழ்'),
                          ),
                        ],
                        selected: {controller.appSettings.language},
                        onSelectionChanged: (selection) => controller.updateAppSettings(
                          language: selection.first,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      s.appearance,
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.system,
                            label: Text('System'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.light,
                            label: Text('Light'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            label: Text('Dark'),
                          ),
                        ],
                        selected: {controller.appSettings.themeMode},
                        onSelectionChanged: (selection) => controller.updateAppSettings(
                          themeMode: selection.first,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Show completed festivals'),
                      subtitle: const Text('Display observed festivals on the Home dashboard'),
                      value: controller.appSettings.showCompletedFestivals,
                      onChanged: (value) => controller.updateAppSettings(
                        showCompletedFestivals: value,
                      ),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Show Tamil script labels'),
                      subtitle: const Text('Include Tamil festival names and month titles'),
                      value: controller.appSettings.showTamilScript,
                      onChanged: (value) => controller.updateAppSettings(
                        showTamilScript: value,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: Icon(Icons.offline_pin_outlined, color: festivo.peacockTeal),
                title: Text(s.offlineReadyTitle),
                subtitle: Text(s.offlineReadySub),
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

class _AddReminderDialog extends StatefulWidget {
  const _AddReminderDialog();

  @override
  State<_AddReminderDialog> createState() => _AddReminderDialogState();
}

class _AddReminderDialogState extends State<_AddReminderDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  String _festivalId = FestivalRepository.festivals.first.id;
  int _daysFromNow = 1;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pop((
        festivalId: _festivalId,
        title: _titleController.text.trim(),
        daysFromNow: _daysFromNow,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Festival Reminder'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _festivalId,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Festival'),
              items: [
                for (final festival in FestivalRepository.festivals)
                  DropdownMenuItem(value: festival.id, child: Text(festival.name)),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _festivalId = value);
              },
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _titleController,
              autofocus: true,
              maxLength: FestivoValidators.maxReminderLength,
              validator: FestivoValidators.validateReminderNote,
              decoration: const InputDecoration(
                labelText: 'Reminder note',
                hintText: 'e.g., Buy fresh flowers & sugarcane',
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<int>(
              initialValue: _daysFromNow,
              decoration: const InputDecoration(labelText: 'When'),
              items: const [
                DropdownMenuItem(value: 1, child: Text('Tomorrow')),
                DropdownMenuItem(value: 3, child: Text('In 3 days')),
                DropdownMenuItem(value: 7, child: Text('In 7 days')),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _daysFromNow = value);
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('Schedule'),
        ),
      ],
    );
  }
}

class _EditProfileDialog extends StatefulWidget {
  const _EditProfileDialog({required this.initial});

  final UserProfile initial;

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late String _region;
  late String _preferredCategory;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initial.displayName);
    _region = widget.initial.region;
    _preferredCategory = widget.initial.preferredCategory;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pop(
        UserProfile(
          displayName: _nameController.text.trim(),
          region: _region,
          preferredCategory: _preferredCategory,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Profile'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              autofocus: true,
              maxLength: FestivoValidators.maxDisplayNameLength,
              validator: FestivoValidators.validateDisplayName,
              decoration: const InputDecoration(
                labelText: 'Display name',
                hintText: 'Your name',
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: _region,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Region'),
              items: [
                for (final region in UserProfile.regionOptions)
                  DropdownMenuItem(value: region, child: Text(region)),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _region = value);
              },
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: _preferredCategory,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Preferred category'),
              items: [
                for (final category in FestivalRepository.categories)
                  DropdownMenuItem(value: category, child: Text(category)),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _preferredCategory = value);
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
