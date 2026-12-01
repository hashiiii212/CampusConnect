import '../models/announcement.dart';
import '../models/event.dart';
import '../models/student.dart';

/// Static demo data. Replace with Firestore / REST repositories later.
class MockData {
  MockData._();

  static const student = Student(
    name: 'Student Name',
    program: 'Computer Science Student',
    regNumber: '24PWBcS1402',
    department: 'Computer Science',
    semester: '5th Semester',
    email: 'student@university.edu',
  );

  static const events = <CampusEvent>[
    CampusEvent(
      title: 'Programming Competition',
      emoji: '💻',
      category: EventCategory.academic,
      dateLabel: 'Apr 25, 2026',
      shortDate: 'Apr 25',
      location: 'Main Hall',
      time: '9:00 AM',
    ),
    CampusEvent(
      title: 'University Sports Gala',
      emoji: '🏆',
      category: EventCategory.sports,
      dateLabel: 'Apr 30, 2026',
      shortDate: 'Apr 30',
      location: 'Sports Complex',
      time: '10:00 AM',
    ),
    CampusEvent(
      title: 'Cultural Festival',
      emoji: '🎉',
      category: EventCategory.cultural,
      dateLabel: 'May 10, 2026',
      shortDate: 'May 10',
      location: 'Campus Square',
      time: '11:00 AM',
    ),
    CampusEvent(
      title: 'Technology Seminar',
      emoji: '🎤',
      category: EventCategory.academic,
      dateLabel: 'May 15, 2026',
      shortDate: 'May 15',
      location: 'Lecture Hall',
      time: '12:00 PM',
    ),
  ];

  static const announcements = <Announcement>[
    Announcement(
      title: 'Midterm Examination Schedule',
      date: 'April 15, 2026',
      emoji: '📄',
      important: true,
    ),
    Announcement(
      title: 'Semester Registration Notice',
      date: 'April 10, 2026',
      emoji: '📘',
    ),
    Announcement(
      title: 'University Holiday Notification',
      date: 'April 5, 2026',
      emoji: '🗓️',
    ),
    Announcement(
      title: 'Library Extended Hours',
      date: 'April 1, 2026',
      emoji: '📚',
    ),
  ];

  /// Returns events for [category]; `null` means "All".
  static List<CampusEvent> eventsFor(EventCategory? category) {
    if (category == null) return events;
    return events.where((e) => e.category == category).toList();
  }
}
