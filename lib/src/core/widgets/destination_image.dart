import 'package:flutter/material.dart';

import '../const/colors/app_colors.dart';

/// Rasmni fallback (gradient) bilan ko'rsatuvchi umumiy widget.
class DestinationImage extends StatelessWidget {
  final String imageUrl;
  final double borderRadius;

  const DestinationImage({
    super.key,
    required this.imageUrl,
    this.borderRadius = 0,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, _, _) => const _ImageFallback(),
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primaryContainer],
        ),
      ),
      child: Center(
        child: Icon(Icons.image_outlined, color: Colors.white54, size: 30),
      ),
    );
  }
}
