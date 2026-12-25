import 'package:flutter/material.dart';
import 'package:travel_project/src/feature/detail/cubit/detail_cubit.dart';

import '../../../core/const/colors/app_colors.dart';
import '../../../core/types/flight_record.dart';
import '../../../core/widgets/mini_chip.dart';
import '../repository/detail_repository.dart';

class RouteSummaryCard extends StatelessWidget {
  final FlightRecord flight;

  const RouteSummaryCard({super.key, required this.flight});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.tintGreen,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              MiniChip(
                label: '${flight.flightNo} • ${flight.aircraft}',
                background: AppColors.surfaceContainerLowest,
                textColor: AppColors.primary,
              ),
              const Spacer(),
              Text(
                flight.price,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _Endpoint(
                code: flight.fromCode,
                city: flight.fromCity,
                time: flight.depTime,
                crossAxisAlignment: CrossAxisAlignment.start,
              ),
              const Expanded(child: _RouteLine()),
              _Endpoint(
                code: flight.toCode,
                city: flight.toCity,
                time: flight.arrTime,
                crossAxisAlignment: CrossAxisAlignment.end,
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(height: 1, color: Colors.white),
          ),
          Row(
            children: [
              Expanded(
                child: _InfoItem(
                  label: DetailCubit.labelDate,
                  value: flight.dateLong,
                ),
              ),
              Expanded(
                child: _InfoItem(
                  label: DetailCubit.labelAirline,
                  value: flight.airline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _InfoItem(
                  label: DetailCubit.labelBaggage,
                  value: flight.baggage,
                ),
              ),
              Expanded(
                child: _InfoItem(
                  label: DetailCubit.labelTerminal,
                  value: flight.terminal,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Endpoint extends StatelessWidget {
  final String code;
  final String city;
  final String time;
  final CrossAxisAlignment crossAxisAlignment;

  const _Endpoint({
    required this.code,
    required this.city,
    required this.time,
    required this.crossAxisAlignment,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Text(
          code,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          city,
          style: const TextStyle(fontSize: 11, color: AppColors.outline),
        ),
        const SizedBox(height: 2),
        Text(
          time,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}

class _RouteLine extends StatelessWidget {
  const _RouteLine();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const Expanded(
            child: Divider(height: 1, color: AppColors.outlineVariant),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.flight, size: 18, color: AppColors.primary),
          const SizedBox(width: 8),
          const Expanded(
            child: Divider(height: 1, color: AppColors.outlineVariant),
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String label;
  final String value;

  const _InfoItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppColors.outline),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
