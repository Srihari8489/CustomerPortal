import 'package:customerportal/core/network/dio_client.dart';
import 'package:customerportal/views/auth/data/sign_up_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class SignApi {
  final Dio _dio = DioClient.instance; // ✅ USE SAME DIO

  Future<bool> signUp(SignupModel model) async {
    try {
      final response = await _dio.post("/portal/signup", data: model.toJson());
      return response.statusCode == 200 || response.statusCode == 201;
    } on DioException catch (e) {
      _logError("SIGNUP", e);
      rethrow;
    }
  }

  Future<bool> verifyOtp({required String email, required String otp}) async {
    try {
      final response = await _dio.post(
        "/portal/verifyOTP",
        data: {"email": email, "otp": otp},
      );
      return response.statusCode == 201;
    } on DioException catch (e) {
      _logError("VERIFY OTP", e);
      rethrow;
    }
  }

  void _logError(String apiName, DioException e) {
    debugPrint("❌ $apiName ERROR");
    debugPrint("STATUS: ${e.response?.statusCode}");
    debugPrint("DATA: ${e.response?.data}");
  }
}
