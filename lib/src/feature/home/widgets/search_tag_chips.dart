import 'package:flutter/material.dart';

import '../../../core/const/colors/app_colors.dart';

class SearchTagChips extends StatelessWidget {
  final List<({String label, bool removable})> tags;

  const SearchTagChips({super.key, required this.tags});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final tag in tags)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _TagChip(label: tag.label, removable: tag.removable),
            ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final bool removable;

  const _TagChip({required this.label, required this.removable});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(12, 7, removable ? 8 : 12, 7),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
          if (removable) ...[
            const SizedBox(width: 4),
            const Icon(Icons.close, size: 14, color: AppColors.outline),
          ],
        ],
      ),
    );
  }
}
