// ignore: file_names
abstract class HomeStates {}

class HomeInitialState extends HomeStates {}

class HomeAppLoadingState extends HomeStates {}

class HomeAppLoadedState extends HomeStates {}

class HomeAppErrorState extends HomeStates {
  String error;
  HomeAppErrorState(this.error);
}

class SlidersLoading extends HomeStates {}

class SlidersLoaded extends HomeStates {}
