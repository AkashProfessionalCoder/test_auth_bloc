import 'package:dio/dio.dart';

import '../constants/api_constants.dart';

/// Factory that creates a pre-configured [Dio] instance.
///
/// Add interceptors here (logging, token refresh, etc.) as the project grows.
class ApiClient {
  ApiClient._();

  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // ── Interceptors ──────────────────────────────────────────────────────────
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        // ignore: avoid_print
        logPrint: (obj) => print(obj),
      ),
    );

    return dio;
  }
}
