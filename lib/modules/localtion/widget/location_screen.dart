import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/localtion/cubit/location_cubit.dart';
import 'package:maezum/modules/localtion/cubit/location_state.dart';
import 'package:maezum/modules/localtion/location_service.dart';

class LocationScreen extends StatelessWidget {
  const LocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LocationCubit(LocationService()),
      child: Scaffold(
        appBar: AppBar(title: const Text("موقعي")),
        body: BlocBuilder<LocationCubit, LocationState>(
          builder: (context, state) {
            if (state is LocationInitial) {
              return Center(
                child: ElevatedButton(
                  onPressed: () {
                    context.read<LocationCubit>().fetchLocation();
                  },
                  child: const Text("تحديد موقعي"),
                ),
              );
            } else if (state is LocationLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is LocationSuccess) {
              return Center(
                child: Text(
                  "Latitude: ${state.position.latitude}, Longitude: ${state.position.longitude}",
                ),
              );
            } else if (state is LocationError) {
              return Center(child: Text("خطأ: ${state.message}"));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
