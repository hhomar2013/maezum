// lib/location/cubit/location_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import '../location_service.dart';
import 'location_state.dart';

class LocationCubit extends Cubit<LocationState> {
  final LocationService _locationService;

  LocationCubit(this._locationService) : super(LocationInitial());

  Future<void> fetchLocation() async {
    emit(LocationLoading());
    try {
      Position position = await _locationService.getCurrentLocation();
      emit(LocationSuccess(position));
    } catch (e) {
      emit(LocationError(e.toString()));
    }
  }
}
