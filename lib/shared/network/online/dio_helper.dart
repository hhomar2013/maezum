import 'package:dio/dio.dart';
// import 'package:maezum/shared/components/constant.dart';

class DioHelper {
  static Dio? dio;

  static init() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://maezum.com/api',
        // baseUrl: 'http://192.168.1.19:8000/api',
        // baseUrl: 'http://10.0.2.2:8000/api',
        receiveDataWhenStatusError: true,
        headers: {
          Headers.acceptHeader: '*/*',
          Headers.contentTypeHeader: 'application/json',
        },
      ),
    );


    dio!.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        requestHeader: true,
        responseBody: true,
      ),
    );
  }

  static Future<Response> getData({required String url}) async {
    return await dio!.get(url);
  }

  static Future<Response> getData_q({
    required String url,
    required Map<String, dynamic> query,
  }) async {
    return await dio!.get(url, queryParameters: query);
  }

  static Future<Response> getWithToken({
    required String url,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await dio!.get(
      url,
      queryParameters: queryParameters,
      options: options,
    );
  }

  static Future<Response> postData({
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await dio!.post(
      url,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  static Future<Response> getData2({
    required String url,
    Map<String, dynamic>? query,
    Options? options,
  }) async {
    return await dio!.get(url, queryParameters: query, options: options);
  }

  static Future<Response> putData({
    required String url,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await dio!.put(
      url,
      queryParameters: queryParameters,
      options: options,
    );
  }

  static Future<Response> deleteData({
    required String url,
    Map<String, dynamic>? query,
    Options? options,
  }) async {
    return await dio!.delete(url, queryParameters: query, options: options);
  }
}
