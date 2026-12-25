import 'package:flutter/material.dart';
import 'package:travel_project/src/feature/detail/cubit/detail_cubit.dart';
import 'package:travel_project/src/feature/home/cubit/home_cubit.dart';

import '../../../core/const/colors/app_colors.dart';
import '../../../core/types/flight_record.dart';
import '../../../core/widgets/destination_image.dart';
import '../../../core/widgets/section_header.dart';
import '../repository/detail_repository.dart';
import '../widgets/detail_quick_actions.dart';
import '../widgets/detail_top_bar.dart';
import '../widgets/route_summary_card.dart';

class DetailScreen extends StatelessWidget {
  final FlightRecord flight;

  const DetailScreen({super.key, required this.flight});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const DetailTopBar(title: 'Marshrut tafsiloti'),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 150,
                      child: Image.network(antalyaImage), 
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RouteSummaryCard(flight: flight),
                          const SizedBox(height: 24),
                          const SectionHeader(
                            title: DetailCubit.quickActionsTitle,
                          ),
                          const SizedBox(height: 14),
                          const DetailQuickActions(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
