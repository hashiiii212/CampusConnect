class Announcement {
  const Announcement({
    required this.title,
    required this.date,
    required this.emoji,
    this.important = false,
  });

  final String title;
  final String date;
  final String emoji;
  final bool important;
}
