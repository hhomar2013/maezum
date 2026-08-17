import 'dart:ffi';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/cheefCartModel.dart';
import 'package:maezum/modules/Carts/cheefCart/order_create_screen.dart';
import 'package:maezum/modules/bloc/OrderCreateState.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';

class OrderCreateCubit extends Cubit<OrderCreateState> {
  OrderCreateCubit() : super(InitialOrderCreateState());

  static OrderCreateCubit get(context) => BlocProvider.of(context);

  List<CheefCartModel> CartItems = [];

  Future<void> CreateOrder() async {}
}
