import 'package:aarvik_app/data/models/api_models.dart';

class ApiContentMapper {
  static RhymeModel? parseRhyme(dynamic json) {
    if (json == null) return null;
    try {
      if (json is Map<String, dynamic>) {
        return RhymeModel.fromJson(json);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static List<RhymeModel> parseRhymeList(dynamic jsonList) {
    if (jsonList == null) return [];
    if (jsonList is! List) return [];
    final List<RhymeModel> result = [];
    for (final item in jsonList) {
      try {
        final rhyme = parseRhyme(item);
        if (rhyme != null) {
          result.add(rhyme);
        }
      } catch (e) {
        continue;
      }
    }
    return result;
  }

  static ContentModel? parseContent(dynamic json) {
    if (json == null) return null;
    try {
      if (json is Map<String, dynamic>) {
        return ContentModel.fromJson(json);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static List<ContentModel> parseContentList(dynamic jsonList) {
    if (jsonList == null) return [];
    if (jsonList is! List) return [];
    final List<ContentModel> result = [];
    for (final item in jsonList) {
      try {
        final content = parseContent(item);
        if (content != null) {
          result.add(content);
        }
      } catch (e) {
        continue;
      }
    }
    return result;
  }

  static UserModel? parseUser(dynamic json) {
    if (json == null) return null;
    try {
      if (json is Map<String, dynamic>) {
        return UserModel.fromJson(json);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static FavoriteModel? parseFavorite(dynamic json) {
    if (json == null) return null;
    try {
      if (json is Map<String, dynamic>) {
        return FavoriteModel.fromJson(json);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static List<FavoriteModel> parseFavoriteList(dynamic jsonList) {
    if (jsonList == null) return [];
    if (jsonList is! List) return [];
    final List<FavoriteModel> result = [];
    for (final item in jsonList) {
      try {
        final favorite = parseFavorite(item);
        if (favorite != null) {
          result.add(favorite);
        }
      } catch (e) {
        continue;
      }
    }
    return result;
  }

  static PaginationModel? parsePagination(dynamic json) {
    if (json == null) return null;
    try {
      if (json is Map<String, dynamic>) {
        return PaginationModel.fromJson(json);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static String safeString(dynamic value, {String defaultValue = ''}) {
    if (value == null) return defaultValue;
    return value.toString();
  }

  static int safeInt(dynamic value, {int defaultValue = 0}) {
    if (value == null) return defaultValue;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      return int.tryParse(value) ?? defaultValue;
    }
    return defaultValue;
  }

  static double safeDouble(dynamic value, {double defaultValue = 0.0}) {
    if (value == null) return defaultValue;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      return double.tryParse(value) ?? defaultValue;
    }
    return defaultValue;
  }

  static bool safeBool(dynamic value, {bool defaultValue = false}) {
    if (value == null) return defaultValue;
    if (value is bool) return value;
    if (value is String) {
      return value.toLowerCase() == 'true';
    }
    if (value is int) return value != 0;
    return defaultValue;
  }

  static DateTime? safeDateTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String) {
      try {
        return DateTime.parse(value);
      } catch (e) {
        return null;
      }
    }
    return null;
  }
}
