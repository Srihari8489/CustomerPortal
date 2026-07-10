import 'package:customerportal/views/auth/data/auth_repository.dart';
import 'package:flutter/material.dart';
import '../views/auth/data/user_model.dart';

class AppState extends ChangeNotifier {
  final AuthRepository _repo = AuthRepository();

  UserModel? currentUser;
  bool isLoading = true;

  bool get isLoggedIn => currentUser != null;

  Future<void> loadCurrentUser() async {
    isLoading = true; // 🔥 REQUIRED
    notifyListeners();

    try {
      print('🔄 Fetching current user...');
      currentUser = await _repo.getCurrentUser();
      print('✅ USER LOADED: ${currentUser?.name}');
    } catch (e) {
      print('❌ USER LOAD FAILED: $e');
      currentUser = null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void clear() {
    currentUser = null;
    isLoading = false; // 🔥 IMPORTANT
    notifyListeners();
  }
}
