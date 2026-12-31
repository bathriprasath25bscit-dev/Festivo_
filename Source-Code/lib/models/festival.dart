/// Represents a Tamil festival with its cultural context and planning guide.
class Festival {
  const Festival({
    required this.id,
    required this.name,
    required this.tamilName,
    required this.dateLabel,
    required this.tamilMonth,
    required this.category,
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
  final String shortDescription;
  final String significance;
  final List<String> traditions;
  final List<String> guideSteps;
  final List<ChecklistTask> checklist;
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
