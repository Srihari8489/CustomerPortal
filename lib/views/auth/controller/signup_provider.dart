import 'package:customerportal/views/auth/data/sign_up_model.dart';
import 'package:customerportal/views/auth/data/sign_up_repository.dart';
import 'package:flutter/material.dart';

class SignupProvider extends ChangeNotifier {
  final SignApi _api = SignApi();

  bool isLoading = false;
  String? error;

  Future<bool> signup(SignupModel model) async {
    try {
      isLoading = true;
      notifyListeners();

      final success = await _api.signUp(model);
      return success;
    } catch (e) {
      error = 'Signup failed';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// 🔹 VERIFY OTP ✅ (THIS WAS MISSING)
  Future<bool> verifyOtp({required String email, required String otp}) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      return await _api.verifyOtp(email: email, otp: otp);
    } catch (e) {
      error = 'OTP verification failed';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
