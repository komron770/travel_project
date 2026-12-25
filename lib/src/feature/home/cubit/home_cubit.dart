import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_project/src/feature/home/repository/home_repository.dart';

import 'home_state.dart';

const String istanbulImage = 'https://images.unsplash.com/photo-1589561454226-796a8aa89b05?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D';

const String antalyaImage = 'https://plus.unsplash.com/premium_photo-1661962590522-1b700c5bb5e3?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D';

const String dubaiImage = 'https://plus.unsplash.com/premium_photo-1697729914552-368899dc4757?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeLoading()) {
    load();
  }

  Future<void> getItems({bool showLoading = true}) async {
    if (showLoading || (state as HomeSuccessState).items.isEmpty) {
      emit(HomeLoadingState());
    }
    try {
      final list = await HomeRepository.fetchQuotes();
 //     final likedItems = HiveService.getLikes();
    //  emit(HomeSuccessState(list, likedItems: list.map((e) => likedItems.contains(e)).toList()));
      emit(HomeSuccessState(list));
    } catch (e) {
      emit(HomeErrorState());
    }
  }

  Future<void> load() async {
    emit(const HomeLoading());
    emit(
      HomeLoaded(
        banner: (
          badge: 'Hafta taklifi • Talabalar uchun',
          title: 'Toshkent → Istanbul',
          price: '\$340 dan',
          imageUrl: istanbulImage,
        ),
        searchTags: const [
          (label: 'Oxirgi', removable: false),
          (label: 'Istanbul', removable: true),
          (label: 'Antalya tur', removable: true),
        ],
        tabs: const ['Hammasi', 'Aviakompaniya', 'Tur paketlar', 'Arzon'],
        resultCount: '3 ta topildi',
        flights: const [
          (
            chip: 'HY 271 • Aviakompaniya',
            title: 'TAS → IST (Istanbul)',
            subtitle: 'Uzbekistan Airways • Tashkent-4',
            date: '22 Dek • 08:30',
            price: '\$340',
            flightNo: 'HY 271',
            aircraft: 'Boeing 787',
            fromCode: 'TAS',
            fromCity: 'Tashkent',
            depTime: '08:30',
            toCode: 'IST',
            toCity: 'Istanbul',
            arrTime: '11:40',
            airline: 'Uzbekistan Airways',
            baggage: '23 kg + 8 kg qo\'l',
            terminal: 'Tashkent-2',
            dateLong: '22 Dek, 2026',
            imageUrl: istanbulImage,
          ),
          (
            chip: 'O8 318 • Aviakompaniya',
            title: 'TAS → DXB (Dubay)',
            subtitle: 'Centrum Air • Bagaj 20 kg',
            date: '28 Dek • 14:15',
            price: '\$295',
            flightNo: 'O8 318',
            aircraft: 'Airbus A320',
            fromCode: 'TAS',
            fromCity: 'Tashkent',
            depTime: '14:15',
            toCode: 'DXB',
            toCity: 'Dubay',
            arrTime: '18:05',
            airline: 'Centrum Air',
            baggage: '20 kg',
            terminal: 'Tashkent-2',
            dateLong: '28 Dek, 2026',
            imageUrl: dubaiImage,
          ),
        ],
        tours: const [
          (
            chip: 'Tur paket • 7 kun',
            title: 'Antalya All-Inclusive',
            subtitle: 'Sideband Tour • 4★ Mehmonxona • Available',
            date: '25 Dek → 01 Yan',
            price: '\$580',
            imageUrl: antalyaImage,
          ),
        ],
      ),
    );
  }

  void selectTab(int index) {
    final current = state;
    if (current is HomeLoaded) {
      emit(current.copyWith(tabIndex: index));
    }
  }
}
