import 'package:flutter_bloc/flutter_bloc.dart';

import 'ticket_state.dart';

class TicketCubit extends Cubit<TicketState> {
  TicketCubit() : super(const TicketLoading()) {
    load();
  }

  Future<void> load() async {
    emit(const TicketLoading());
    emit(
      const TicketLoaded(
        count: '2 ta',
        tickets: [
          (
            chip: 'HY 271 • PNR: UZ2K4K2',
            title: 'TAS → IST (Istanbul)',
            subtitle: '22 Dek, 2026 • 08:30 • Joy: 12A',
            openLabel: 'Chiptani ochish',
          ),
          (
            chip: 'Tur paket • VOUCHER #408',
            title: 'Antalya 7 kunlik tur',
            subtitle: '25 Dek → 01 Yan • SilkRoad Tour',
            openLabel: 'Vaucherni ochish',
          ),
        ],
        favorites: [
          (route: 'Toshkent → Istanbul', price: '\$340'),
          (route: 'Toshkent → Dubay', price: '\$295'),
        ],
      ),
    );
  }
}
