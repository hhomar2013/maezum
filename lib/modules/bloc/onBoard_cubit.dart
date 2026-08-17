import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';

abstract class onBoardStates {}

class onBoardInitialState extends onBoardStates {}

class AppOneBoardingLoadedState extends onBoardStates {}

class onBoardCubit extends Cubit<onBoardStates> {
  onBoardCubit() : super(onBoardInitialState());
  static onBoardCubit get(context) => BlocProvider.of(context);
  void startObBoarding() {
    CacheHelper.saveData(key: 'onBoarding', value: 'true');
    emit(AppOneBoardingLoadedState());
  }
}
