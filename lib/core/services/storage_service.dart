import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/constants.dart';

class StorageService {
  final SharedPreferences _prefs;

  StorageService(this._prefs);

  Future<bool> saveToken(String token) async {
    return await _prefs.setString(AppConstants.keyUserToken, token);
  }

  String? getToken() {
    return _prefs.getString(AppConstants.keyUserToken);
  }

  Future<bool> saveRole(String role) async {
    return await _prefs.setString(AppConstants.keyUserRole, role);
  }

  String? getRole() {
    return _prefs.getString(AppConstants.keyUserRole);
  }

  Future<bool> saveUserData(Map<String, dynamic> userData) async {
    return await _prefs.setString(AppConstants.keyUserData, json.encode(userData));
  }

  Map<String, dynamic>? getUserData() {
    final String? userJson = _prefs.getString(AppConstants.keyUserData);
    if (userJson == null) return null;
    try {
      return json.decode(userJson) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  Future<bool> clearSession() async {
    await _prefs.remove(AppConstants.keyUserToken);
    await _prefs.remove(AppConstants.keyUserRole);
    return await _prefs.remove(AppConstants.keyUserData);
  }

  bool isLoggedIn() {
    return getToken() != null;
  }
}
