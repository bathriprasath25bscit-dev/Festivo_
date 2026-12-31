import 'package:material_ui/material_ui.dart';

import '../core/l10n/app_strings.dart';
import '../core/utils/validators.dart';
import '../models/app_settings.dart';
import '../models/festival.dart';
import '../models/reminder_settings.dart';
import '../models/user_profile.dart';
import '../services/checklist_storage_service.dart';
import '../services/favorites_storage_service.dart';
import '../services/festival_calendar_service.dart';
import '../services/festival_repository.dart';
import '../services/festival_share_service.dart';
import '../services/notification_service.dart';
import '../services/profile_storage_service.dart';
import '../services/reminder_storage_service.dart';

/// Manages festival search, filtering, favorites, checklists, and notification reminders.
class FestivoController extends ChangeNotifier {
  FestivoController({
    ChecklistStorageService? storage,
    FavoritesStorageService? favoritesStorage,
    ReminderStorageService? reminderStorage,
    ProfileStorageService? profileStorage,
    NotificationService? notificationService,
    FestivalShareService? shareService,
  })  : _storage = storage ?? ChecklistStorageService(),
        _favoritesStorage = favoritesStorage ?? FavoritesStorageService(),
        _reminderStorage = reminderStorage ?? ReminderStorageService(),
        _profileStorage = profileStorage ?? ProfileStorageService(),
        _notifications = notificationService ?? NotificationService(),
        _shareService = shareService ?? FestivalShareService();

  final ChecklistStorageService _storage;
  final FavoritesStorageService _favoritesStorage;
  final ReminderStorageService _reminderStorage;
  final ProfileStorageService _profileStorage;
  final NotificationService _notifications;
  final FestivalShareService _shareService;

  String _selectedCategory = 'All';
  int? _selectedMonth;
  String _searchQuery = '';
  Set<String> _completedTaskIds = <String>{};
  Map<String, List<ChecklistTask>> _customTasksByFestival = {};
  Set<String> _favoriteIds = <String>{};
  ReminderSettings _reminderSettings = const ReminderSettings();
  List<UserReminder> _userReminders = const [];
  UserProfile _userProfile = const UserProfile();
  AppSettings _appSettings = const AppSettings();
  final ValueNotifier<({ThemeMode themeMode, AppLanguage language})>
      appShellNotifier = ValueNotifier((
    themeMode: ThemeMode.system,
    language: AppLanguage.english,
  ));
  List<Festival>? _cachedFilteredFestivals;
  bool _initialized = false;
  String? _errorMessage;
  int _nextTaskSeq = 1;
  int _nextReminderSeq = 1;

  String get selectedCategory => _selectedCategory;
  int? get selectedMonth => _selectedMonth;
  String get searchQuery => _searchQuery;
  bool get hasActiveSearch => _searchQuery.trim().isNotEmpty;
  bool get hasActiveFilters =>
      _selectedCategory != 'All' || _selectedMonth != null || hasActiveSearch;
  bool get isInitialized => _initialized;
  String? get errorMessage => _errorMessage;

  List<Festival> get allFestivals => FestivalRepository.festivals;

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  List<Festival> get favoriteFestivals =>
      allFestivals.where((festival) => _favoriteIds.contains(festival.id)).toList();

  ReminderSettings get reminderSettings => _reminderSettings;
  List<UserReminder> get userReminders => List.unmodifiable(_userReminders);
  UserProfile get userProfile => _userProfile;
  AppSettings get appSettings => _appSettings;
  AppStrings get strings => AppStrings.of(_appSettings.language);
  NotificationPermissionStatus get notificationPermission =>
      _notifications.permissionStatus;

  List<Festival> get filteredFestivals {
    return _cachedFilteredFestivals ??= _computeFilteredFestivals();
  }

  List<Festival> _computeFilteredFestivals() {
    final query = _searchQuery.trim().toLowerCase();
    return List.unmodifiable(allFestivals.where((festival) {
      final matchesCategory =
          _selectedCategory == 'All' || festival.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (_selectedMonth != null && festival.month != _selectedMonth) {
        return false;
      }
      if (query.isEmpty) return true;
      final englishMonth =
          FestivalCalendarService.monthNames[festival.month - 1].toLowerCase();
      return festival.name.toLowerCase().contains(query) ||
          festival.tamilName.toLowerCase().contains(query) ||
          festival.tamilMonth.toLowerCase().contains(query) ||
          englishMonth.contains(query) ||
          festival.shortDescription.toLowerCase().contains(query);
    }));
  }

  Future<void> init() async {
    if (_initialized) return;
    _errorMessage = null;
    try {
      await Future.wait([
        _storage.loadCompletedTaskIds().then((v) => _completedTaskIds = v),
        _storage.loadCustomTasksByFestival().then((v) => _customTasksByFestival = v),
        _favoritesStorage.loadFavoriteIds().then((v) => _favoriteIds = v),
        _reminderStorage.loadSettings().then((v) => _reminderSettings = v),
        _reminderStorage.loadUserReminders().then((v) => _userReminders = v),
        _profileStorage.loadProfile().then((v) => _userProfile = v),
        _profileStorage.loadAppSettings().then((v) {
          _appSettings = v;
          appShellNotifier.value = (
            themeMode: v.themeMode,
            language: v.language,
          );
        }),
        _notifications.initialize(),
      ]);
    } catch (_) {
      // Keep bundled festival data and in-memory defaults accessible offline even if storage fails.
      _errorMessage = 'Some saved preferences could not be loaded. Using offline defaults.';
      await _notifications.initialize();
    }
    _initialized = true;
    notifyListeners();
  }

  @override
  void dispose() {
    appShellNotifier.dispose();
    super.dispose();
  }

  Future<void> retryInit() async {
    _initialized = false;
    await init();
  }

  Future<void> updateProfile({
    String? displayName,
    String? region,
    String? preferredCategory,
  }) async {
    final trimmedName = displayName?.trim();
    final validName = (trimmedName != null &&
            FestivoValidators.validateDisplayName(trimmedName) == null)
        ? trimmedName
        : null;
    _userProfile = _userProfile.copyWith(
      displayName: validName,
      region: region,
      preferredCategory: preferredCategory,
    );
    notifyListeners();
    await _profileStorage.saveProfile(_userProfile);
  }

  Future<void> updateAppSettings({
    ThemeMode? themeMode,
    bool? showCompletedFestivals,
    bool? showTamilScript,
    AppLanguage? language,
  }) async {
    _appSettings = _appSettings.copyWith(
      themeMode: themeMode,
      showCompletedFestivals: showCompletedFestivals,
      showTamilScript: showTamilScript,
      language: language,
    );
    appShellNotifier.value = (
      themeMode: _appSettings.themeMode,
      language: _appSettings.language,
    );
    notifyListeners();
    await _profileStorage.saveAppSettings(_appSettings);
  }

  Future<NotificationPermissionStatus> requestNotificationPermission() async {
    final status = await _notifications.requestPermission();
    notifyListeners();
    if (status == NotificationPermissionStatus.granted && _reminderSettings.enabled) {
      await rescheduleReminders();
    }
    return status;
  }

  Future<void> updateReminderSettings({
    bool? enabled,
    int? daysBefore,
    int? hour,
    int? minute,
  }) async {
    _reminderSettings = _reminderSettings.copyWith(
      enabled: enabled,
      daysBefore: daysBefore,
      hour: hour,
      minute: minute,
    );
    notifyListeners();
    await _reminderStorage.saveSettings(_reminderSettings);
    await rescheduleReminders();
  }

  Future<void> addUserReminder({
    required String festivalId,
    required String title,
    required DateTime scheduledAt,
  }) async {
    final trimmed = title.trim();
    if (FestivoValidators.validateReminderNote(trimmed) != null) return;
    final reminder = UserReminder(
      id: 'rem_${festivalId}_${DateTime.now().microsecondsSinceEpoch}_${_nextReminderSeq++}',
      festivalId: festivalId,
      title: trimmed,
      scheduledAt: scheduledAt,
    );
    _userReminders = [..._userReminders, reminder];
    notifyListeners();
    await _reminderStorage.saveUserReminders(_userReminders);
    if (_reminderSettings.enabled) {
      final festival = FestivalRepository.byId(festivalId);
      await _notifications.scheduleReminder(
        id: reminder.notificationId,
        title: festival != null ? '${festival.name} Reminder' : 'Festivo Reminder',
        body: reminder.title,
        scheduledAt: reminder.scheduledAt,
      );
    }
  }

  Future<void> deleteUserReminder(String reminderId) async {
    final target = _userReminders.where((r) => r.id == reminderId).firstOrNull;
    _userReminders = _userReminders.where((r) => r.id != reminderId).toList();
    notifyListeners();
    await _reminderStorage.saveUserReminders(_userReminders);
    if (target != null) {
      await _notifications.cancelReminder(target.notificationId);
    }
  }

  Future<void> rescheduleReminders({DateTime? reference}) async {
    await _notifications.cancelAllReminders();
    if (!_reminderSettings.enabled) return;

    final now = reference ?? DateTime.now();
    for (var i = 0; i < allFestivals.length; i++) {
      final festival = allFestivals[i];
      final occurrence = festival.nextOccurrence(now);
      final targetDay = occurrence.subtract(Duration(days: _reminderSettings.daysBefore));
      final scheduledAt = DateTime(
        targetDay.year,
        targetDay.month,
        targetDay.day,
        _reminderSettings.hour,
        _reminderSettings.minute,
      );
      if (scheduledAt.isAfter(now)) {
        final leadText = _reminderSettings.daysBefore == 0
            ? 'is today'
            : _reminderSettings.daysBefore == 1
                ? 'is tomorrow'
                : 'is in ${_reminderSettings.daysBefore} days';
        await _notifications.scheduleReminder(
          id: 1000 + i,
          title: '${festival.name} $leadText',
          body: '${festival.tamilName} • ${festival.shortDescription}',
          scheduledAt: scheduledAt,
        );
      }
    }

    for (final reminder in _userReminders) {
      if (reminder.scheduledAt.isAfter(now)) {
        final festival = FestivalRepository.byId(reminder.festivalId);
        await _notifications.scheduleReminder(
          id: reminder.notificationId,
          title: festival != null ? '${festival.name} Reminder' : 'Festivo Reminder',
          body: reminder.title,
          scheduledAt: reminder.scheduledAt,
        );
      }
    }
  }

  void setCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    _cachedFilteredFestivals = null;
    notifyListeners();
  }

  void setMonth(int? month) {
    if (_selectedMonth == month) return;
    _selectedMonth = month;
    _cachedFilteredFestivals = null;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    _cachedFilteredFestivals = null;
    notifyListeners();
  }

  void clearSearch() {
    setSearchQuery('');
  }

  void clearFilters() {
    if (!hasActiveFilters) return;
    _selectedCategory = 'All';
    _selectedMonth = null;
    _searchQuery = '';
    _cachedFilteredFestivals = null;
    notifyListeners();
  }

  bool isFavorite(String festivalId) => _favoriteIds.contains(festivalId);

  Future<void> toggleFavorite(String festivalId) async {
    final updated = Set<String>.from(_favoriteIds);
    if (updated.contains(festivalId)) {
      updated.remove(festivalId);
    } else {
      updated.add(festivalId);
    }
    _favoriteIds = updated;
    notifyListeners();
    await _favoritesStorage.saveFavoriteIds(updated);
  }

  Future<void> shareFestival(Festival festival) {
    return _shareService.shareFestival(
      festival,
      language: _appSettings.language,
    );
  }

  /// Returns built-in and user-created preparation tasks for [festival].
  List<ChecklistTask> tasksFor(Festival festival) {
    final custom = _customTasksByFestival[festival.id] ?? const <ChecklistTask>[];
    return [...festival.checklist, ...custom];
  }

  bool isTaskCompleted(String taskId) => _completedTaskIds.contains(taskId);

  int completedCountFor(Festival festival) =>
      tasksFor(festival).where((task) => _completedTaskIds.contains(task.id)).length;

  double completionProgressFor(Festival festival) {
    final tasks = tasksFor(festival);
    if (tasks.isEmpty) return 0;
    return completedCountFor(festival) / tasks.length;
  }

  int get totalTaskCount =>
      allFestivals.fold<int>(0, (sum, f) => sum + tasksFor(f).length);

  int get totalCompletedCount =>
      allFestivals.fold<int>(0, (sum, f) => sum + completedCountFor(f));

  double get overallProgress =>
      totalTaskCount == 0 ? 0 : totalCompletedCount / totalTaskCount;

  int get completedFestivalsCount => allFestivals.where((f) {
        final tasks = tasksFor(f);
        return tasks.isNotEmpty && completedCountFor(f) == tasks.length;
      }).length;

  Future<void> resetChecklistFor(Festival festival) async {
    final taskIds = tasksFor(festival).map((t) => t.id).toSet();
    final updated = Set<String>.from(_completedTaskIds)..removeAll(taskIds);
    if (updated.length == _completedTaskIds.length) return;
    _completedTaskIds = updated;
    notifyListeners();
    await _storage.saveCompletedTaskIds(updated);
  }

  Future<void> toggleTask(String taskId) async {
    final updated = Set<String>.from(_completedTaskIds);
    if (updated.contains(taskId)) {
      updated.remove(taskId);
    } else {
      updated.add(taskId);
    }
    _completedTaskIds = updated;
    notifyListeners();
    await _storage.saveCompletedTaskIds(updated);
  }

  Future<void> addActivity(String festivalId, String title) async {
    final trimmed = title.trim();
    if (FestivoValidators.validateActivityTitle(trimmed) != null) return;
    final id = 'custom_${festivalId}_${DateTime.now().microsecondsSinceEpoch}_${_nextTaskSeq++}';
    final task = ChecklistTask(id: id, title: trimmed, isCustom: true);
    final updatedList = List<ChecklistTask>.from(
      _customTasksByFestival[festivalId] ?? const <ChecklistTask>[],
    )..add(task);
    _customTasksByFestival = {
      ..._customTasksByFestival,
      festivalId: updatedList,
    };
    notifyListeners();
    await _storage.saveCustomTasksByFestival(_customTasksByFestival);
  }

  Future<void> editActivity(String festivalId, String taskId, String newTitle) async {
    final trimmed = newTitle.trim();
    if (FestivoValidators.validateActivityTitle(trimmed) != null) return;
    final current = _customTasksByFestival[festivalId];
    if (current == null) return;
    final updatedList = current
        .map((task) => task.id == taskId ? task.copyWith(title: trimmed) : task)
        .toList();
    _customTasksByFestival = {
      ..._customTasksByFestival,
      festivalId: updatedList,
    };
    notifyListeners();
    await _storage.saveCustomTasksByFestival(_customTasksByFestival);
  }

  Future<void> deleteActivity(String festivalId, String taskId) async {
    final current = _customTasksByFestival[festivalId];
    if (current == null) return;
    final updatedList = current.where((task) => task.id != taskId).toList();
    final updatedMap = Map<String, List<ChecklistTask>>.from(_customTasksByFestival);
    if (updatedList.isEmpty) {
      updatedMap.remove(festivalId);
    } else {
      updatedMap[festivalId] = updatedList;
    }
    _customTasksByFestival = updatedMap;
    if (_completedTaskIds.contains(taskId)) {
      _completedTaskIds = Set<String>.from(_completedTaskIds)..remove(taskId);
      await _storage.saveCompletedTaskIds(_completedTaskIds);
    }
    notifyListeners();
    await _storage.saveCustomTasksByFestival(_customTasksByFestival);
  }
}
