import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String _userIdKey = 'user_id';
  static const String _languageKey = 'language';
  static const String _onboardingCompleteKey = 'onboarding_complete';

  static Future<SharedPreferences> _getPrefs() async {
    return SharedPreferences.getInstance();
  }

  static Future<void> setUserId(String userId) async {
    final prefs = await _getPrefs();
    await prefs.setString(_userIdKey, userId);
  }

  static Future<String?> getUserId() async {
    final prefs = await _getPrefs();
    return prefs.getString(_userIdKey);
  }

  static Future<void> clearUserId() async {
    final prefs = await _getPrefs();
    await prefs.remove(_userIdKey);
  }

  static Future<void> setLanguage(String language) async {
    final prefs = await _getPrefs();
    await prefs.setString(_languageKey, language);
  }

  static Future<String> getLanguage() async {
    final prefs = await _getPrefs();
    return prefs.getString(_languageKey) ?? 'en';
  }

  static Future<void> setOnboardingComplete(bool complete) async {
    final prefs = await _getPrefs();
    await prefs.setBool(_onboardingCompleteKey, complete);
  }

  static Future<bool> isOnboardingComplete() async {
    final prefs = await _getPrefs();
    return prefs.getBool(_onboardingCompleteKey) ?? false;
  }

  static Future<void> clearAll() async {
    final prefs = await _getPrefs();
    await prefs.clear();
  }
}
