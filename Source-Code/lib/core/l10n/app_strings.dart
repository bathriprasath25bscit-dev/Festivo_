/// Supported UI languages for Festivo.
enum AppLanguage {
  english('en', 'English'),
  tamil('ta', 'தமிழ்');

  const AppLanguage(this.code, this.displayName);

  final String code;
  final String displayName;

  static AppLanguage fromCode(String? code) {
    return AppLanguage.values.firstWhere(
      (lang) => lang.code == code,
      orElse: () => AppLanguage.english,
    );
  }
}

/// Translated navigation, labels, and core interface strings in English and Tamil.
class AppStrings {
  const AppStrings._(this.language);

  final AppLanguage language;

  static AppStrings of(AppLanguage language) => AppStrings._(language);

  bool get isTamil => language == AppLanguage.tamil;

  // Navigation
  String get navHome => isTamil ? 'முகப்பு' : 'Home';
  String get navFestivals => isTamil ? 'விழாக்கள்' : 'Festivals';
  String get navCalendar => isTamil ? 'நாட்காட்டி' : 'Calendar';
  String get navActivities => isTamil ? 'செயல்பாடுகள்' : 'Activities';
  String get navProfile => isTamil ? 'சுயவிவரம்' : 'Profile';

  // App identity
  String get appName => isTamil ? 'ஃபெஸ்டிவோ' : 'Festivo';
  String get appTagline => isTamil
      ? 'தமிழ் விழாக்கள், மரபுகள் & கொண்டாட்டத் திட்டமிடல்'
      : 'Tamil Festivals, Traditions & Celebration Planner';

  // Home Dashboard
  String get festivalCountdown => isTamil ? 'விழா கவுண்டவுன்' : 'Festival Countdown';
  String get festivalCountdownSub => isTamil
      ? 'வருடாந்திர விழா தேதிகளின் அடிப்படையில்'
      : 'Calculated from configured yearly celebration dates';
  String get upcomingFestivals => isTamil ? 'வரவிருக்கும் விழாக்கள்' : 'Upcoming Festivals';
  String get upcomingFestivalsSub => isTamil
      ? 'மீதமுள்ள நாட்களின் வரிசையில்'
      : 'Next occurrences sorted by days remaining';
  String get quickActions => isTamil ? 'விரைவு செயல்கள்' : 'Quick Actions';
  String get quickActionsSub => isTamil
      ? 'விழாக்கள், தேதிகள் அல்லது செயல்பாடுகளுக்கு செல்லவும்'
      : 'Jump directly to festivals, dates, or activity checklists';
  String get browseFestivals => isTamil ? 'விழாக்களைப் பார்க்க' : 'Browse Festivals';
  String get viewCalendar => isTamil ? 'நாட்காட்டியைப் பார்க்க' : 'View Calendar';
  String get planActivities => isTamil ? 'செயல்பாடுகள்' : 'Plan Activities';
  String get favoriteFestivals => isTamil ? 'விருப்ப விழாக்கள்' : 'Favorite Festivals';
  String get favoriteFestivalsSub =>
      isTamil ? 'சேமித்த கொண்டாட்டங்கள்' : 'Your bookmarked celebrations';
  String get noFavoritesYet =>
      isTamil ? 'விருப்ப விழாக்கள் இல்லை' : 'No favorite festivals yet';
  String get noFavoritesHint => isTamil
      ? 'விழாவை சேமிக்க புக்மார்க் பொத்தானைத் தட்டவும்.'
      : 'Tap the bookmark icon on any festival to save it here.';
  String get browse => isTamil ? 'பார்க்க' : 'Browse';
  String get featuredCelebrations =>
      isTamil ? 'சிறப்புக் கொண்டாட்டங்கள்' : 'Featured Celebrations';
  String get featuredCelebrationsSub =>
      isTamil ? 'வகை வாரியாக முக்கிய விழாக்கள்' : 'Filter highlights by Tamil festival category';
  String get seeAll => isTamil ? 'அனைத்தும்' : 'See all';
  String completedInYear(int year) =>
      isTamil ? '$year-இல் முடிந்தவை' : 'Completed in $year';
  String get completedInYearSub =>
      isTamil ? 'இந்த ஆண்டு கொண்டாடப்பட்ட விழாக்கள்' : 'Celebrations already observed this year';

  // Explorer
  String get tamilFestivals => isTamil ? 'தமிழ் விழாக்கள்' : 'Tamil Festivals';
  String get tamilFestivalsSub => isTamil
      ? 'மரபுகள், முக்கியத்துவம் & வழிகாட்டிகள்'
      : 'Explore traditions, significance, and guides';
  String get searchHint =>
      isTamil ? 'விழா அல்லது மாதத்தைத் தேடுங்கள்...' : 'Search Tamil festivals or months...';
  String get clearFilters => isTamil ? 'வடிகட்டியை நீக்கு' : 'Clear Filters';
  String get allMonths => isTamil ? 'அனைத்து மாதங்கள்' : 'All Months';
  String get noFestivalsFound => isTamil ? 'விழாக்கள் கிடைக்கவில்லை' : 'No festivals found';
  String get noFestivalsHint => isTamil
      ? 'வேறு பெயர், மாதம் அல்லது வகையை முயற்சிக்கவும்.'
      : 'Try another festival name, month, or category.';
  String get clearSearch => isTamil ? 'தேடலை அழி' : 'Clear Search';
  String get clearAllFilters => isTamil ? 'அனைத்தையும் அழி' : 'Clear All Filters';

  // Calendar
  String get celebrationDates => isTamil ? 'கொண்டாட்டத் தேதிகள்' : 'Celebration Dates';
  String get celebrationDatesSub =>
      isTamil ? 'மாதாந்திர மற்றும் வருடாந்திர தமிழ் விழா நாட்காட்டி' : 'Monthly and yearly Tamil festival calendar';
  String get monthly => isTamil ? 'மாதாந்திரம்' : 'Monthly';
  String get yearly => isTamil ? 'வருடாந்திரம்' : 'Yearly';

  // Planner & Progress
  String get activityPlanner => isTamil ? 'செயல்பாட்டுத் திட்டம்' : 'Activity Planner';
  String get activityPlannerSub => isTamil
      ? 'விழா தயாரிப்புப் பணிகளை உருவாக்கி நிர்வகிக்கவும்.'
      : 'Create, edit, complete, and manage festival preparation tasks.';
  String get overallProgress =>
      isTamil ? 'மொத்தத் தயாரிப்பு முன்னேற்றம்' : 'Overall Preparation Progress';

  // Profile & Settings
  String get culturalProfile => isTamil ? 'கலாச்சார சுயவிவரம்' : 'Cultural Profile';
  String get culturalProfileSub => isTamil
      ? 'உங்கள் விழா முன்னேற்றம் மற்றும் அமைப்புகள்'
      : 'Your Tamil festival progress and notification reminders';
  String get notificationsAndReminders =>
      isTamil ? 'அறிவிப்புகள் & நினைவூட்டல்கள்' : 'Notifications & Reminders';
  String get customReminders => isTamil ? 'தனிப்பயன் நினைவூட்டல்கள்' : 'Custom Reminders';
  String get addReminder => isTamil ? 'நினைவூட்டல் சேர்' : 'Add Reminder';
  String get appSettings => isTamil ? 'பயன்பாட்டு அமைப்புகள்' : 'App Settings';
  String get languageLabel => isTamil ? 'மொழி (Language)' : 'Language';
  String get appearance => isTamil ? 'தோற்றம்' : 'Appearance';
  String get offlineReadyTitle =>
      isTamil ? 'ஆஃப்லைன் அணுகல் தயார்' : 'Offline-First Storage';
  String get offlineReadySub => isTamil
      ? 'விழா தகவல்கள், விருப்பங்கள் & செயல்பாடுகள் இணையம் இன்றி செயல்படும்'
      : 'Festivals, favorites & activities work without internet';
  String get shareFestival => isTamil ? 'விழாவைப் பகிர்' : 'Share festival';

  String categoryLabel(String category) {
    if (!isTamil) return category;
    return switch (category) {
      'All' => 'அனைத்தும்',
      'Harvest' => 'அறுவடை',
      'New Year' => 'புத்தாண்டு',
      'Lights' => 'தீபத் திருநாள்',
      'Devotional' => 'பக்தி',
      'Cultural' => 'கலாச்சாரம்',
      _ => category,
    };
  }
}
