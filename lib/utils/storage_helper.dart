import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/user_preferences.dart';

class StorageHelper {
  static const String _preferencesKey = 'user_preferences';
  static const String _favoritesKey = 'favorites';
  static const String _recentlyPlayedKey = 'recently_played';

  static Future<void> savePreferences(UserPreferences preferences) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_preferencesKey, jsonEncode(preferences.toJson()));
  }

  static Future<UserPreferences> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_preferencesKey);
    if (data != null) {
      return UserPreferences.fromJson(jsonDecode(data));
    }
    return UserPreferences();
  }

  static Future<void> saveFavorites(List<String> favoriteIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favoritesKey, favoriteIds);
  }

  static Future<List<String>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favoritesKey) ?? [];
  }

  static Future<void> saveRecentlyPlayed(List<String> recentIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_recentlyPlayedKey, recentIds);
  }

  static Future<List<String>> loadRecentlyPlayed() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_recentlyPlayedKey) ?? [];
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_preferencesKey);
    await prefs.remove(_favoritesKey);
    await prefs.remove(_recentlyPlayedKey);
  }
}