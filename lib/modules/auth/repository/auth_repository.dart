import 'package:firebase_messaging/firebase_messaging.dart';

import '../../../shared/network/locale/cash_helper.dart';
import '../../../shared/network/online/dio_helper.dart';

class AuthRepository {
  Future<void> login(String email, String password) async {
    String? fcmToken = CacheHelper.getData2(key: 'fcm_token');
    print("FCM Token: $fcmToken");

    // final response = DioHelper.postData(
    //   url: '/login',
    //   data: {
    //     'email': email,
    //     'password': password,
    //     'fcm_token': fcmToken,
    //   },
    // );


  }
}
