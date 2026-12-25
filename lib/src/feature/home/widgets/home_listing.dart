import 'package:flutter/material.dart';
import 'package:travel_project/src/feature/home/cubit/home_cubit.dart';

import '../../../core/types/flight_record.dart';
import '../../../core/widgets/section_header.dart';
import '../cubit/home_state.dart';
import 'flight_card.dart';
import 'tour_card.dart';

/// "Chiptalarim va turlar" bo'limi: reys va tur kartalari navbatma-navbat
/// joylashtiriladi.
class HomeListing extends StatelessWidget {
  const HomeListing({
    super.key,
    required this.flights,
    required this.tours,
    required this.resultCount,
    required this.onFlightTap,
  });

  final List<FlightRecord> flights;
  final List<HomeTour> tours;
  final String resultCount;
  final ValueChanged<FlightRecord> onFlightTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: 'Chiptalarim va turlar', trailing: resultCount),
        const SizedBox(height: 14),
        ..._buildCards(),
      ],
    );
  }

  List<Widget> _buildCards() {
    final cards = <Widget>[];
    final length = flights.length > tours.length ? flights.length : tours.length;

    for (var i = 0; i < length; i++) {
      if (i < flights.length) {
        final flight = flights[i];
        cards.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: FlightCard(
              chip: flight.chip,
              title: flight.title,
              subtitle: flight.subtitle,
              date: flight.date,
              price: flight.price,
              onTap: () => onFlightTap(flight),
            ),
          ),
        );
      }
      if (i < tours.length) {
        final tour = tours[i];
        cards.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: TourCard(
              chip: tour.chip,
              title: tour.title,
              subtitle: tour.subtitle,
              date: tour.date,
              price: tour.price,
              imageUrl: antalyaImage,
            ),
          ),
        );
      }
    }
    return cards;
  }
}
