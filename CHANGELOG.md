# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [c02040d] - 2026-12-31 15:48:00 IST

- **Progression**: `393b161` --> `943f378` --> `c02040d`
- **Old Commit Hash**: `393b161`
- **New Commit Hash**: `c02040d`
- **Timestamp (IST)**: `2026-12-31 15:48:00 IST`
- **Commit Message**: `docs(readme): add complete Festivo documentation, technical flow, setup, and APK guide`

### Progression Summary
Replaced the template root README.md with complete documentation for Festivo (com.bathri.festivo).
Documented end users, all implemented features, startup/state/UI technical flow, verified technologies and packages, project structure, local setup commands, and release APK build & ADB/manual installation instructions.
Committed documentation cleanly to main.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills Prompt 24 by delivering complete project documentation in README.md.

---

## [393b161] - 2026-12-31 15:42:00 IST

- **Progression**: `9737b75` --> `758eb20` --> `393b161`
- **Old Commit Hash**: `9737b75`
- **New Commit Hash**: `393b161`
- **Timestamp (IST)**: `2026-12-31 15:42:00 IST`
- **Commit Message**: `perf(app): optimize startup, local storage, image precaching, scrolling, and rebuilds`

### Progression Summary
Parallelized FestivoController.init() storage/notification initialization via Future.wait() and cached SharedPreferences instances across all four storage services.
Parallelized FestivalImageCache.precacheAll() with matching 800x360 ResizeImage dimensions, memoized filteredFestivals, wrapped FestivalCard in RepaintBoundary, and isolated MaterialApp rebuilds via appShellNotifier.
Added performance_test.dart verifying filter memoization, rebuild isolation, and RepaintBoundary usage (flutter analyze: 0 issues, 57/57 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills Prompt 23 by optimizing startup, scrolling, image loading, local storage, and unnecessary rebuilds.

---

## [9737b75] - 2026-12-31 15:36:00 IST

- **Progression**: `8dce0d7` --> `1d1b5e2` --> `9737b75`
- **Old Commit Hash**: `8dce0d7`
- **New Commit Hash**: `9737b75`
- **Timestamp (IST)**: `2026-12-31 15:36:00 IST`
- **Commit Message**: `test(suite): add unit and widget tests for navigation, calendar, countdown, favorites, and activities`

### Progression Summary
Added feature_suite_test.dart with unit and widget tests covering Navigation (invalid route arguments, 5-tab wide NavigationRail), Calendar (weekday offset, year-boundary stepping, grid tap), Countdown (mid-year partitioning, ongoing/upcoming/completed CountdownCard), Favorites (detail-to-home bookmark sync & removal), and Activities (isolated per-festival checklist reset).
Fixed scroll positioning in the Home Favorites removal widget test so all 54 tests pass cleanly.
Verified with flutter analyze (0 issues) and flutter test (54/54 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills Prompt 22 by adding and passing unit and widget tests for navigation, calendar, countdown, favorites, and activities.

---

## [8dce0d7] - 2026-12-31 15:26:00 IST

- **Progression**: `4657ea6` --> `bff13db` --> `8dce0d7`
- **Old Commit Hash**: `4657ea6`
- **New Commit Hash**: `8dce0d7`
- **Timestamp (IST)**: `2026-12-31 15:26:00 IST`
- **Commit Message**: `feat(validation): validate festival dates, inputs, profile fields, and stored data`

### Progression Summary
Created FestivoValidators in validators.dart for activity titles, display names, reminder notes, calendar date validation/clamping, and safe JSON decoding.
Hardened Festival date helpers and ChecklistStorageService, ReminderStorageService, ProfileStorageService, and FestivoController against malformed or out-of-range stored data, and added Form/TextFormField validation to Planner, Detail, and Profile dialogs.
Added validation_test.dart covering date clamping, corrupted SharedPreferences recovery, and dialog form errors (flutter analyze: 0 issues, 46/46 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills Prompt 21 by validating festival dates, activity inputs, profile fields, and stored data.

---

## [4657ea6] - 2026-12-31 15:20:00 IST

- **Progression**: `3ad46cf` --> `5a9d8bb` --> `4657ea6`
- **Old Commit Hash**: `3ad46cf`
- **New Commit Hash**: `4657ea6`
- **Timestamp (IST)**: `2026-12-31 15:20:00 IST`
- **Commit Message**: `feat(ui): add smooth animations, loading/empty/error states, and consistent spacing`

### Progression Summary
Added AppSpacing tokens (app_spacing.dart) and reusable LoadingStateView, EmptyStateView, and ErrorStateView widgets (state_feedback_view.dart).
Added smooth AnimatedSwitcher transitions across navigation tabs, Calendar Monthly/Yearly views, and Home featured filtering, TweenAnimationBuilder progress animation in ChecklistProgressCard, fade/slide route transitions in AppRoutes, and errorMessage/retryInit() in FestivoController.
Added ui_polish_test.dart verifying feedback views, error recovery, animated progress, and empty calendar months (flutter analyze: 0 issues, 42/42 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills Prompt 20 by adding smooth animations, loading/empty/error states, and consistent spacing.

---

## [3ad46cf] - 2026-12-31 15:15:00 IST

- **Progression**: `0954c8d` --> `47a7849` --> `3ad46cf`
- **Old Commit Hash**: `0954c8d`
- **New Commit Hash**: `3ad46cf`
- **Timestamp (IST)**: `2026-12-31 15:15:00 IST`
- **Commit Message**: `feat(images): add optimized FestivalImage, precaching, and cultural fallback placeholders`

### Progression Summary
Created FestivalImage and FestivalImageCache in festival_image.dart with memory-capped cacheWidth/cacheHeight decoding, gaplessPlayback, image precaching, and gradient + Tamil name cultural placeholders for loading and error states.
Integrated FestivalImage into FestivalCard and FestivalDetailScreen, and pre-warmed bundled festival banners in FestivoApp.
Added widget tests in festival_image_test.dart verifying optimized image configuration and fallback rendering on load failure (flutter analyze: 0 issues, 38/38 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills Prompt 19 by integrating optimized festival images, caching, loading placeholders, and failure handling.

---

## [0954c8d] - 2026-12-31 15:10:00 IST

- **Progression**: `410c0d8` --> `d75c3e6` --> `0954c8d`
- **Old Commit Hash**: `410c0d8`
- **New Commit Hash**: `0954c8d`
- **Timestamp (IST)**: `2026-12-31 15:10:00 IST`
- **Commit Message**: `feat(share): add native sharing for festival details, dates, and guides`

### Progression Summary
Added share_plus dependency and created FestivalShareService (with SharePlusBackend and localized English/Tamil summary formatting) in festival_share_service.dart.
Wired shareFestival() into FestivoController, FestivalDetailScreen's SliverAppBar, and FestivalCard across HomeScreen and FestivalsScreen.
Added unit and widget tests in share_service_test.dart verifying formatted share text and native share invocation (flutter analyze: 0 issues, 36/36 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills Prompt 18 by implementing native sharing for festivals information, dates, and celebration details.

---

## [410c0d8] - 2026-12-31 15:05:00 IST

- **Progression**: `824b553` --> `9488bdf` --> `410c0d8`
- **Old Commit Hash**: `824b553`
- **New Commit Hash**: `410c0d8`
- **Timestamp (IST)**: `2026-12-31 15:05:00 IST`
- **Commit Message**: `feat(offline): harden offline-first storage fallback and add offline indicator`

### Progression Summary
Wrapped FestivoController.init() local storage reads in a resilient fallback so bundled festival data and defaults remain accessible even if storage throws.
Added localized Offline-First Storage status strings (English & Tamil) in app_strings.dart and an offline indicator card in ProfileScreen.
Added offline_access_test.dart verifying zero-internet access to festivals, favorites, activities, and storage-error fallback (flutter analyze: 0 issues, 34/34 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills Prompt 17 by ensuring festivals information, favorites, and activities remain accessible without internet.

---

## [824b553] - 2026-12-31 15:01:00 IST

- **Progression**: `547e377` --> `050ba50` --> `824b553`
- **Old Commit Hash**: `547e377`
- **New Commit Hash**: `824b553`
- **Timestamp (IST)**: `2026-12-31 15:01:00 IST`
- **Commit Message**: `feat(l10n): add Tamil and English language switching across navigation and UI`

### Progression Summary
Created AppLanguage enum (english, tamil) and AppStrings localization dictionary in app_strings.dart covering navigation, dashboard, explorer, calendar, planner, and profile labels.
Persisted selected language in AppSettings, exposed controller.strings, and added an English / தமிழ் SegmentedButton selector in ProfileScreen.
Translated navigation destinations and core screens, and added a widget test in widget_test.dart verifying Tamil switching (flutter analyze: 0 issues, 31/31 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills Prompt 16 by adding Tamil and English language switching across navigation, labels, and core UI content.

---

## [547e377] - 2026-12-31 14:43:00 IST

- **Progression**: `0af94ee` --> `bdc2502` --> `547e377`
- **Old Commit Hash**: `0af94ee`
- **New Commit Hash**: `547e377`
- **Timestamp (IST)**: `2026-12-31 14:43:00 IST`
- **Commit Message**: `feat(settings): add persistent AppSettings with ThemeMode and display toggles`

### Progression Summary
Created AppSettings model (themeMode, showCompletedFestivals, showTamilScript) and added local persistence to ProfileStorageService.
Wired FestivoController.updateAppSettings() into MaterialApp.themeMode in app.dart and HomeScreen's completed festivals section, and added an App Settings card to ProfileScreen.
Added unit and widget tests in festival_database_test.dart and widget_test.dart (flutter analyze: 0 issues, 30/30 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit completes the app settings half of Prompt 15.

---

## [0af94ee] - 2026-12-31 14:38:00 IST

- **Progression**: `5dabe8b` --> `17d1b10` --> `0af94ee`
- **Old Commit Hash**: `5dabe8b`
- **New Commit Hash**: `0af94ee`
- **Timestamp (IST)**: `2026-12-31 14:38:00 IST`
- **Commit Message**: `feat(profile): add local editable profile with display name and preferences`

### Progression Summary
Created UserProfile model (displayName, region, preferredCategory) and ProfileStorageService for local persistence without mandatory account registration.
Added userProfile and updateProfile() to FestivoController, and added an Edit Profile dialog in ProfileScreen.
Added unit and widget tests in festival_database_test.dart and widget_test.dart (flutter analyze: 0 issues, 28/28 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills the profile half of Prompt 15 separately from app settings.

---

## [5dabe8b] - 2026-12-31 14:28:00 IST

- **Progression**: `94e3bbf` --> `40223a2` --> `5dabe8b`
- **Old Commit Hash**: `94e3bbf`
- **New Commit Hash**: `5dabe8b`
- **Timestamp (IST)**: `2026-12-31 14:28:00 IST`
- **Commit Message**: `feat(scheduling): add configurable festival and user reminder scheduling`

### Progression Summary
Added ReminderSettings and UserReminder models in reminder_settings.dart, plus ReminderStorageService for local persistence in SharedPreferences.
Updated FestivoController with requestNotificationPermission(), updateReminderSettings(), addUserReminder(), deleteUserReminder(), and rescheduleReminders().
Added Notifications & Reminders configuration (permission request, lead days, reminder time) and Custom Reminders management to ProfileScreen with unit and widget tests (flutter analyze: 0 issues, 26/26 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit completes the scheduling half of Prompt 14.

---

## [94e3bbf] - 2026-12-31 14:12:00 IST

- **Progression**: `a67036a` --> `1606ed4` --> `94e3bbf`
- **Old Commit Hash**: `a67036a`
- **New Commit Hash**: `94e3bbf`
- **Timestamp (IST)**: `2026-12-31 14:12:00 IST`
- **Commit Message**: `feat(notifications): configure local notifications plugin and permission handling`

### Progression Summary
Added flutter_local_notifications and timezone dependencies in pubspec.yaml, Android notification/boot/exact-alarm permissions in AndroidManifest.xml, and core library desugaring in build.gradle.kts.
Created NotificationService and FlutterNotificationBackend in notification_service.dart with permission status checking, permission requests, and scheduling/cancellation methods.
Added unit tests in notification_service_test.dart (flutter analyze: 0 issues, 24/24 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills the notification setup half of Prompt 14 separately from reminder scheduling.

---

## [a67036a] - 2026-12-31 14:04:00 IST

- **Progression**: `37e29b6` --> `0f3d6c0` --> `a67036a`
- **Old Commit Hash**: `37e29b6`
- **New Commit Hash**: `a67036a`
- **Timestamp (IST)**: `2026-12-31 14:04:00 IST`
- **Commit Message**: `feat(progress): add overall checklist progress tracking and readiness card`

### Progression Summary
Added totalTaskCount, totalCompletedCount, overallProgress, and completedFestivalsCount to FestivoController.
Created ChecklistProgressCard displaying overall preparation percentage, progress bar, completed tasks count, and festivals ready count across PlannerScreen and ProfileScreen.
Added unit and widget tests in festival_database_test.dart and widget_test.dart (flutter analyze: 0 issues, 22/22 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit completes the progress tracking half of Prompt 13.

---

## [37e29b6] - 2026-12-31 13:59:00 IST

- **Progression**: `11e707b` --> `72253ac` --> `37e29b6`
- **Old Commit Hash**: `11e707b`
- **New Commit Hash**: `37e29b6`
- **Timestamp (IST)**: `2026-12-31 13:59:00 IST`
- **Commit Message**: `feat(checklist): support customizable festival checklists and reset actions`

### Progression Summary
Added completionProgressFor() and resetChecklistFor() to FestivoController for per-festival checklist management.
Enhanced FestivalDetailScreen with inline Add, Edit, Delete, and Reset checklist actions, and added a per-festival Reset button to PlannerScreen.
Added widget tests in widget_test.dart verifying adding custom checklist items and resetting completion on FestivalDetailScreen (flutter analyze: 0 issues, 20/20 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills the checklist half of Prompt 13 separately from progress tracking.

---

## [11e707b] - 2026-12-31 13:54:00 IST

- **Progression**: `e9f1007` --> `9e3916b` --> `11e707b`
- **Old Commit Hash**: `e9f1007`
- **New Commit Hash**: `11e707b`
- **Timestamp (IST)**: `2026-12-31 13:54:00 IST`
- **Commit Message**: `feat(activities): support create, edit, complete, and delete preparation activities`

### Progression Summary
Updated PlannerScreen with an Add Activity dialog (_ActivityDialog) and per-task Edit and Delete actions for custom preparation activities alongside completion checkboxes.
Updated FestivalDetailScreen and HomeScreen to reflect custom activities via controller.tasksFor().
Added widget tests in widget_test.dart verifying creating, editing, completing, and deleting custom activities (flutter analyze: 0 issues, 19/19 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit completes the activity management UI half of Prompt 12.

---

## [e9f1007] - 2026-12-31 13:49:00 IST

- **Progression**: `05dd45f` --> `67f7e87` --> `e9f1007`
- **Old Commit Hash**: `05dd45f`
- **New Commit Hash**: `e9f1007`
- **Timestamp (IST)**: `2026-12-31 13:49:00 IST`
- **Commit Message**: `feat(storage): add local persistence and CRUD for custom festival activities`

### Progression Summary
Extended ChecklistTask with isCustom and copyWith(), and added customTasksStorageKey in AppConstants.
Updated ChecklistStorageService to JSON-persist custom preparation activities per festival in SharedPreferences.
Added tasksFor(), addActivity(), editActivity(), and deleteActivity() to FestivoController with unit tests in festival_database_test.dart (flutter analyze: 0 issues, 18/18 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills the storage half of Prompt 12 separately from activity management UI.

---

## [05dd45f] - 2026-12-31 13:44:00 IST

- **Progression**: `50f01cf` --> `3fa203f` --> `05dd45f`
- **Old Commit Hash**: `50f01cf`
- **New Commit Hash**: `05dd45f`
- **Timestamp (IST)**: `2026-12-31 13:44:00 IST`
- **Commit Message**: `feat(favorites): add bookmark actions and Favorite Festivals section`

### Progression Summary
Added bookmark toggle buttons on FestivalCard (explorer and home cards) and in the SliverAppBar of FestivalDetailScreen.
Added a Favorite Festivals section to HomeScreen displaying saved festivals with an empty-state prompt when none are bookmarked.
Added widget tests in widget_test.dart verifying bookmarking a festival updates the Favorite Festivals section (flutter analyze: 0 issues, 17/17 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit completes the favorites UI half of Prompt 11.

---

## [50f01cf] - 2026-12-31 13:38:00 IST

- **Progression**: `d49572a` --> `a084bfd` --> `50f01cf`
- **Old Commit Hash**: `d49572a`
- **New Commit Hash**: `50f01cf`
- **Timestamp (IST)**: `2026-12-31 13:38:00 IST`
- **Commit Message**: `feat(persistence): persist bookmarked favorite festivals locally with SharedPreferences`

### Progression Summary
Added favoritesStorageKey to AppConstants and created FavoritesStorageService to load and save bookmarked festival IDs in SharedPreferences.
Updated FestivoController with favoriteIds, favoriteFestivals, isFavorite(), and toggleFavorite() backed by local storage.
Added persistence unit tests in festival_database_test.dart verifying favorites restore across controller instances (flutter analyze: 0 issues, 16/16 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills the local persistence half of Prompt 11 separately from the favorites UI.

---

## [d49572a] - 2026-12-31 13:33:00 IST

- **Progression**: `5fedebf` --> `1637a80` --> `d49572a`
- **Old Commit Hash**: `5fedebf`
- **New Commit Hash**: `d49572a`
- **Timestamp (IST)**: `2026-12-31 13:33:00 IST`
- **Commit Message**: `feat(filter): add month and category filters with clear-filter options`

### Progression Summary
Added selectedMonth, setMonth, hasActiveFilters, and clearFilters() to FestivoController so month, category, and search filters compose cleanly.
Added a horizontal Month FilterChip bar (All Months, Jan–Dec), a Clear Filters header action, and a Clear All Filters empty-state button in FestivalsScreen.
Added widget tests in widget_test.dart verifying combined month/category filtering and Clear All Filters (flutter analyze: 0 issues, 15/15 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit completes the filter half of Prompt 10.

---

## [5fedebf] - 2026-12-31 13:28:00 IST

- **Progression**: `19a22db` --> `c98196d` --> `5fedebf`
- **Old Commit Hash**: `19a22db`
- **New Commit Hash**: `5fedebf`
- **Timestamp (IST)**: `2026-12-31 13:28:00 IST`
- **Commit Message**: `feat(search): enhance festival search across names and months with empty state`

### Progression Summary
Updated FestivoController to match search queries against festival names, Tamil names, Tamil months, English month names, and descriptions, and added hasActiveSearch and clearSearch().
Added an empty-state view with a Clear Search button in FestivalsScreen when no festivals match the query.
Added widget tests in widget_test.dart verifying English month search, empty state, and Clear Search (flutter analyze: 0 issues, 14/14 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills the search half of Prompt 10 separately from the filter implementation.

---

## [19a22db] - 2026-12-31 13:24:00 IST

- **Progression**: `a7d59c0` --> `b9989d8` --> `19a22db`
- **Old Commit Hash**: `a7d59c0`
- **New Commit Hash**: `19a22db`
- **Timestamp (IST)**: `2026-12-31 13:24:00 IST`
- **Commit Message**: `feat(countdown): display accurate yearly countdowns and upcoming/completed status`

### Progression Summary
Updated CountdownCard with FestivalStatus (Happening Now, Upcoming, Next Year) and formatted target year date labels.
Updated HomeScreen to display accurate configured-date countdowns, upcoming occurrences, and a Completed in <Year> section for observed festivals.
Added Ongoing/Upcoming/Completed status indicators in CalendarScreen and widget tests in widget_test.dart (flutter analyze: 0 issues, 13/13 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit completes the countdown UI half of Prompt 9.

---

## [a7d59c0] - 2026-12-31 13:20:00 IST

- **Progression**: `5c86db7` --> `ce5f019` --> `a7d59c0`
- **Old Commit Hash**: `5c86db7`
- **New Commit Hash**: `a7d59c0`
- **Timestamp (IST)**: `2026-12-31 13:20:00 IST`
- **Commit Message**: `feat(dates): add yearly date calculations and completed/upcoming status helpers`

### Progression Summary
Added FestivalStatus enum (ongoing, upcoming, completed) and yearly occurrenceForYear, endDateForYear, isOngoingOn, isCompletedInYear, and statusOn helpers to Festival.
Added upcomingInYear, completedInYear, and formatShortDate helpers to FestivalCalendarService.
Added unit tests in calendar_service_test.dart covering multi-day ongoing festivals, upcoming countdowns, and completed-year rollovers (flutter analyze: 0 issues, 12/12 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills the date calculations half of Prompt 9 separately from the countdown UI.

---

## [5c86db7] - 2026-12-31 13:15:00 IST

- **Progression**: `ef046e2` --> `99ad50b` --> `5c86db7`
- **Old Commit Hash**: `ef046e2`
- **New Commit Hash**: `5c86db7`
- **Timestamp (IST)**: `2026-12-31 13:15:00 IST`
- **Commit Message**: `feat(details): integrate history, traditional food, and rituals sections`

### Progression Summary
Integrated History & Origins, Traditional Food chips, and Rituals sections into FestivalDetailScreen alongside Cultural Significance, Traditions, Simple Celebration Guide, and Planning Checklist.
Updated widget_test.dart to verify that History & Origins, Traditional Food, and Rituals render on the detail page.
Verified with flutter analyze (0 issues) and flutter test (11/11 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit completes the detail-page integration half of Prompt 8.

---

## [ef046e2] - 2026-12-31 13:12:00 IST

- **Progression**: `20007d1` --> `6331355` --> `ef046e2`
- **Old Commit Hash**: `20007d1`
- **New Commit Hash**: `ef046e2`
- **Timestamp (IST)**: `2026-12-31 13:12:00 IST`
- **Commit Message**: `feat(content): add festival history, traditional foods, and rituals`

### Progression Summary
Extended Festival in festival.dart with history, traditionalFoods, and rituals fields and updated toMap/fromMap serialization.
Populated historical background, traditional Tamil festive foods, and core rituals for all 10 festivals in FestivalRepository.
Updated festival_database_test.dart to validate the new content fields (flutter analyze: 0 issues, 11/11 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills the content half of Prompt 8 separately from detail-page integration.

---

## [20007d1] - 2026-12-31 13:06:00 IST

- **Progression**: `81d9e5c` --> `e81f61c` --> `20007d1`
- **Old Commit Hash**: `81d9e5c`
- **New Commit Hash**: `20007d1`
- **Timestamp (IST)**: `2026-12-31 13:06:00 IST`
- **Commit Message**: `feat(calendar): build monthly and yearly calendar UI with month and year navigation`

### Progression Summary
Upgraded CalendarScreen with a Monthly/Yearly SegmentedButton toggle and year selector dropdown (2025–2030).
Implemented a 7-column Monthly grid highlighting festival days with kungumam dots, month navigation buttons, and tappable festival list tiles, plus a responsive 12-month Yearly overview grid.
Added calendar widget tests in widget_test.dart verifying year selection, yearly-to-monthly jump, and month stepping (flutter analyze: 0 issues, 11/11 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit completes the Calendar UI half of Prompt 7.

---

## [81d9e5c] - 2026-12-31 13:02:00 IST

- **Progression**: `d7b1b34` --> `3590bae` --> `81d9e5c`
- **Old Commit Hash**: `d7b1b34`
- **New Commit Hash**: `81d9e5c`
- **Timestamp (IST)**: `2026-12-31 13:02:00 IST`
- **Commit Message**: `feat(calendar): add FestivalCalendarService for monthly and yearly date handling`

### Progression Summary
Added FestivalCalendarService with leap-year month lengths, Sunday-based weekday offsets, month wrap-around navigation, and per-day/per-month festival grouping.
Added calendar_service_test.dart covering leap years, January/December boundary wrap-around, and monthly/yearly festival lookups.
Verified with flutter analyze (0 issues) and flutter test (10/10 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills the date handling half of Prompt 7 separately from the Calendar UI.

---

## [d7b1b34] - 2026-12-31 12:57:00 IST

- **Progression**: `c924880` --> `84a7cc2` --> `d7b1b34`
- **Old Commit Hash**: `c924880`
- **New Commit Hash**: `d7b1b34`
- **Timestamp (IST)**: `2026-12-31 12:57:00 IST`
- **Commit Message**: `feat(details): enhance festival detail page with banner image, metadata, and tests`

### Progression Summary
Upgraded FestivalDetailScreen with a SliverAppBar banner image header, metadata pills (category, date, duration, region), and live checklist progress indicator.
Added widget tests in widget_test.dart verifying festival search, clear button, detail metadata, and interactive checklist toggling.
Verified with flutter analyze (0 issues) and flutter test (7/7 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit completes the detailed information page half of Prompt 6.

---

## [c924880] - 2026-12-31 12:52:00 IST

- **Progression**: `6551223` --> `397dd1b` --> `c924880`
- **Old Commit Hash**: `6551223`
- **New Commit Hash**: `c924880`
- **Timestamp (IST)**: `2026-12-31 12:52:00 IST`
- **Commit Message**: `feat(explorer): add festival banner images and searchable categorized explorer cards`

### Progression Summary
Generated 5 category-themed PNG banner assets in Source-Code/assets/images/ and registered them in pubspec.yaml with Festival.imageAsset mapping.
Updated FestivalCard to display each festival's banner image, category pill, date, Tamil name/month, description, and planning progress.
Added a clearable search field and category filter chips in FestivalsScreen (flutter analyze: 0 issues, 6/6 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) covers Prompts 1–5; the newest 1-byte log 2026-12-31__12-03-04.log records no additional keystrokes.
This commit fulfills the searchable, categorized explorer with images half of Prompt 6.

---

## [6551223] - 2026-12-31 12:47:00 IST

- **Progression**: `a24ac8d` --> `08c40f9` --> `6551223`
- **Old Commit Hash**: `a24ac8d`
- **New Commit Hash**: `6551223`
- **Timestamp (IST)**: `2026-12-31 12:47:00 IST`
- **Commit Message**: `feat(data): add structured database of 10 major Tamil festivals`

### Progression Summary
Expanded FestivalRepository into a structured database of 10 major Tamil festivals (Thai Pongal, Thaipusam, Panguni Uthiram, Tamil Puthandu, Chithirai Thiruvizha, Aadi Perukku, Vinayagar Chaturthi, Navaratri & Golu, Deepavali, Karthigai Deepam).
Added Cultural category and repository query helpers (byId, byCategory, upcomingFrom) across all festivals with Tamil names, dates, traditions, guides, and checklists.
Added festival_database_test.dart verifying data completeness, serialization, and queries (flutter analyze: 0 issues, 6/6 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) records Prompt 5 asking for a structured database of major Tamil festivals and separate commits for data models and festival data.
The newest 1-byte log 2026-12-31__12-03-04.log contains no additional keystrokes.
This commit completes the festival data half of Prompt 5.

---

## [a24ac8d] - 2026-12-31 12:43:00 IST

- **Progression**: `59976de` --> `26d5f67` --> `a24ac8d`
- **Old Commit Hash**: `59976de`
- **New Commit Hash**: `a24ac8d`
- **Timestamp (IST)**: `2026-12-31 12:43:00 IST`
- **Commit Message**: `feat(data): structure Festival, FestivalCategory, and ChecklistTask data models`

### Progression Summary
Added FestivalCategory enum with English and Tamil labels and fromLabel lookup helper in festival.dart.
Extended Festival with durationDays, region, categoryType getter, and toMap/fromMap serialization alongside ChecklistTask serialization.
Verified data models cleanly with flutter analyze (0 issues).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) records Prompt 5 asking to create a structured database of major Tamil festivals and commit data models and festival data separately.
The newest 1-byte log 2026-12-31__12-03-04.log contains no additional keystrokes.
This commit fulfills the data models half of Prompt 5.

---

## [59976de] - 2026-12-31 12:39:00 IST

- **Progression**: `696feee` --> `b48fc2b` --> `59976de`
- **Old Commit Hash**: `696feee`
- **New Commit Hash**: `59976de`
- **Timestamp (IST)**: `2026-12-31 12:39:00 IST`
- **Commit Message**: `feat(dashboard): wire interactive countdown, quick actions, and featured filter`

### Progression Summary
Converted HomeScreen to a StatefulWidget with interactive CountdownCard and UpcomingFestivalTile taps opening FestivalDetailScreen.
Added live checklist progress badge on the Plan Activities quick action chip and an interactive category filter bar for Featured Celebrations.
Added dashboard widget tests in widget_test.dart verifying countdowns, upcoming strip, quick actions, and featured filtering (flutter analyze: 0 issues, 4/4 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) records Prompt 4 requesting interactive dashboard sections committed separately from the layout.
The newest 1-byte log 2026-12-31__12-03-04.log contains no additional keystrokes.
This commit completes the interactive sections half of Prompt 4.

---

## [696feee] - 2026-12-31 12:35:00 IST

- **Progression**: `f7c2c09` --> `99c3c99` --> `696feee`
- **Old Commit Hash**: `f7c2c09`
- **New Commit Hash**: `696feee`
- **Timestamp (IST)**: `2026-12-31 12:35:00 IST`
- **Commit Message**: `feat(dashboard): build dashboard layout with upcoming festivals and countdowns`

### Progression Summary
Added month/day, nextOccurrence, and daysUntil helpers to Festival and upcomingFrom sorting to FestivalRepository.
Created CountdownCard and UpcomingFestivalTile reusable dashboard widgets with Tamil cultural styling.
Updated HomeScreen layout to feature Festival Countdown, Upcoming Festivals horizontal strip, Quick Actions, and Featured Celebrations (flutter analyze: 0 issues).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) records Prompt 4 asking for a dashboard featuring upcoming festivals, countdowns, featured celebrations, and quick actions, committing layout and interactive sections separately.
The newest 1-byte log 2026-12-31__12-03-04.log contains no additional keystrokes.
This commit fulfills the dashboard layout half of Prompt 4.

---

## [f7c2c09] - 2026-12-31 12:31:00 IST

- **Progression**: `035aa52` --> `7b4fe7c` --> `f7c2c09`
- **Old Commit Hash**: `035aa52`
- **New Commit Hash**: `f7c2c09`
- **Timestamp (IST)**: `2026-12-31 12:31:00 IST`
- **Commit Message**: `test(nav): add navigation and routing tests for 5 tabs and detail route`

### Progression Summary
Added widget and unit tests in widget_test.dart covering all 5 tabs (Home, Festivals, Calendar, Activities, Profile) on compact NavigationBar and wide NavigationRail.
Tested Home quick-action tab switching, FestivalDetailScreen push/pop navigation, and AppRoutes.onGenerateRoute resolution.
Fixed a 25px header row overflow in FestivalCard discovered during testing (flutter analyze: 0 issues, 3/3 tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) records Prompt 3 asking to ensure navigation works correctly and commit navigation and routing tests separately.
The newest 1-byte log 2026-12-31__12-03-04.log contains no additional keystrokes.
This commit completes the routing tests half of Prompt 3.

---

## [035aa52] - 2026-12-31 12:27:00 IST

- **Progression**: `e8ac310` --> `812cc74` --> `035aa52`
- **Old Commit Hash**: `e8ac310`
- **New Commit Hash**: `035aa52`
- **Timestamp (IST)**: `2026-12-31 12:27:00 IST`
- **Commit Message**: `feat(nav): implement 5-tab navigation for Home, Festivals, Calendar, Activities, and Profile`

### Progression Summary
Added AppTab enum and AppRoutes.onGenerateRoute in app_routes.dart to support named and tabbed navigation.
Created FestivalsScreen for festival search/filtering and ProfileScreen for checklist progress and app metadata, while turning HomeScreen into a dashboard with quick-action tab switches.
Updated FestivoApp with 5 destinations (Home, Festivals, Calendar, Activities, Profile) across NavigationBar and NavigationRail (flutter analyze: 0 issues).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) records Prompt 3 asking for bottom navigation with Home, Festivals, Calendar, Activities, and Profile, and separate commits for navigation and routing tests.
The newest 1-byte log 2026-12-31__12-03-04.log contains no additional keystrokes.
This commit completes the navigation implementation half of Prompt 3.

---

## [e8ac310] - 2026-12-31 12:22:00 IST

- **Progression**: `96915bb` --> `2f677bc` --> `e8ac310`
- **Old Commit Hash**: `96915bb`
- **New Commit Hash**: `e8ac310`
- **Timestamp (IST)**: `2026-12-31 12:22:00 IST`
- **Commit Message**: `feat(ui): add reusable cultural components and responsive layouts`

### Progression Summary
Added ResponsiveBreakpoints and ResponsiveContainer in responsive_layout.dart, plus FestiveHeroBanner and SectionHeader reusable widgets.
Updated FestivalCard, HomeScreen, CalendarScreen, PlannerScreen, FestivalDetailScreen, and FestivoApp to use responsive grids, NavigationBar/NavigationRail switching, and FestivoColors.
Updated widget_test.dart to verify both compact mobile and wide tablet/desktop layouts (flutter analyze: 0 issues, 1/1 test passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) records Prompt 2 requesting reusable widgets, responsive layouts, and separate theme and component commits.
The newest 1-byte log 2026-12-31__12-03-04.log contains no new keystrokes.
This commit completes the reusable components and responsive layout half of Prompt 2.

---

## [96915bb] - 2026-12-31 12:18:00 IST

- **Progression**: `1907f3f` --> `bb0c241` --> `96915bb`
- **Old Commit Hash**: `1907f3f`
- **New Commit Hash**: `96915bb`
- **Timestamp (IST)**: `2026-12-31 12:18:00 IST`
- **Commit Message**: `feat(theme): add festive cultural palette, typography, and component themes`

### Progression Summary
Added FestivoColors ThemeExtension with Tamil cultural color tokens (kungumam, manjalGold, peacockTeal, sandalwood, cardBorder, and hero gradients) for light and dark modes.
Defined a modern typography hierarchy with custom weights, letter-spacing, and line-heights across display, headline, title, body, and label styles.
Configured Material 3 appBarTheme, cardTheme, chipTheme, and navigationBarTheme for a cohesive festive visual system.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) records Prompt 2 asking for a premium cultural UI with modern typography, festive colors, reusable widgets, and responsive layouts.
It specifically requests committing the theme and components separately.
This commit fulfills the theme half of Prompt 2 using the updated AppTheme and FestivoColors extension.

---

## [1907f3f] - 2026-12-31 12:14:00 IST

- **Progression**: `7b281b2` --> `40ed3d5` --> `1907f3f`
- **Old Commit Hash**: `7b281b2`
- **New Commit Hash**: `1907f3f`
- **Timestamp (IST)**: `2026-12-31 12:14:00 IST`
- **Commit Message**: `feat(arch): scaffold Festivo folder structure, models, theme, and screens`

### Progression Summary
Replaced the template calculator screens with Festivo's modular folder structure across core/, models/, services/, providers/, routes/, theme/, widgets/, and screens/.
Added Festival and ChecklistTask models, curated Tamil festival data in FestivalRepository, and SharedPreferences checklist persistence.
Implemented HomeScreen, CalendarScreen, PlannerScreen, FestivalDetailScreen, AppTheme, and updated widget_test.dart (flutter analyze: 0 issues, 1/1 test passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) captures the prompt requesting separate commits for project setup and architecture.
The newer 2026-12-31__12-03-04.log file remains 1 byte with no additional keystrokes recorded during implementation.
The architecture commit fulfills the second checkpoint of Prompt 1 with verified analysis and widget tests.

---

## [7b281b2] - 2026-12-31 12:08:00 IST

- **Progression**: `a95a8d8` --> `7b281b2`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `7b281b2`
- **Timestamp (IST)**: `2026-12-31 12:08:00 IST`
- **Commit Message**: `feat(setup): configure Festivo project and Android ID com.bathri.festivo`

### Progression Summary
Renamed the Flutter project in pubspec.yaml from rainwater_calculator to festivo with the Festivo app description.
Configured Android namespace and applicationId to com.bathri.festivo in build.gradle.kts and set the launcher label to Festivo.
Moved MainActivity.kt to com/bathri/festivo and updated web/index.html, web/manifest.json, and Source-Code/README.md for Festivo.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__11-00-00.log (2.2 KB) records typing the Festivo project setup prompt with application ID com.bathri.festivo.
It captures instructions to configure Android, dependencies, folder structure, and git, and to commit project setup and architecture separately.
A newer log, 2026-12-31__12-03-04.log, is 1 byte; the 11-00-00 log directly matches the project setup changes in this commit.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
