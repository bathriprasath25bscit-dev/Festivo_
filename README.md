# Festivo

> **Application ID:** `com.bathri.festivo`  
> **Platform:** Android & Web (Flutter)  
> **Version:** `1.0.0+1`  
> **Status:** Feature-Complete & Verified (`flutter analyze`: 0 issues, `flutter test`: 57/57 passing)

---

## Description

**Festivo** is an offline-first cultural companion app dedicated to Tamil festivals, their traditions, history, and cultural significance. It helps users explore major Tamil celebrations, track upcoming dates and countdowns on monthly and yearly calendars, bookmark favorites, and plan preparations using customizable checklists, reminders, and celebration guides.

---

## End Users

- **Tamil Families & Households:** Plan seasonal rituals, traditional foods, and preparation checklists for Pongal, Puthandu, Deepavali, Karthigai Deepam, and Navaratri.
- **Younger Generations & Students:** Learn the history, cultural significance, and step-by-step celebration guides in both English and Tamil (`தமிழ்`).
- **Tamil Diaspora Worldwide:** Keep track of upcoming celebration dates, countdowns, and local reminders without needing an internet connection or account registration.

---

## Key Features

- **Home Dashboard & Countdowns:** Live countdowns calculated from configured yearly festival dates, upcoming & completed festival tracking, favorite festivals section, quick actions, and category-filtered featured celebrations.
- **Curated Tamil Festivals Database:** 10 major Tamil festivals (*Thai Pongal, Thaipusam, Panguni Uthiram, Tamil Puthandu, Chithirai Thiruvizha, Aadi Perukku, Vinayagar Chaturthi, Navaratri & Golu, Deepavali, Karthigai Deepam*) with Tamil names, history, significance, traditional foods, rituals, and guides.
- **Search & Multi-Filter Explorer:** Search by festival name, Tamil script, or month, and filter by category and month (`Jan`–`Dec`) with empty states and clear-filter actions.
- **Monthly & Yearly Calendar:** Interactive 7-column monthly grid with festival markers, year selector (`2025`–`2030`), month-stepping across year boundaries, and a 12-month yearly overview.
- **Bookmarks & Offline-First Persistence:** Bookmark favorite festivals and access all festival details, favorites, and checklists completely offline via `SharedPreferences`.
- **Customizable Preparation Checklists & Progress Tracking:** Create, edit, complete, reset, and delete preparation activities with an animated overall readiness progress card.
- **Local Notifications & Custom Reminders:** Configurable lead-time alerts (`On day`, `1 day before`, `3 days before`, `7 days before`), reminder time selection, Android permission handling, and custom per-festival reminders.
- **Local Profile, App Settings & Bilingual UI:** Editable display name, region, and preferred category without mandatory sign-in; `System` / `Light` / `Dark` theme switching; and instant English / Tamil (`தமிழ்`) language switching.
- **Native Sharing & Optimized Images:** Share formatted festival details, dates, foods, rituals, and guides via `share_plus`, backed by memory-bounded `FestivalImage` caching and cultural fallback placeholders.

---

## Technical Flow

```text
App Startup (FestivoApp)
  ├── Parallel Initialization (FestivoController.init via Future.wait)
  │     ├── ChecklistStorageService  ──▶ Completed task IDs & custom tasks
  │     ├── FavoritesStorageService  ──▶ Bookmarked festival IDs
  │     ├── ReminderStorageService   ──▶ Reminder settings & custom reminders
  │     ├── ProfileStorageService    ──▶ Local UserProfile & AppSettings
  │     └── NotificationService      ──▶ Channel setup & permission status
  ├── Parallel Image Precaching (FestivalImageCache.precacheAll)
  └── Reactive UI Shell
        ├── appShellNotifier (ValueNotifier) ──▶ Rebuilds MaterialApp only on ThemeMode / Language changes
        └── AnimatedBuilder (FestivoController)
              ├── Home (Dashboard, Countdowns, Upcoming, Favorites, Quick Actions)
              ├── Festivals (Search, Category & Month Filters, FestivalDetailScreen)
              ├── Calendar (Monthly Grid & Yearly Overview via FestivalCalendarService)
              ├── Activities (Customizable Checklists & Overall Progress)
              └── Profile (Editable Profile, Reminders, App Settings, Language)
```

---

## Technologies Used

| Category | Technology / Package |
|---|---|
| **Framework & Language** | Flutter, Dart (`sdk: ^3.14.3`) |
| **UI & Design** | Material 3 (`material_ui`), `FestivoColors` theme extension, responsive `NavigationBar` / `NavigationRail` |
| **State Management** | `ChangeNotifier` (`FestivoController`) + `ValueNotifier` (`appShellNotifier`) |
| **Local Storage** | `shared_preferences` (`^2.5.3`) with cached instances & safe JSON validation |
| **Notifications** | `flutter_local_notifications` (`^23.2.0`), `timezone` (`^0.11.2`) |
| **Native Sharing** | `share_plus` (`^13.3.1`) |
| **Testing & Quality** | `flutter_test`, `flutter analyze`, `flutter_lints` (`^6.0.0`) |
| **Version Control** | Git, GitHub (`commit-progression-changelog-builder` two-commit workflow) |

---

## Project Structure

```text
.
├── Source-Code/
│   ├── android/                    # Android Gradle & Manifest (com.bathri.festivo)
│   ├── assets/images/              # Bundled category-themed festival banner PNGs
│   ├── lib/
│   │   ├── core/                   # Constants, spacing tokens, l10n (EN/TA), validators
│   │   ├── models/                 # Festival, ChecklistTask, ReminderSettings, UserProfile, AppSettings
│   │   ├── providers/              # FestivoController state & business logic
│   │   ├── routes/                 # AppTab & AppRoutes with animated transitions
│   │   ├── screens/                # Home, Festivals, Calendar, Planner, Profile, FestivalDetail
│   │   ├── services/               # Repository, CalendarService, NotificationService, ShareService, Storage
│   │   ├── theme/                  # AppTheme (light/dark) & FestivoColors extension
│   │   ├── widgets/                # FestivalCard, FestivalImage, CountdownCard, ProgressCard, StateViews
│   │   ├── app.dart                # FestivoApp root shell
│   │   └── main.dart               # App entry point
│   ├── test/                       # 10 unit & widget test suites (57 tests)
│   └── pubspec.yaml                # Project metadata & dependencies
├── apk/                            # Release APK output directory
├── assets/                         # Repository screenshots & icon assets
├── CHANGELOG.md                    # Commit-by-commit progression history
└── README.md                       # Complete project documentation
```

---

## Setup Instructions

### Prerequisites
- **Flutter SDK** (Dart `^3.14.3`)
- **Android Studio / Android SDK** with JDK 17 (for Android builds)
- **Git**

### Run Locally
```powershell
# 1. Clone the repository
git clone https://github.com/bathriprasath25bscit-dev/Festivo_.git
cd Festivo_

# 2. Install Flutter dependencies
cd Source-Code
flutter pub get

# 3. Run static analysis & all tests
flutter analyze
flutter test

# 4. Run on an Android device/emulator or Chrome
flutter run
# or: flutter run -d chrome --web-port=8080
```

---

## APK Build & Installation Details

### Build Release APK
From `Source-Code/`:
```powershell
flutter build apk --release
```
The compiled APK is generated at:
`Source-Code/build/app/outputs/flutter-apk/app-release.apk`

### Install on an Android Device
- **Via ADB (USB Debugging enabled):**
  ```powershell
  adb install -r Source-Code/build/app/outputs/flutter-apk/app-release.apk
  ```
- **Manual Installation:**
  1. Copy `app-release.apk` to your Android device.
  2. Open the `.apk` file from the device's file manager.
  3. Allow **Install from unknown sources** if prompted, then tap **Install**.
  4. Launch **Festivo** (`com.bathri.festivo`).

---

## Changelog

Every milestone and commit is tracked in [CHANGELOG.md](CHANGELOG.md).
