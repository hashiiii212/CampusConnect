import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/event.dart';
import '../theme/app_theme.dart';
import '../utils/snack.dart';
import '../widgets/app_card.dart';
import '../widgets/event_card.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  /// `null` = "All".
  EventCategory? _selected;

  @override
  Widget build(BuildContext context) {
    final events = MockData.eventsFor(_selected);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Events', style: AppText.h2()),
              TextButton.icon(
                onPressed: () =>
                    showToast(context, 'Search will be added in a future version.'),
                icon: const Icon(Icons.search_rounded, size: 16),
                label: const Text(
                  'Search',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
                style: TextButton.styleFrom(foregroundColor: AppColors.blue),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FilterChip(
                  label: 'All',
                  active: _selected == null,
                  onTap: () => setState(() => _selected = null),
                ),
                for (final c in EventCategory.values) ...[
                  const SizedBox(width: 7),
                  _FilterChip(
                    label: c.label,
                    active: _selected == c,
                    onTap: () => setState(() => _selected = c),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 15),
          for (final e in events)
            Padding(
              padding: const EdgeInsets.only(bottom: 11),
              child: EventCard(event: e),
            ),
          const SizedBox(height: 7),
          AppCard(
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Stay involved',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Explore academic, sports and cultural activities happening '
                    'around campus.',
                    style: AppText.small().copyWith(height: 1.6),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? AppColors.navy : Colors.white,
      shape: StadiumBorder(
        side: BorderSide(color: active ? AppColors.navy : AppColors.line),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: active ? Colors.white : const Color(0xFF65758B),
            ),
          ),
        ),
      ),
    );
  }
}
