import 'package:flutter/material.dart';

import '../../../core/const/colors/app_colors.dart';
import '../../../core/widgets/destination_image.dart';
import '../../../core/widgets/mini_chip.dart';

class TourCard extends StatelessWidget {
  final String chip;
  final String title;
  final String subtitle;
  final String date;
  final String price;
  final String imageUrl;
  final VoidCallback? onTap;

  const TourCard({
    super.key,
    required this.chip,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.price,
    required this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.05),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 120,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    DestinationImage(imageUrl: imageUrl),
                    Positioned(
                      left: 12,
                      bottom: 12,
                      child: MiniChip(
                        label: chip,
                        background: AppColors.tintGreen,
                        textColor: AppColors.primary,
                      ),
                    ),
                    const Positioned(
                      right: 12,
                      bottom: 12,
                      child: Icon(
                        Icons.favorite_border,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 3),
                    Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child:
                          Divider(height: 1, color: AppColors.surfaceContainer),
                    ),
                    Row(
                      children: [
                        Text(
                          date,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.outline,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          price,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
