import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Rounded square tile holding an emoji (announcement icons, etc.).
class FeatureIcon extends StatelessWidget {
  const FeatureIcon({super.key, required this.emoji, this.size = 40});
  final String emoji;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.iconTile,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(emoji, style: const TextStyle(fontSize: 20)),
    );
  }
}
