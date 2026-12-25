import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/const/colors/app_colors.dart';
import '../../../core/widgets/brand_header.dart';
import '../../../core/widgets/section_header.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import '../widgets/profile_card.dart';
import '../widgets/profile_stat_cards.dart';
import '../widgets/support_link_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is! ProfileLoaded) {
              return const Center(child: CircularProgressIndicator());
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              children: [
                const BrandHeader(
                  badge: '24/7 Yordam',
                  badgeIcon: Icons.support_agent,
                ),
                const SizedBox(height: 20),
                ProfileCard(
                  name: state.user.name,
                  phone: state.user.phone,
                  location: state.user.location,
                  avatarUrl: state.avatarUrl,
                ),
                const SizedBox(height: 14),
                ProfileStatCards(stats: state.stats),
                const SizedBox(height: 24),
                SectionHeader(title: state.supportTitle),
                const SizedBox(height: 6),
                for (final item in state.support)
                  SupportLinkItem(icon: item.icon, title: item.title),
              ],
            );
          },
        ),
      ),
    );
  }
}
