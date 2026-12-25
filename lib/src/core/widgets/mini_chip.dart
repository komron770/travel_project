import 'package:flutter/material.dart';

import '../const/colors/app_colors.dart';

class MiniChip extends StatelessWidget {
  final String label;
  final Color? background;
  final Color? textColor;

  const MiniChip({
    super.key,
    required this.label,
    this.background,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: background ?? AppColors.chipBackground,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: textColor ?? AppColors.textPrimary,
        ),
      ),
    );
  }
}
