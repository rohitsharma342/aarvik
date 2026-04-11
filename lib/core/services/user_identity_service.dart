import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';

class UserIdentityService {
  static const String _userIdKey = 'local_user_id';
  static String? _cachedUserId;

  static Future<String> getUserId() async {
    if (_cachedUserId != null) {
      return _cachedUserId!;
    }

    final prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString(_userIdKey);

    if (userId == null || userId.isEmpty) {
      userId = _generateUserId();
      await prefs.setString(_userIdKey, userId);
    }

    _cachedUserId = userId;
    return userId;
  }

  static String _generateUserId() {
    final random = Random.secure();
    final values = List<int>.generate(16, (i) => random.nextInt(256));
    return values.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  static Future<void> clearUserId() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userIdKey);
    _cachedUserId = null;
  }

  static String? get cachedUserId => _cachedUserId;
}