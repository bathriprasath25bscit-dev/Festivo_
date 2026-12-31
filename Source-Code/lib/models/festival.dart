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

  /// Computes the next occurrence on or after [reference] (local date).
  DateTime nextOccurrence(DateTime reference) {
    final today = DateTime(reference.year, reference.month, reference.day);
    final thisYear = DateTime(reference.year, month, day);
    if (!thisYear.isBefore(today)) {
      return thisYear;
    }
    return DateTime(reference.year + 1, month, day);
  }

  /// Number of days remaining from [reference] until the next occurrence.
  int daysUntil(DateTime reference) {
    final today = DateTime(reference.year, reference.month, reference.day);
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
  });

  final String id;
  final String title;

  Map<String, Object?> toMap() => {
        'id': id,
        'title': title,
      };

  factory ChecklistTask.fromMap(Map<String, Object?> map) => ChecklistTask(
        id: map['id']! as String,
        title: map['title']! as String,
      );
}
