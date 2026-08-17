import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/layouts/app_screen.dart';
import 'package:maezum/models/UserModel.dart';
import 'package:maezum/modules/auth/login_screen.dart';
import 'package:maezum/modules/bloc/auth_cubit.dart';
import 'package:maezum/modules/bloc/auth_state.dart';
import 'package:maezum/modules/home/widgets/my_app.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:toastification/toastification.dart';

abstract class CustomerState {}

class CustomerInitial extends CustomerState {}

class CustomerLoading extends CustomerState {}

class CustomerLoaded extends CustomerState {
  final CustomerModel customer;

  CustomerLoaded(this.customer);
}

class CustomerError extends CustomerState {
  final String message;

  CustomerError(this.message);
}

class logoutLoadingState extends CustomerState {}

class logoutLoadedState extends CustomerState {}

class CustomerCubit extends Cubit<CustomerState> {
  CustomerCubit() : super(CustomerInitial());

  static CustomerCubit get(context) => BlocProvider.of(context);

  Future<void> getCustomerData() async {
    emit(CustomerLoading());

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await DioHelper.getData2(
        url: "/customer/show",
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Accept': 'application/json',
          },
        ),
      );

      final customerJson = response.data['customer'];
      CustomerModel customer = CustomerModel.fromJson(customerJson);
      emit(CustomerLoaded(customer));
    } catch (e) {
      emit(CustomerError("فشل في جلب بيانات العميل"));
    }
  }

  Future<void> logout(BuildContext context) async {
    emit(logoutLoadingState());
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    await DioHelper.postData(
      url: "/customer/logout",
      data: {},
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ),
    ).then((value) {
      emit(logoutLoadedState());

      AuthCubit.get(context).emit(AuthInitialState());
      CustomerCubit.get(context).emit(CustomerInitial());
      prefs.remove('token');
      print("Logout ${value}");
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) =>
              BlocProvider(create: (_) => AuthCubit(), child: LoginScreen()),
        ),
        (route) => false,
      );

      toastification.show(
        context: context, // optional if you use ToastificationWrapper
        title: Text("${value.data['message']}"),
        autoCloseDuration: const Duration(seconds: 5),
      );
    });
  }
}
