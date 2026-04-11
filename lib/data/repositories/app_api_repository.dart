import 'package:aarvik_app/core/network/api_client.dart';
import 'package:aarvik_app/data/models/content_model.dart';
import 'package:aarvik_app/data/models/favorite_model.dart';
import 'package:aarvik_app/data/models/settings_model.dart';
import 'package:aarvik_app/data/models/recently_played_model.dart';

class AppApiRepository {
  final ApiClient _apiClient;

  AppApiRepository({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<ContentListResponse> fetchContent({
    String? category,
    String? language,
    String? search,
    int? limit,
    int? skip,
  }) async {
    final queryParams = <String, dynamic>{};
    if (category != null) queryParams['category'] = category;
    if (language != null) queryParams['language'] = language;
    if (search != null) queryParams['search'] = search;
    if (limit != null) queryParams['limit'] = limit.toString();
    if (skip != null) queryParams['skip'] = skip.toString();

    final response = await _apiClient.get(
      '/content',
      queryParameters: queryParams,
    );
    return ContentListResponse.fromJson(response);
  }

  Future<ContentModel> fetchContentById(String id) async {
    final response = await _apiClient.get('/content/$id');
    return ContentModel.fromJson(response['data']);
  }

  Future<ContentListResponse> fetchContentByCategory(
    String category, {
    int? limit,
    int? skip,
  }) async {
    final queryParams = <String, dynamic>{};
    if (limit != null) queryParams['limit'] = limit.toString();
    if (skip != null) queryParams['skip'] = skip.toString();

    final response = await _apiClient.get(
      '/content/category/$category',
      queryParameters: queryParams,
    );
    return ContentListResponse.fromJson(response);
  }

  Future<ContentListResponse> fetchTrendingContent({int? limit}) async {
    final queryParams = <String, dynamic>{};
    if (limit != null) queryParams['limit'] = limit.toString();

    final response = await _apiClient.get(
      '/content/trending',
      queryParameters: queryParams,
    );
    return ContentListResponse.fromJson(response);
  }

  Future<ContentModel> createContent(ContentModel content) async {
    final response = await _apiClient.post(
      '/content',
      body: content.toJson(),
    );
    return ContentModel.fromJson(response['data']);
  }

  Future<ContentModel> updateContent(
    String id,
    Map<String, dynamic> updates,
  ) async {
    final response = await _apiClient.put(
      '/content/$id',
      body: updates,
    );
    return ContentModel.fromJson(response['data']);
  }

  Future<ContentModel> incrementPlayCount(String id) async {
    final response = await _apiClient.patch('/content/$id/playcount');
    return ContentModel.fromJson(response['data']);
  }

  Future<void> deleteContent(String id) async {
    await _apiClient.delete('/content/$id');
  }

  Future<FavoritesResponse> fetchFavorites(String userId) async {
    final response = await _apiClient.get('/favorites/$userId');
    return FavoritesResponse.fromJson(response);
  }

  Future<bool> checkFavorite(String userId, String contentId) async {
    final response = await _apiClient.get(
      '/favorites/$userId/check/$contentId',
    );
    return response['data']['isFavorite'] as bool;
  }

  Future<FavoriteModel> addFavorite(String userId, String contentId) async {
    final response = await _apiClient.post(
      '/favorites',
      body: {
        'userId': userId,
        'contentId': contentId,
      },
    );
    return FavoriteModel.fromJson(response['data']);
  }

  Future<void> removeFavorite(String userId, String contentId) async {
    await _apiClient.delete('/favorites/$userId/$contentId');
  }

  Future<SettingsModel> fetchSettings(String userId) async {
    final response = await _apiClient.get('/settings/$userId');
    return SettingsModel.fromJson(response['data']);
  }

  Future<SettingsModel> createSettings(SettingsModel settings) async {
    final response = await _apiClient.post(
      '/settings',
      body: settings.toJson(),
    );
    return SettingsModel.fromJson(response['data']);
  }

  Future<SettingsModel> updateSettings(
    String userId,
    Map<String, dynamic> updates,
  ) async {
    final response = await _apiClient.put(
      '/settings/$userId',
      body: updates,
    );
    return SettingsModel.fromJson(response['data']);
  }

  Future<void> deleteSettings(String userId) async {
    await _apiClient.delete('/settings/$userId');
  }

  Future<RecentlyPlayedResponse> fetchRecentlyPlayed(
    String userId, {
    int? limit,
  }) async {
    final queryParams = <String, dynamic>{};
    if (limit != null) queryParams['limit'] = limit.toString();

    final response = await _apiClient.get(
      '/recently-played/$userId',
      queryParameters: queryParams,
    );
    return RecentlyPlayedResponse.fromJson(response);
  }

  Future<RecentlyPlayedModel> addRecentlyPlayed(
    String userId,
    String contentId,
  ) async {
    final response = await _apiClient.post(
      '/recently-played',
      body: {
        'userId': userId,
        'contentId': contentId,
      },
    );
    return RecentlyPlayedModel.fromJson(response['data']);
  }

  Future<void> clearRecentlyPlayed(String userId) async {
    await _apiClient.delete('/recently-played/$userId');
  }

  Future<SearchResponse> searchContent({
    String? query,
    String? category,
    String? language,
    int? limit,
    int? skip,
  }) async {
    final queryParams = <String, dynamic>{};
    if (query != null) queryParams['q'] = query;
    if (category != null) queryParams['category'] = category;
    if (language != null) queryParams['language'] = language;
    if (limit != null) queryParams['limit'] = limit.toString();
    if (skip != null) queryParams['skip'] = skip.toString();

    final response = await _apiClient.get(
      '/search',
      queryParameters: queryParams,
    );
    return SearchResponse.fromJson(response);
  }
}

class ContentListResponse {
  final bool success;
  final List<ContentModel> data;
  final int count;

  ContentListResponse({
    required this.success,
    required this.data,
    required this.count,
  });

  factory ContentListResponse.fromJson(Map<String, dynamic> json) {
    return ContentListResponse(
      success: json['success'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => ContentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: json['count'] as int,
    );
  }
}

class FavoritesResponse {
  final bool success;
  final List<FavoriteModel> favorites;
  final List<ContentModel> content;
  final int count;

  FavoritesResponse({
    required this.success,
    required this.favorites,
    required this.content,
    required this.count,
  });

  factory FavoritesResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    return FavoritesResponse(
      success: json['success'] as bool,
      favorites: (data['favorites'] as List<dynamic>)
          .map((e) => FavoriteModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      content: (data['content'] as List<dynamic>)
          .map((e) => ContentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: json['count'] as int,
    );
  }
}

class RecentlyPlayedResponse {
  final bool success;
  final List<RecentlyPlayedModel> recentlyPlayed;
  final List<ContentModel> content;
  final int count;

  RecentlyPlayedResponse({
    required this.success,
    required this.recentlyPlayed,
    required this.content,
    required this.count,
  });

  factory RecentlyPlayedResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    return RecentlyPlayedResponse(
      success: json['success'] as bool,
      recentlyPlayed: (data['recentlyPlayed'] as List<dynamic>)
          .map((e) => RecentlyPlayedModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      content: (data['content'] as List<dynamic>)
          .map((e) => ContentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: json['count'] as int,
    );
  }
}

class SearchResponse {
  final bool success;
  final List<ContentModel> data;
  final int count;
  final String? query;

  SearchResponse({
    required this.success,
    required this.data,
    required this.count,
    this.query,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) {
    return SearchResponse(
      success: json['success'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => ContentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: json['count'] as int,
      query: json['query'] as String?,
    );
  }
}