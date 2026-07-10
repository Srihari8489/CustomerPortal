import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  /// 🔑 TOKEN
  static Future<void> saveToken(String token) async {
    await _storage.write(key: 'access_token', value: token);
  }

  static Future<String?> getToken() async {
    return _storage.read(key: 'access_token');
  }

  /// 🚪 LOGOUT
  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
