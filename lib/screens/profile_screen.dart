import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../utils/snack.dart';
import '../widgets/app_card.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _signOut(BuildContext context) async {
    await AuthService.instance.signOut();
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = MockData.student;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Profile', style: AppText.h2()),
              IconButton(
                icon: const Icon(Icons.settings_outlined,
                    color: AppColors.blue, size: 22),
                onPressed: () => showToast(
                  context,
                  'Settings will be available in a future update.',
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 8, 0, 20),
            child: Column(
              children: [
                Container(
                  width: 92,
                  height: 92,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDCE9FC),
                    shape: BoxShape.circle,
                  ),
                  child: const Text('👨🏻‍🎓', style: TextStyle(fontSize: 43)),
                ),
                const SizedBox(height: 12),
                Text(s.name, style: AppText.h2(size: 20)),
                const SizedBox(height: 6),
                Text(s.program, style: AppText.small()),
              ],
            ),
          ),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            child: Column(
              children: [
                _InfoRow(Icons.badge_outlined, 'Reg. Number', s.regNumber),
                _InfoRow(Icons.apartment_rounded, 'Department', s.department),
                _InfoRow(Icons.calendar_view_week_rounded, 'Semester', s.semester),
                _InfoRow(Icons.mail_outline_rounded, 'Email', s.email,
                    small: true, last: true),
              ],
            ),
          ),
          const SizedBox(height: 14),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Column(
              children: [
                _MenuRow(
                  Icons.settings_outlined,
                  'Settings',
                  () => showToast(context, 'Settings will be available in a future update.'),
                ),
                _MenuRow(
                  Icons.help_outline_rounded,
                  'Help & Support',
                  () => showToast(context, 'Help & Support is coming soon.'),
                ),
                _MenuRow(
                  Icons.info_outline_rounded,
                  'About App',
                  () => showAboutDialog(
                    context: context,
                    applicationName: 'CampusConnect',
                    applicationVersion: '1.0.0',
                    applicationLegalese: 'Your Campus. Your Community. One App.',
                  ),
                  last: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: () => _signOut(context),
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: const Text('Sign Out'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.danger,
              side: const BorderSide(color: AppColors.dangerLine),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'CampusConnect · Version 1.0',
            textAlign: TextAlign.center,
            style: AppText.small(),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.icon, this.label, this.value,
      {this.small = false, this.last = false});

  final IconData icon;
  final String label;
  final String value;
  final bool small;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        border: last
            ? null
            : const Border(bottom: BorderSide(color: AppColors.divider)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 17, color: AppColors.muted),
          const SizedBox(width: 12),
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, color: Color(0xFF75849A)),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: small ? 10 : 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow(this.icon, this.label, this.onTap, {this.last = false});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 2),
        decoration: BoxDecoration(
          border: last
              ? null
              : const Border(bottom: BorderSide(color: AppColors.divider)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: AppColors.navy),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}
