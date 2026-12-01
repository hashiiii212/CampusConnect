import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../utils/snack.dart';
import '../widgets/app_card.dart';
import '../widgets/event_card.dart';
import '../widgets/primary_banner.dart';
import '../widgets/section_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});

  /// Switches the bottom-nav tab: 0 Home, 1 Events, 2 Updates, 3 Profile.
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Welcome back,', style: AppText.small()),
                  const SizedBox(height: 5),
                  Text('Student!', style: AppText.h2()),
                ],
              ),
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFDCE9FC),
                  shape: BoxShape.circle,
                ),
                child: const Text('👤', style: TextStyle(fontSize: 19)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          PrimaryBanner(
            onTap: () => onNavigate(2),
            child: Row(
              children: [
                const Text('📣', style: TextStyle(fontSize: 25)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'LATEST ANNOUNCEMENT',
                        style: TextStyle(
                          color: Colors.white.withAlpha(204),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Midterm examination schedule is available.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          height: 1.45,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: Colors.white),
              ],
            ),
          ),
          SectionHeader(
            title: 'Upcoming Events',
            actionLabel: 'See all →',
            onAction: () => onNavigate(1),
          ),
          EventCard(event: MockData.events.first, compact: true),
          const SectionHeader(title: 'Quick Access'),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.9,
            children: [
              _QuickItem('📅', 'Events', () => onNavigate(1)),
              _QuickItem('📢', 'Announcements', () => onNavigate(2)),
              _QuickItem(
                '📚',
                'Courses',
                () => showToast(
                  context,
                  'Courses section is planned for a future update.',
                ),
              ),
              _QuickItem(
                '👥',
                'Community',
                () => showToast(
                  context,
                  'Community section is planned for a future update.',
                ),
              ),
            ],
          ),
          const SectionHeader(title: 'Campus tip'),
          AppCard(
            child: Text(
              'Check announcements regularly to stay updated about academic '
              'deadlines and university activities.',
              style: AppText.small().copyWith(height: 1.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickItem extends StatelessWidget {
  const _QuickItem(this.emoji, this.label, this.onTap);
  final String emoji;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.quickTile,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.quickTileLine),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 22)),
              const SizedBox(height: 7),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.navy,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
