/// Represents a Tamil festival with its cultural context and planning guide.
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
    required this.shortDescription,
    required this.significance,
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
  final String shortDescription;
  final String significance;
  final List<String> traditions;
  final List<String> guideSteps;
  final List<ChecklistTask> checklist;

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
}

/// A single actionable planning task for a festival.
class ChecklistTask {
  const ChecklistTask({
    required this.id,
    required this.title,
  });

  final String id;
  final String title;
}
