import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Navy highlight card used for announcements.
class PrimaryBanner extends StatelessWidget {
  const PrimaryBanner({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.navy,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(17), child: child),
      ),
    );
  }
}
