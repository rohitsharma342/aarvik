import 'package:aarvik_app/core/network/api_client.dart';
import 'package:aarvik_app/core/network/api_endpoints.dart';

class AppApiRepository {
  final ApiClient _apiClient;

  AppApiRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  Future<Map<String, dynamic>> fetchRhymes({
    String? language,
    String? category,
    String? ageGroup,
    String? search,
    int? page,
    int? limit,
  }) async {
    final queryParams = <String, dynamic>{};
    if (language != null) queryParams['language'] = language;
    if (category != null) queryParams['category'] = category;
    if (ageGroup != null) queryParams['ageGroup'] = ageGroup;
    if (search != null) queryParams['search'] = search;
    if (page != null) queryParams['page'] = page.toString();
    if (limit != null) queryParams['limit'] = limit.toString();

    final response = await _apiClient.get(
      ApiEndpoints.rhymes,
      queryParameters: queryParams,
    );
    return response;
  }

  Future<Map<String, dynamic>> fetchTrendingRhymes({int? limit}) async {
    final queryParams = <String, dynamic>{};
    if (limit != null) queryParams['limit'] = limit.toString();

    final response = await _apiClient.get(
      ApiEndpoints.trendingRhymes,
      queryParameters: queryParams,
    );
    return response;
  }

  Future<Map<String, dynamic>> fetchRhymeById(String id) async {
    final response = await _apiClient.get(
      '${ApiEndpoints.rhymes}/$id',
    );
    return response;
  }

  Future<Map<String, dynamic>> createRhyme({
    required String title,
    required String language,
    required String category,
    required String ageGroup,
    required String audioUrl,
    required String text,
    Map<String, dynamic>? animationData,
    String? thumbnailUrl,
    bool? isTrending,
  }) async {
    final body = <String, dynamic>{
      'title': title,
      'language': language,
      'category': category,
      'ageGroup': ageGroup,
      'audioUrl': audioUrl,
      'text': text,
    };
    if (animationData != null) body['animationData'] = animationData;
    if (thumbnailUrl != null) body['thumbnailUrl'] = thumbnailUrl;
    if (isTrending != null) body['isTrending'] = isTrending;

    final response = await _apiClient.post(
      ApiEndpoints.rhymes,
      data: body,
    );
    return response;
  }

  Future<Map<String, dynamic>> updateRhyme({
    required String id,
    String? title,
    String? language,
    String? category,
    String? ageGroup,
    String? audioUrl,
    String? text,
    Map<String, dynamic>? animationData,
    String? thumbnailUrl,
    bool? isTrending,
  }) async {
    final body = <String, dynamic>{};
    if (title != null) body['title'] = title;
    if (language != null) body['language'] = language;
    if (category != null) body['category'] = category;
    if (ageGroup != null) body['ageGroup'] = ageGroup;
    if (audioUrl != null) body['audioUrl'] = audioUrl;
    if (text != null) body['text'] = text;
    if (animationData != null) body['animationData'] = animationData;
    if (thumbnailUrl != null) body['thumbnailUrl'] = thumbnailUrl;
    if (isTrending != null) body['isTrending'] = isTrending;

    final response = await _apiClient.put(
      '${ApiEndpoints.rhymes}/$id',
      data: body,
    );
    return response;
  }

  Future<Map<String, dynamic>> deleteRhyme(String id) async {
    final response = await _apiClient.delete(
      '${ApiEndpoints.rhymes}/$id',
    );
    return response;
  }

  Future<Map<String, dynamic>> fetchContent({
    String? language,
    String? category,
    String? ageGroup,
    String? search,
    int? page,
    int? limit,
  }) async {
    final queryParams = <String, dynamic>{};
    if (language != null) queryParams['language'] = language;
    if (category != null) queryParams['category'] = category;
    if (ageGroup != null) queryParams['ageGroup'] = ageGroup;
    if (search != null) queryParams['search'] = search;
    if (page != null) queryParams['page'] = page.toString();
    if (limit != null) queryParams['limit'] = limit.toString();

    final response = await _apiClient.get(
      ApiEndpoints.content,
      queryParameters: queryParams,
    );
    return response;
  }

  Future<Map<String, dynamic>> fetchTrendingContent({int? limit}) async {
    final queryParams = <String, dynamic>{};
    if (limit != null) queryParams['limit'] = limit.toString();

    final response = await _apiClient.get(
      ApiEndpoints.trendingContent,
      queryParameters: queryParams,
    );
    return response;
  }

  Future<Map<String, dynamic>> fetchContentById(String id) async {
    final response = await _apiClient.get(
      '${ApiEndpoints.content}/$id',
    );
    return response;
  }

  Future<Map<String, dynamic>> createContent({
    required String title,
    required String language,
    required String category,
    required String ageGroup,
    required String imageUrl,
    required String audioDescription,
    String? description,
    bool? isTrending,
  }) async {
    final body = <String, dynamic>{
      'title': title,
      'language': language,
      'category': category,
      'ageGroup': ageGroup,
      'imageUrl': imageUrl,
      'audioDescription': audioDescription,
    };
    if (description != null) body['description'] = description;
    if (isTrending != null) body['isTrending'] = isTrending;

    final response = await _apiClient.post(
      ApiEndpoints.content,
      data: body,
    );
    return response;
  }

  Future<Map<String, dynamic>> updateContent({
    required String id,
    String? title,
    String? language,
    String? category,
    String? ageGroup,
    String? imageUrl,
    String? audioDescription,
    String? description,
    bool? isTrending,
  }) async {
    final body = <String, dynamic>{};
    if (title != null) body['title'] = title;
    if (language != null) body['language'] = language;
    if (category != null) body['category'] = category;
    if (ageGroup != null) body['ageGroup'] = ageGroup;
    if (imageUrl != null) body['imageUrl'] = imageUrl;
    if (audioDescription != null) body['audioDescription'] = audioDescription;
    if (description != null) body['description'] = description;
    if (isTrending != null) body['isTrending'] = isTrending;

    final response = await _apiClient.put(
      '${ApiEndpoints.content}/$id',
      data: body,
    );
    return response;
  }

  Future<Map<String, dynamic>> deleteContent(String id) async {
    final response = await _apiClient.delete(
      '${ApiEndpoints.content}/$id',
    );
    return response;
  }

  Future<Map<String, dynamic>> fetchUserByDeviceId(String deviceId) async {
    final response = await _apiClient.get(
      '${ApiEndpoints.users}/$deviceId',
    );
    return response;
  }

  Future<Map<String, dynamic>> createUser({
    required String deviceId,
    required String role,
    Map<String, dynamic>? preferences,
    Map<String, dynamic>? usageLimits,
  }) async {
    final body = <String, dynamic>{
      'deviceId': deviceId,
      'role': role,
    };
    if (preferences != null) body['preferences'] = preferences;
    if (usageLimits != null) body['usageLimits'] = usageLimits;

    final response = await _apiClient.post(
      ApiEndpoints.users,
      data: body,
    );
    return response;
  }

  Future<Map<String, dynamic>> updateUser({
    required String id,
    String? deviceId,
    String? role,
    Map<String, dynamic>? preferences,
    Map<String, dynamic>? usageLimits,
  }) async {
    final body = <String, dynamic>{};
    if (deviceId != null) body['deviceId'] = deviceId;
    if (role != null) body['role'] = role;
    if (preferences != null) body['preferences'] = preferences;
    if (usageLimits != null) body['usageLimits'] = usageLimits;

    final response = await _apiClient.put(
      '${ApiEndpoints.users}/$id',
      data: body,
    );
    return response;
  }

  Future<Map<String, dynamic>> fetchFavoritesByUserId(String userId) async {
    final response = await _apiClient.get(
      '${ApiEndpoints.favorites}/$userId',
    );
    return response;
  }

  Future<Map<String, dynamic>> createFavorite({
    required String userId,
    required String contentId,
    required String contentType,
  }) async {
    final body = <String, dynamic>{
      'userId': userId,
      'contentId': contentId,
      'contentType': contentType,
    };

    final response = await _apiClient.post(
      ApiEndpoints.favorites,
      data: body,
    );
    return response;
  }

  Future<Map<String, dynamic>> deleteFavoriteById(String id) async {
    final response = await _apiClient.delete(
      '${ApiEndpoints.favorites}/$id',
    );
    return response;
  }

  Future<Map<String, dynamic>> deleteFavoriteByUserAndContent({
    required String userId,
    required String contentId,
  }) async {
    final response = await _apiClient.delete(
      '${ApiEndpoints.favorites}/user/$userId/content/$contentId',
    );
    return response;
  }

  Future<Map<String, dynamic>> fetchSettingsByUserId(String userId) async {
    final response = await _apiClient.get(
      '${ApiEndpoints.settings}/$userId',
    );
    return response;
  }

  Future<Map<String, dynamic>> createSettings({
    required String userId,
    String? language,
    Map<String, dynamic>? usageTimeLimits,
    Map<String, dynamic>? parentalControls,
  }) async {
    final body = <String, dynamic>{
      'userId': userId,
    };
    if (language != null) body['language'] = language;
    if (usageTimeLimits != null) body['usageTimeLimits'] = usageTimeLimits;
    if (parentalControls != null) body['parentalControls'] = parentalControls;

    final response = await _apiClient.post(
      ApiEndpoints.settings,
      data: body,
    );
    return response;
  }
}