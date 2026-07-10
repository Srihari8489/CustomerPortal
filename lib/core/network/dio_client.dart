import 'package:customerportal/core/storage/secure_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'api_endpoints.dart';

class DioClient {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Content-Type': 'application/json'},
    ),
  )..interceptors.add(AuthInterceptor());

  static Dio get instance => _dio;
}

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // final companyId = 'INFY_ERP_COMPANY_1';
    final companyId = 'INFY_ERP_COMPANY_2';
    final token = await SecureStorage.getToken();

    // ✅ Required headers
    options.headers['x-company-id'] = companyId;

    if (token != null && token.isNotEmpty) {
      options.headers['x-client-token'] = token;
    }

    // 🔍 DEBUG PRINTS
    debugPrint('➡️ API CALL: ${options.method} ${options.uri}');
    debugPrint('➡️ x-company-id: $companyId');
    debugPrint(
      '➡️ x-client-token: ${token != null ? token.substring(0, 20) + "..." : "NULL"}',
    );

    handler.next(options);
  }
}
