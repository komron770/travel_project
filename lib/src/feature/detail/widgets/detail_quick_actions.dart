import 'package:flutter/material.dart';
import 'package:travel_project/src/feature/detail/cubit/detail_cubit.dart';

import '../../../core/const/colors/app_colors.dart';
import '../repository/detail_repository.dart';

class DetailQuickActions extends StatelessWidget {
  const DetailQuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _FilledAction(
                icon: Icons.map_outlined,
                label: DetailCubit.openMap,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _OutlineAction(
                icon: Icons.call_outlined,
                label: DetailCubit.call,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _OutlineAction(
          icon: Icons.language,
          label: DetailCubit.openSite,
          trailing: Icons.open_in_new,
        ),
        const SizedBox(height: 12),
        _FilledAction(
          icon: Icons.save_alt,
          label: DetailCubit.saveOffline,
        ),
      ],
    );
  }
}

class _FilledAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FilledAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: FilledButton.icon(
        onPressed: () {},
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: Icon(icon, size: 18),
        label: Text(
          label,
          style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _OutlineAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final IconData? trailing;

  const _OutlineAction({required this.icon, required this.label, this.trailing});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          side: const BorderSide(color: AppColors.outlineVariant),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: AppColors.primary),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 6),
              Icon(trailing, size: 15, color: AppColors.outline),
            ],
          ],
        ),
      ),
    );
  }
}
