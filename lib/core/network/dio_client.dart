import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flowershop/service/storage_service.dart';

class DioClient {
  static Dio getInstance() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://localhost:5000/api/v1',
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await StorageService.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          log('┌── REQUEST ──────────────────────────────');
          log('│ ${options.method} ${options.uri}');
          log('│ Headers : ${options.headers}');
          if (options.data != null) {
            log('│ Body    : ${options.data}');
          }
          if (options.queryParameters.isNotEmpty) {
            log('│ Params  : ${options.queryParameters}');
          }
          log('└─────────────────────────────────────────');

          return handler.next(options);
        },

        onResponse: (response, handler) {
          log('┌── RESPONSE ─────────────────────────────');
          log('│ Status  : ${response.statusCode} ${response.statusMessage}');
          log('│ URL     : ${response.requestOptions.uri}');
          log('│ Body    : ${response.data}');
          log('└─────────────────────────────────────────');

          return handler.next(response);
        },

        onError: (DioException error, handler) {
          log('┌── ERROR ────────────────────────────────');
          log('│ Type    : ${error.type}');
          log('│ URL     : ${error.requestOptions.uri}');
          log('│ Message : ${error.message}');
          if (error.response != null) {
            log('│ Status  : ${error.response?.statusCode}');
            log('│ Body    : ${error.response?.data}');
          }
          log('└─────────────────────────────────────────');

          return handler.next(error);
        },
      ),
    );

    return dio;
  }
}