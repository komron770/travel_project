import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_project/src/feature/detail/cubit/detail_state.dart';

class DetailCubit extends Cubit<DetailState> {
  DetailCubit() : super(DetailLoading());


  static const String quickActionsTitle = 'Tezkor harakatlar (URL Launcher)';
  static const String openMap = 'Xaritada ochish';
  static const String call = "Qo'ng'iroq qilish";
  static const String openSite = "Aviakompaniya saytiga o'tish";
  static const String saveOffline = 'Hive xotirasiga offline saqlash';

  static const String labelDate = 'Sana';
  static const String labelAirline = 'Aviakompaniya';
  static const String labelBaggage = 'Bagaj';
  static const String labelTerminal = 'Terminal';
}
