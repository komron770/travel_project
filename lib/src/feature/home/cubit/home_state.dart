import '../../../core/types/flight_record.dart';

/// Bosh sahifa banneri uchun record turi.
typedef HomeBanner = ({String badge, String title, String price, String imageUrl});

/// Qidiruv tegi uchun record turi.
typedef HomeSearchTag = ({String label, bool removable});

/// Tur paket uchun record turi.
typedef HomeTour = ({
  String chip,
  String title,
  String subtitle,
  String date,
  String price,
  String imageUrl,
});

sealed class HomeState {
  const HomeState();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  const HomeLoaded({
    required this.banner,
    required this.searchTags,
    required this.tabs,
    required this.resultCount,
    required this.flights,
    required this.tours,
    this.tabIndex = 0,
  });

  final HomeBanner banner;
  final List<HomeSearchTag> searchTags;
  final List<String> tabs;
  final String resultCount;
  final List<FlightRecord> flights;
  final List<HomeTour> tours;
  final int tabIndex;

  HomeLoaded copyWith({int? tabIndex}) {
    return HomeLoaded(
      banner: banner,
      searchTags: searchTags,
      tabs: tabs,
      resultCount: resultCount,
      flights: flights,
      tours: tours,
      tabIndex: tabIndex ?? this.tabIndex,
    );
  }
}



  class HomeSuccessState extends HomeState{
  final List<dynamic> items;
  final List<bool> likedItems;
  HomeSuccessState(this.items,{ this.likedItems = const []});
}

class HomeLoadingState extends HomeState{}

class HomeErrorState extends HomeState{}
