import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/const/colors/app_colors.dart';
import '../../../core/widgets/brand_header.dart';
import '../../../core/widgets/section_header.dart';
import '../cubit/ticket_cubit.dart';
import '../cubit/ticket_state.dart';
import '../widgets/favorite_route_row.dart';
import '../widgets/ticket_card.dart';

class TicketScreen extends StatelessWidget {
  const TicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<TicketCubit, TicketState>(
          builder: (context, state) {
            if (state is! TicketLoaded) {
              return const Center(child: CircularProgressIndicator());
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              children: [
                const BrandHeader(
                  badge: 'Hive • Offline',
                  badgeIcon: Icons.storage,
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        'Mening chiptalarim',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    _CountChip(count: state.count),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Internetiz uzilsa ham chiptalar ishlaadi',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 20),
                for (final ticket in state.tickets)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: TicketCard(
                      chip: ticket.chip,
                      title: ticket.title,
                      subtitle: ticket.subtitle,
                      openLabel: ticket.openLabel,
                    ),
                  ),
                const SizedBox(height: 14),
                const SectionHeader(title: "Yoqtirilgan yo'nalishlar"),
                const SizedBox(height: 6),
                for (final favorite in state.favorites)
                  FavoriteRouteRow(route: favorite.route, price: favorite.price),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CountChip extends StatelessWidget {
  final String count;

  const _CountChip({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Text(
        count,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
