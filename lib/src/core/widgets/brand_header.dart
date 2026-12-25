import 'package:flutter/material.dart';

import '../const/colors/app_colors.dart';

class BrandHeader extends StatelessWidget {
  final String badge;
  final IconData badgeIcon;
  final Color brandColor;

  const BrandHeader({
    super.key,
    required this.badge,
    this.badgeIcon = Icons.bolt,
    this.brandColor = AppColors.brandBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: brandColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.flight, color: Colors.white, size: 19),
        ),
        const SizedBox(width: 8),
        const Text(
          'TripPass',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(badgeIcon, size: 13, color: AppColors.outline),
              const SizedBox(width: 4),
              Text(
                badge,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.outline,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
