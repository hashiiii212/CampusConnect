import 'package:campus_connect/data/mock_data.dart';
import 'package:campus_connect/models/event.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MockData.eventsFor', () {
    test('null category returns all events', () {
      expect(MockData.eventsFor(null).length, MockData.events.length);
    });

    test('Academic returns only academic events', () {
      final result = MockData.eventsFor(EventCategory.academic);
      expect(result.length, 2);
      expect(result.every((e) => e.category == EventCategory.academic), isTrue);
    });

    test('Sports and Cultural each return one event', () {
      expect(MockData.eventsFor(EventCategory.sports).length, 1);
      expect(MockData.eventsFor(EventCategory.cultural).length, 1);
    });
  });

  test('first announcement is marked important', () {
    expect(MockData.announcements.first.important, isTrue);
  });
}
