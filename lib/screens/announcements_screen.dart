import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/announcement.dart';
import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/feature_icon.dart';
import '../widgets/primary_banner.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Announcements', style: AppText.h2()),
              const Icon(Icons.notifications_none_rounded,
                  color: AppColors.blue, size: 24),
            ],
          ),
          const SizedBox(height: 20),
          PrimaryBanner(
            child: Row(
              children: [
                const Text('📣', style: TextStyle(fontSize: 25)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Stay Updated!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'The latest university updates and notices, all in one place.',
                        style: TextStyle(
                          color: Colors.white.withAlpha(209),
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 17),
          for (final a in MockData.announcements)
            Padding(
              padding: const EdgeInsets.only(bottom: 11),
              child: _NoticeCard(announcement: a),
            ),
          const SizedBox(height: 9),
          Text(
            'You are all caught up.',
            textAlign: TextAlign.center,
            style: AppText.small(),
          ),
        ],
      ),
    );
  }
}

class _NoticeCard extends StatelessWidget {
  const _NoticeCard({required this.announcement});
  final Announcement announcement;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FeatureIcon(emoji: announcement.emoji),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (announcement.important)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.tagBg,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'IMPORTANT',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: AppColors.tagText,
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Text(
                    announcement.title,
                    style: AppText.h3(size: 13).copyWith(height: 1.4),
                  ),
                ),
                Text(announcement.date, style: AppText.small()),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: Icon(Icons.chevron_right_rounded, color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}
