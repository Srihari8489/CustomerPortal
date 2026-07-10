import 'package:customerportal/core/storage/secure_storage.dart';
import 'package:dio/dio.dart';
import 'package:customerportal/core/network/dio_client.dart';
import 'package:customerportal/core/network/api_endpoints.dart';
import 'package:customerportal/views/auth/data/user_model.dart';

class AuthRepository {
  final Dio _dio = DioClient.instance;

  /// 🔐 LOGIN API
  Future<String> login({
    required String username,
    required String password,
  }) async {
    final response = await _dio.post(
      ApiEndpoints.login,
      data: {"username": username, "password": password},
    );
    return response.data['token'];
  }

  /// 👤 GET CURRENT USER
  Future<UserModel> getCurrentUser() async {
    final response = await _dio.get(ApiEndpoints.getCurrentUser);
    return UserModel.fromJson(response.data['user']);
  }

  /// 🚪 LOGOUT
  Future<void> logout() async {
    await SecureStorage.clearAll();
  }
}
