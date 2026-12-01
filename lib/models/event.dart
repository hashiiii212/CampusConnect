enum EventCategory {
  academic('Academic'),
  sports('Sports'),
  cultural('Cultural');

  const EventCategory(this.label);
  final String label;
}

class CampusEvent {
  const CampusEvent({
    required this.title,
    required this.emoji,
    required this.category,
    required this.dateLabel,
    required this.shortDate,
    required this.location,
    required this.time,
  });

  final String title;
  final String emoji;
  final EventCategory category;

  /// e.g. "Apr 25, 2026"
  final String dateLabel;

  /// e.g. "Apr 25"
  final String shortDate;
  final String location;
  final String time;
}
