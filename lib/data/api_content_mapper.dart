import 'package:aarvik_app/data/models/content_model.dart';
import 'package:aarvik_app/data/models/favorite_model.dart';
import 'package:aarvik_app/data/models/settings_model.dart';
import 'package:aarvik_app/data/models/recently_played_model.dart';

class ApiContentMapper {
  static List<ContentModel> mapContentList(dynamic data) {
    if (data == null) return [];
    if (data is! List) return [];
    
    final List<ContentModel> result = [];
    for (final item in data) {
      try {
        if (item is Map<String, dynamic>) {
          result.add(ContentModel.fromJson(item));
        }
      } catch (e) {
        continue;
      }
    }
    return result;
  }

  static ContentModel? mapSingleContent(dynamic data) {
    if (data == null) return null;
    try {
      if (data is Map<String, dynamic>) {
        return ContentModel.fromJson(data);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  static List<FavoriteModel> mapFavoritesList(dynamic data) {
    if (data == null) return [];
    if (data is! List) return [];
    
    final List<FavoriteModel> result = [];
    for (final item in data) {
      try {
        if (item is Map<String, dynamic>) {
          result.add(FavoriteModel.fromJson(item));
        }
      } catch (e) {
        continue;
      }
    }
    return result;
  }

  static List<RecentlyPlayedModel> mapRecentlyPlayedList(dynamic data) {
    if (data == null) return [];
    if (data is! List) return [];
    
    final List<RecentlyPlayedModel> result = [];
    for (final item in data) {
      try {
        if (item is Map<String, dynamic>) {
          result.add(RecentlyPlayedModel.fromJson(item));
        }
      } catch (e) {
        continue;
      }
    }
    return result;
  }

  static SettingsModel? mapSettings(dynamic data) {
    if (data == null) return null;
    try {
      if (data is Map<String, dynamic>) {
        return SettingsModel.fromJson(data);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  static Map<String, List<ContentModel>> groupContentByCategory(
    List<ContentModel> content,
  ) {
    final Map<String, List<ContentModel>> grouped = {};
    for (final item in content) {
      final category = item.category;
      if (!grouped.containsKey(category)) {
        grouped[category] = [];
      }
      grouped[category]!.add(item);
    }
    return grouped;
  }

  static List<ContentModel> filterTrending(List<ContentModel> content) {
    return content.where((item) => item.isTrending).toList();
  }

  static List<ContentModel> filterByCategory(
    List<ContentModel> content,
    String category,
  ) {
    return content.where((item) => item.category == category).toList();
  }

  static List<ContentModel> searchContent(
    List<ContentModel> content,
    String query,
  ) {
    final lowerQuery = query.toLowerCase();
    return content.where((item) {
      return item.title.toLowerCase().contains(lowerQuery) ||
          item.titleHindi.toLowerCase().contains(lowerQuery) ||
          item.description.toLowerCase().contains(lowerQuery) ||
          item.descriptionHindi.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}