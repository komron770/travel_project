import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/const/colors/app_colors.dart';
import '../../../core/types/flight_record.dart';
import '../../../core/widgets/brand_header.dart';
import '../../detail/screen/detail_screen.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/category_tabs.dart';
import '../widgets/home_banner_card.dart';
import '../widgets/home_listing.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/search_tag_chips.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is! HomeLoaded) {
              return const Center(child: CircularProgressIndicator());
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              children: [
                const BrandHeader(badge: 'API-Jonli'),
                const SizedBox(height: 18),
                HomeBannerCard(
                  badge: state.banner.badge,
                  title: state.banner.title,
                  price: state.banner.price,
                  imageUrl: state.banner.imageUrl,
                ),
                const SizedBox(height: 16),
                const HomeSearchBar(),
                const SizedBox(height: 12),
                SearchTagChips(tags: state.searchTags),
                const SizedBox(height: 14),
                CategoryTabs(
                  tabs: state.tabs,
                  selectedIndex: state.tabIndex,
                  onSelected: context.read<HomeCubit>().selectTab,
                ),
                const SizedBox(height: 22),
                HomeListing(
                  flights: state.flights,
                  tours: state.tours,
                  resultCount: state.resultCount,
                  onFlightTap: (flight) => _openDetail(context, flight),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _openDetail(BuildContext context, FlightRecord flight) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DetailScreen(flight: flight)),
    );
  }
}
