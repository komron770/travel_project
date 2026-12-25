import 'package:flutter/material.dart';

import '../../../core/const/colors/app_colors.dart';

class SavedFileRow extends StatelessWidget {
  final String name;
  final String meta;
  final String type;

  const SavedFileRow({
    super.key,
    required this.name,
    required this.meta,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final isPdf = type == 'pdf';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Icon(
              isPdf ? Icons.picture_as_pdf : Icons.image_outlined,
              size: 19,
              color: isPdf ? AppColors.error : AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(meta, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.cloud_done_outlined,
            size: 20,
            color: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
