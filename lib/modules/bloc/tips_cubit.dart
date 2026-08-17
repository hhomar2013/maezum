import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';

abstract class TipsState {}

class TipsInitial extends TipsState {}

class TipsUpdated extends TipsState {}

class TipsCubit extends Cubit<TipsState> {
  TipsCubit() : super(TipsInitial());

  static TipsCubit get(context) => BlocProvider.of(context);

  // ================= Cache Logic =================

  List<String> getSeenTips() {
    final data = CacheHelper.getData2(key: 'seen_tips');

    if (data == 'false' || data.isEmpty) return [];

    final List decoded = jsonDecode(data);
    return decoded.map((e) => e.toString()).toList();
  }

  bool isTipSeen(int tipId) {
    return getSeenTips().contains(tipId.toString());
  }

  void markTipAsSeen(int tipId) {
    final seenTips = getSeenTips();

    if (!seenTips.contains(tipId.toString())) {
      seenTips.add(tipId.toString());

      CacheHelper.saveData(key: 'seen_tips', value: jsonEncode(seenTips));

      emit(TipsUpdated()); // 🔥 تحديث فوري
    }
  }

  List<dynamic> sortTips(List<dynamic> tips) {
    final sorted = [...tips];
    sorted.sort((a, b) {
      final aSeen = isTipSeen(a['id']);
      final bSeen = isTipSeen(b['id']);

      if (aSeen == bSeen) return 0;
      if (aSeen) return 1;
      return -1;
    });
    return sorted;
  }
}
