import 'package:flutter/material.dart';
import '../models/event.dart';
import '../theme/app_theme.dart';
import 'app_card.dart';

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event, this.compact = false});

  final CampusEvent event;

  /// Compact (Home) shows "Apr 25 · 9:00 AM" + location.
  /// Full (Events) shows date, location and time on separate rows.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(11),
      child: Row(
        children: [
          Container(
            width: 82,
            height: 88,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFDCE9FC), Color(0xFFAFC9EF)],
              ),
            ),
            child: Text(event.emoji, style: const TextStyle(fontSize: 32)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: AppText.h3(size: 14).copyWith(height: 1.35),
                ),
                const SizedBox(height: 2),
                if (compact) ...[
                  _Meta(
                    icon: Icons.schedule_rounded,
                    text: '${event.shortDate} · ${event.time}',
                  ),
                  _Meta(icon: Icons.location_on_outlined, text: event.location),
                ] else ...[
                  _Meta(
                    icon: Icons.calendar_today_outlined,
                    text: event.dateLabel,
                  ),
                  _Meta(icon: Icons.location_on_outlined, text: event.location),
                  _Meta(icon: Icons.schedule_rounded, text: event.time),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Row(
        children: [
          Icon(icon, size: 13, color: const Color(0xFF6F7F96)),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.small(color: const Color(0xFF6F7F96), size: 11),
            ),
          ),
        ],
      ),
    );
  }
}
