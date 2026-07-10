import 'package:customerportal/core/storage/secure_storage.dart';
import 'package:flutter/material.dart';
import 'package:customerportal/views/auth/data/auth_repository.dart';

class LoginProvider extends ChangeNotifier {
  final AuthRepository _repo = AuthRepository();

  bool isLoading = false;
  String? errorMessage;

  Future<bool> login({
    required String username,
    required String password,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final token = await _repo.login(username: username, password: password);

      await SecureStorage.saveToken(token);

      debugPrint('✅ TOKEN SAVED');

      return true;
    } catch (e) {
      errorMessage = 'Login failed';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
