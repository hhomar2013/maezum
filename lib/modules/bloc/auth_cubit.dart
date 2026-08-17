import 'dart:ffi';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/auth/login_screen.dart';
import 'package:maezum/modules/bloc/auth_state.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/home/widgets/my_app.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';

import '../../layouts/app_screen.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());

  static AuthCubit get(context) => BlocProvider.of(context);

  int? userId;

  // Future<void> Login(
  //   String email,
  //   String password,
  //   BuildContext context,
  // ) async {
  //   emit(AuthLoadingState());
  //   final response =
  //       DioHelper.postData(
  //             url: "/customer/login",
  //             data: {"email": email, "password": password},
  //           )
  //           .then((value) {
  //             emit(AuthSuccessState());
  //             final check = value.data['token'];
  //             token = value.data['token'];
  //             userId = value.data['customer']['id'];
  //             print("UserId : ${userId}");
  //             CacheHelper.saveData(key: "token", value: token);
  //             CacheHelper.saveInt(key: "userId", value: userId!);
  //             final appCubit = context.read<AppCubit>();
  //             Navigator.pushAndRemoveUntil(
  //               context,
  //               MaterialPageRoute(builder: (context) => const myAppScreen()),
  //               (route) => false,
  //             );
  //           })
  //           .catchError((onError) {
  //             print("Auth Error : ${onError.toString()}");
  //             emit(AuthErrorState(onError.toString()));
  //             toastification.show(
  //               context: context,
  //               title: Text("خطأ في تسجيل الدخول"),
  //               autoCloseDuration: const Duration(seconds: 5),
  //               icon: Icon(Icons.close, color: Colors.red),
  //             );
  //           });
  // } // login API

  Future<void> Login(
    String email,
    String password,
    BuildContext context,
  ) async {
    emit(AuthLoadingState());

    try {
      String? fcmToken = CacheHelper.getData2(key: 'fcm_token');
      try {} catch (e) {
        print("Firebase Token Error: $e");
      }

      final value = await DioHelper.postData(
        url: "/customer/login",
        data: {
          "email": email,
          "password": password,
          "fcm_token": fcmToken.toString(),
        },
      );

      // 3. معالجة النجاح (نفس الكود الخاص بك)
      emit(AuthSuccessState());

      token = value.data['token'];
      userId = value.data['customer']['id'];

      print("UserId : ${userId}");
      print("FCM Token Sent: $fcmToken");

      CacheHelper.saveData(key: "token", value: token);
      CacheHelper.saveInt(key: "userId", value: userId!);

      final appCubit = context.read<AppCubit>();
      // appCubit.loadAppData();

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const myAppScreen()),
        (route) => false,
      );
    } catch (onError) {
      // 4. معالجة الخطأ
      print("Auth Error : ${onError.toString()}");
      emit(AuthErrorState(onError.toString()));

      toastification.show(
        context: context,
        title: const Text("خطأ في تسجيل الدخول"),
        autoCloseDuration: const Duration(seconds: 5),
        icon: const Icon(Icons.close, color: Colors.red),
      );
    }
  }

  Future<void> register(
    BuildContext context, {
    required String email,
    required String password,
    required String phone,
    required String address,
    required String name,
  }) async {
    emit(RegisterLoading()); // تغيير الحالة لتحميل

    try {
      final response = await DioHelper.postData(
        url: "/customer/register",
        data: {
          'name': name,
          'email': email,
          'password': password,
          'address': address,
          'phone': phone,
        },
      );
      if (response.statusCode == 200) {
        // emit(RegisterSuccess(response.data));
        emit(RegisterSaved());
        navigateTo(context, LoginScreen());
        Toastification().show(
          title: Text("تم تسجيل الحساب بنجاح"),
          icon: Icon(Icons.check),
        );
        registerNameController.text = '';
        registerAddressController.text = '';
        registerPhoneController.text = '';
        emailController.text = '';
        passwordController.text = '';
      } else {
        emit(RegisterError("حدث خطأ ما في البيانات"));
        Toastification().show(
          title: Text("حدث خطأ ما في البيانات"),
          icon: Icon(Icons.error),
        );
      }
    } catch (error) {
      emit(RegisterError(error.toString()));
      Toastification().show(
        title: Text("${error.toString()}"),
        icon: Icon(Icons.error),
      );
      if (error is DioException) {
        print(error.response?.data); // ده هيطبعلك السيرفر باعت إيه بالظبط
        print(error.response?.statusCode);
      }
    }
  }

  IconData suffix = Icons.visibility_off_outlined;
  bool isPassword = true;

  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix = isPassword
        ? Icons.visibility_outlined
        : Icons.visibility_off_outlined;
    emit(ChangePasswordVisibilityState());
  }
}
