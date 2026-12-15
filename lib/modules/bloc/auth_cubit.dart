import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/bloc/auth_state.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());

  static AuthCubit get(BuildContext context) => BlocProvider.of(context);

  int? userId;
  bool isPassword = true;
  IconData suffix = Icons.visibility_off_outlined;

  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix = isPassword
        ? Icons.visibility_off_outlined
        : Icons.visibility_outlined;
    emit(ChangePasswordVisibilityState());
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());

    try {
      final String? fcmToken = CacheHelper.getData2(key: 'fcm_token');

      final response = await DioHelper.postData(
        url: "/customer/login",
        data: {
          "email": email,
          "password": password,
          if (fcmToken != null) "fcm_token": fcmToken,
        },
      );

      final data = response.data;
      token = data['token'];
      userId = data['customer']?['id'];

      // 1. حفظ البيانات أولاً قبل إطلاق حالة النجاح
      await CacheHelper.saveData(key: "token", value: token);
      if (userId != null) {
        await CacheHelper.saveInt(key: "userId", value: userId!);
      }

      // 2. إطلاق حالة النجاح بعد التأكد من حفظ التوكن
      emit(AuthSuccessState());
    } catch (error) {
      final errorMessage = _extractErrorMessage(
        error,
        fallback: "خطأ في البريد الإلكتروني أو كلمة المرور",
      );
      emit(AuthErrorState(errorMessage));
    }
  }

  Future<void> register({
    required String email,
    required String password,
    required String phone,
    required String address,
    required String name,
  }) async {
    emit(RegisterLoading());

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

      if (response.statusCode == 200 || response.statusCode == 201) {
        emit(RegisterSaved());
      } else {
        emit(RegisterError("حدث خطأ ما في البيانات المدخلة"));
      }
    } catch (error) {
      final errorMessage = _extractErrorMessage(
        error,
        fallback: "تعذر إنشاء الحساب، يرجى المحاولة مرة أخرى",
      );
      emit(RegisterError(errorMessage));
    }
  }

  /// دالة مساعدة لاستخراج رسالة خطأ واضحة للمستخدم من استجابة السيرفر
  String _extractErrorMessage(dynamic error, {required String fallback}) {
    if (error is DioException) {
      // في حالة انقطاع الإنترنت أو انتهاء مهلة الاتصال
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.connectionError) {
        return "تحقق من اتصالك بالإنترنت وحاول مرة أخرى";
      }

      // استخراج رسالة الخطأ من السيرفر (Laravel validation أو رسالة مخصصة)
      final responseData = error.response?.data;
      if (responseData is Map<String, dynamic>) {
        if (responseData['message'] != null) {
          return responseData['message'].toString();
        }
        // في حالة وجود أخطاء Validation من Laravel (errors: {email: [...]})
        if (responseData['errors'] is Map) {
          final errors = responseData['errors'] as Map;
          if (errors.isNotEmpty) {
            final firstError = errors.values.first;
            if (firstError is List && firstError.isNotEmpty) {
              return firstError.first.toString();
            }
          }
        }
      }
    }
    return fallback;
  }
}