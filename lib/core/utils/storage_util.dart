// lib/core/utils/storage_util.dart
import 'package:shared_preferences/shared_preferences.dart';

class StorageUtil {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Token methods
  static Future<void> saveToken(String token) async {
    await _prefs.setString('auth_token', token);
  }

  static String? getToken() {
    return _prefs.getString('auth_token');
  }

  static Future<void> removeToken() async {
    await _prefs.remove('auth_token');
  }

  // User data methods
  static Future<void> saveUserData(String userData) async {
    await _prefs.setString('user_data', userData);
  }

  static String? getUserData() {
    return _prefs.getString('user_data');
  }

  static Future<void> removeUserData() async {
    await _prefs.remove('user_data');
  }

  // Remember me
  static Future<void> setRememberMe(bool value) async {
    await _prefs.setBool('remember_me', value);
  }

  static bool getRememberMe() {
    return _prefs.getBool('remember_me') ?? false;
  }

  // Credentials methods for biometric login
  static Future<void> saveCredentials(String email, String password) async {
    await _prefs.setString('saved_email', email);
    await _prefs.setString('saved_password', password);
  }

  static Map<String, String>? getSavedCredentials() {
    final email = _prefs.getString('saved_email');
    final password = _prefs.getString('saved_password');

    if (email != null && password != null) {
      return {
        'email': email,
        'password': password,
      };
    }
    return null;
  }

  static Future<void> clearCredentials() async {
    await _prefs.remove('saved_email');
    await _prefs.remove('saved_password');
  }

  // Biometric settings
  static Future<void> setBiometricEnabled(bool value) async {
    await _prefs.setBool('biometric_enabled', value);
  }

  static bool getBiometricEnabled() {
    return _prefs.getBool('biometric_enabled') ?? false;
  }

  // Clear all
  static Future<void> clearAll() async {
    await _prefs.clear();
  }
}