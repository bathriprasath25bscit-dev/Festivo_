import '../core/utils/validators.dart';

/// Lifecycle status of a festival relative to a reference date in the current year.
enum FestivalStatus {
  ongoing,
  upcoming,
  completed,
}

/// Structured categories for Tamil festivals.
enum FestivalCategory {
  harvest('Harvest', 'அறுவடை'),
  newYear('New Year', 'புத்தாண்டு'),
  lights('Lights', 'தீபத் திருநாள்'),
  devotional('Devotional', 'பக்தி'),
  cultural('Cultural', 'கலாச்சாரம்');

  const FestivalCategory(this.label, this.tamilLabel);

  final String label;
  final String tamilLabel;

  static FestivalCategory fromLabel(String label) {
    return FestivalCategory.values.firstWhere(
      (c) => c.label.toLowerCase() == label.trim().toLowerCase(),
      orElse: () => FestivalCategory.cultural,
    );
  }
}

/// Represents a Tamil festival with its history, significance, foods, rituals, and guide.
class Festival {
  const Festival({
    required this.id,
    required this.name,
    required this.tamilName,
    required this.dateLabel,
    required this.tamilMonth,
    required this.category,
    required this.month,
    required this.day,
    this.durationDays = 1,
    this.region = 'Tamil Nadu & Global Diaspora',
    required this.shortDescription,
    this.history = '',
    required this.significance,
    this.traditionalFoods = const [],
    this.rituals = const [],
    required this.traditions,
    required this.guideSteps,
    required this.checklist,
  });

  final String id;
  final String name;
  final String tamilName;
  final String dateLabel;
  final String tamilMonth;
  final String category;
  final int month;
  final int day;
  final int durationDays;
  final String region;
  final String shortDescription;
  final String history;
  final String significance;
  final List<String> traditionalFoods;
  final List<String> rituals;
  final List<String> traditions;
  final List<String> guideSteps;
  final List<ChecklistTask> checklist;

  FestivalCategory get categoryType => FestivalCategory.fromLabel(category);

  String get imageAsset => switch (categoryType) {
        FestivalCategory.harvest => 'assets/images/harvest.png',
        FestivalCategory.newYear => 'assets/images/new_year.png',
        FestivalCategory.lights => 'assets/images/lights.png',
        FestivalCategory.devotional => 'assets/images/devotional.png',
        FestivalCategory.cultural => 'assets/images/cultural.png',
      };

  /// Configured start date for [year], safely clamped if needed.
  DateTime occurrenceForYear(int year) =>
      FestivoValidators.clampFestivalDate(year, month, day);

  /// Configured inclusive end date for [year] accounting for [durationDays].
  DateTime endDateForYear(int year) {
    final start = occurrenceForYear(year);
    final safeDuration = durationDays < 1 ? 1 : durationDays;
    return start.add(Duration(days: safeDuration - 1));
  }

  /// Returns whether this festival is currently taking place on [reference].
  bool isOngoingOn(DateTime reference) {
    final today = DateTime(reference.year, reference.month, reference.day);
    final start = occurrenceForYear(reference.year);
    final end = endDateForYear(reference.year);
    return !today.isBefore(start) && !today.isAfter(end);
  }

  /// Returns whether this festival has already concluded in [reference]'s year.
  bool isCompletedInYear(DateTime reference) {
    final today = DateTime(reference.year, reference.month, reference.day);
    return today.isAfter(endDateForYear(reference.year));
  }

  /// Returns [FestivalStatus] for [reference] within [reference.year].
  FestivalStatus statusOn(DateTime reference) {
    if (isOngoingOn(reference)) return FestivalStatus.ongoing;
    if (isCompletedInYear(reference)) return FestivalStatus.completed;
    return FestivalStatus.upcoming;
  }

  /// Computes the next occurrence on or after [reference] (local date).
  DateTime nextOccurrence(DateTime reference) {
    final today = DateTime(reference.year, reference.month, reference.day);
    final thisYear = occurrenceForYear(reference.year);
    if (!thisYear.isBefore(today) || isOngoingOn(today)) {
      return thisYear;
    }
    return occurrenceForYear(reference.year + 1);
  }

  /// Number of days remaining from [reference] until the next occurrence (0 if ongoing/today).
  int daysUntil(DateTime reference) {
    final today = DateTime(reference.year, reference.month, reference.day);
    if (isOngoingOn(today)) return 0;
    return nextOccurrence(today).difference(today).inDays;
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'tamilName': tamilName,
        'dateLabel': dateLabel,
        'tamilMonth': tamilMonth,
        'category': category,
        'month': month,
        'day': day,
        'durationDays': durationDays,
        'region': region,
        'shortDescription': shortDescription,
        'history': history,
        'significance': significance,
        'traditionalFoods': traditionalFoods,
        'rituals': rituals,
        'traditions': traditions,
        'guideSteps': guideSteps,
        'checklist': checklist.map((t) => t.toMap()).toList(),
      };

  factory Festival.fromMap(Map<String, Object?> map) {
    final rawChecklist = (map['checklist'] as List<dynamic>? ?? const []);
    return Festival(
      id: map['id']! as String,
      name: map['name']! as String,
      tamilName: map['tamilName']! as String,
      dateLabel: map['dateLabel']! as String,
      tamilMonth: map['tamilMonth']! as String,
      category: map['category']! as String,
      month: map['month']! as int,
      day: map['day']! as int,
      durationDays: (map['durationDays'] as int?) ?? 1,
      region: (map['region'] as String?) ?? 'Tamil Nadu & Global Diaspora',
      shortDescription: map['shortDescription']! as String,
      history: (map['history'] as String?) ?? '',
      significance: map['significance']! as String,
      traditionalFoods: List<String>.from(map['traditionalFoods'] as List<dynamic>? ?? const []),
      rituals: List<String>.from(map['rituals'] as List<dynamic>? ?? const []),
      traditions: List<String>.from(map['traditions']! as List<dynamic>),
      guideSteps: List<String>.from(map['guideSteps']! as List<dynamic>),
      checklist: rawChecklist
          .map((e) => ChecklistTask.fromMap(Map<String, Object?>.from(e as Map)))
          .toList(),
    );
  }
}

/// A single actionable planning task for a festival.
class ChecklistTask {
  const ChecklistTask({
    required this.id,
    required this.title,
    this.isCustom = false,
  });

  final String id;
  final String title;
  final bool isCustom;

  ChecklistTask copyWith({String? id, String? title, bool? isCustom}) {
    return ChecklistTask(
      id: id ?? this.id,
      title: title ?? this.title,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'title': title,
        'isCustom': isCustom,
      };

  factory ChecklistTask.fromMap(Map<String, Object?> map) => ChecklistTask(
        id: (map['id'] as String?) ?? '',
        title: (map['title'] as String?) ?? '',
        isCustom: (map['isCustom'] as bool?) ?? false,
      );
}
