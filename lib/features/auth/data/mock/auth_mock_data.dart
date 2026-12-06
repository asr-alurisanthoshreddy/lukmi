import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/auth_user.dart';

class AuthMockData {
  static const String _userKey = 'lukmi_auth_user';
  static const String _onboardingKey = 'lukmi_onboarding_completed';

  static Future<AuthUser?> getStoredUser() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_userKey);
    if (jsonStr == null) return null;
    try {
      final map = json.decode(jsonStr) as Map<String, dynamic>;
      final isCompleted = prefs.getBool(_onboardingKey) ?? false;
      return AuthUser.fromJson(map).copyWith(isOnboardingCompleted: isCompleted);
    } catch (_) {
      return null;
    }
  }

  static Future<void> saveUser(AuthUser user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, json.encode(user.toJson()));
    await prefs.setBool(_onboardingKey, user.isOnboardingCompleted);
  }

  static Future<void> setOnboardingCompleted(bool completed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, completed);
    final currentUser = await getStoredUser();
    if (currentUser != null) {
      final updated = currentUser.copyWith(isOnboardingCompleted: completed);
      await saveUser(updated);
    }
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    await prefs.remove(_onboardingKey);
  }
}
