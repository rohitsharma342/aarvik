import 'package:aarvik_app/core/network/api_client.dart';
import 'package:aarvik_app/core/network/api_endpoints.dart';
import 'package:aarvik_app/core/network/api_response.dart';
import 'package:aarvik_app/data/models/api_models.dart';

class AppApiRepository {
  final ApiClient _apiClient;

  AppApiRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  Future<ApiResponse<PaginatedResponse<RhymeModel>>> fetchRhymes({
    String? language,
    String? category,
    String? ageGroup,
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, dynamic>{};
    if (language != null) queryParams['language'] = language;
    if (category != null) queryParams['category'] = category;
    if (ageGroup != null) queryParams['ageGroup'] = ageGroup;
    if (search != null) queryParams['search'] = search;
    queryParams['page'] = page;
    queryParams['limit'] = limit;

    final response = await _apiClient.get(
      ApiEndpoints.rhymes,
      queryParameters: queryParams,
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<PaginatedResponse<RhymeModel>>(
      success: responseMap['success'] as bool? ?? true,
      data: PaginatedResponse<RhymeModel>.fromJson(
        responseMap,
        (json) => RhymeModel.fromJson(json as Map<String, dynamic>),
      ),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<List<RhymeModel>>> fetchTrendingRhymes({int limit = 10}) async {
    final response = await _apiClient.get(
      ApiEndpoints.trendingRhymes,
      queryParameters: {'limit': limit},
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    final List<dynamic> dataList = responseMap['data'] ?? [];
    final rhymes = dataList
        .map((json) => RhymeModel.fromJson(json as Map<String, dynamic>))
        .toList();

    return ApiResponse<List<RhymeModel>>(
      success: responseMap['success'] as bool? ?? true,
      data: rhymes,
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<RhymeModel>> fetchRhymeById(String id) async {
    final response = await _apiClient.get(
      ApiEndpoints.rhymeById(id),
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<RhymeModel>(
      success: responseMap['success'] as bool? ?? true,
      data: RhymeModel.fromJson(responseMap['data'] as Map<String, dynamic>),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<RhymeModel>> createRhyme({
    required String title,
    required String language,
    required String category,
    required String ageGroup,
    required String audioUrl,
    required String text,
    Map<String, dynamic>? animationData,
    String? thumbnailUrl,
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

    final response = await _apiClient.post(
      ApiEndpoints.rhymes,
      body: body,
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<RhymeModel>(
      success: responseMap['success'] as bool? ?? true,
      data: RhymeModel.fromJson(responseMap['data'] as Map<String, dynamic>),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<RhymeModel>> updateRhyme({
    required String id,
    String? title,
    String? language,
    String? category,
    String? ageGroup,
    String? audioUrl,
    String? text,
    Map<String, dynamic>? animationData,
    String? thumbnailUrl,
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

    final response = await _apiClient.put(
      ApiEndpoints.rhymeById(id),
      body: body,
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<RhymeModel>(
      success: responseMap['success'] as bool? ?? true,
      data: RhymeModel.fromJson(responseMap['data'] as Map<String, dynamic>),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<void>> deleteRhyme(String id) async {
    final response = await _apiClient.delete(
      ApiEndpoints.rhymeById(id),
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<void>(
      success: responseMap['success'] as bool? ?? true,
      data: null,
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<PaginatedResponse<ContentModel>>> fetchContent({
    String? language,
    String? category,
    String? ageGroup,
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, dynamic>{};
    if (language != null) queryParams['language'] = language;
    if (category != null) queryParams['category'] = category;
    if (ageGroup != null) queryParams['ageGroup'] = ageGroup;
    if (search != null) queryParams['search'] = search;
    queryParams['page'] = page;
    queryParams['limit'] = limit;

    final response = await _apiClient.get(
      ApiEndpoints.content,
      queryParameters: queryParams,
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<PaginatedResponse<ContentModel>>(
      success: responseMap['success'] as bool? ?? true,
      data: PaginatedResponse<ContentModel>.fromJson(
        responseMap,
        (json) => ContentModel.fromJson(json as Map<String, dynamic>),
      ),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<ContentModel>> fetchContentById(String id) async {
    final response = await _apiClient.get(
      ApiEndpoints.contentById(id),
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<ContentModel>(
      success: responseMap['success'] as bool? ?? true,
      data: ContentModel.fromJson(responseMap['data'] as Map<String, dynamic>),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<ContentModel>> createContent({
    required String title,
    required String language,
    required String category,
    required String ageGroup,
    required String imageUrl,
    required String audioDescription,
    String? description,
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

    final response = await _apiClient.post(
      ApiEndpoints.content,
      body: body,
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<ContentModel>(
      success: responseMap['success'] as bool? ?? true,
      data: ContentModel.fromJson(responseMap['data'] as Map<String, dynamic>),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<ContentModel>> updateContent({
    required String id,
    String? title,
    String? language,
    String? category,
    String? ageGroup,
    String? imageUrl,
    String? audioDescription,
    String? description,
  }) async {
    final body = <String, dynamic>{};
    if (title != null) body['title'] = title;
    if (language != null) body['language'] = language;
    if (category != null) body['category'] = category;
    if (ageGroup != null) body['ageGroup'] = ageGroup;
    if (imageUrl != null) body['imageUrl'] = imageUrl;
    if (audioDescription != null) body['audioDescription'] = audioDescription;
    if (description != null) body['description'] = description;

    final response = await _apiClient.put(
      ApiEndpoints.contentById(id),
      body: body,
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<ContentModel>(
      success: responseMap['success'] as bool? ?? true,
      data: ContentModel.fromJson(responseMap['data'] as Map<String, dynamic>),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<void>> deleteContent(String id) async {
    final response = await _apiClient.delete(
      ApiEndpoints.contentById(id),
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<void>(
      success: responseMap['success'] as bool? ?? true,
      data: null,
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<PaginatedResponse<UserModel>>> fetchUsers({
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.users,
      queryParameters: {'page': page, 'limit': limit},
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<PaginatedResponse<UserModel>>(
      success: responseMap['success'] as bool? ?? true,
      data: PaginatedResponse<UserModel>.fromJson(
        responseMap,
        (json) => UserModel.fromJson(json as Map<String, dynamic>),
      ),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<UserModel>> fetchUserById(String id) async {
    final response = await _apiClient.get(
      ApiEndpoints.userById(id),
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<UserModel>(
      success: responseMap['success'] as bool? ?? true,
      data: UserModel.fromJson(responseMap['data'] as Map<String, dynamic>),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<UserModel?>> fetchUserByDeviceId(String deviceId) async {
    final response = await _apiClient.get(
      ApiEndpoints.userByDeviceId(deviceId),
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    final userData = responseMap['data'];
    return ApiResponse<UserModel?>(
      success: responseMap['success'] as bool? ?? true,
      data: userData != null
          ? UserModel.fromJson(userData as Map<String, dynamic>)
          : null,
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<UserModel>> createUser({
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
      body: body,
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<UserModel>(
      success: responseMap['success'] as bool? ?? true,
      data: UserModel.fromJson(responseMap['data'] as Map<String, dynamic>),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<UserModel>> updateUser({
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
      ApiEndpoints.userById(id),
      body: body,
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<UserModel>(
      success: responseMap['success'] as bool? ?? true,
      data: UserModel.fromJson(responseMap['data'] as Map<String, dynamic>),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<void>> deleteUser(String id) async {
    final response = await _apiClient.delete(
      ApiEndpoints.userById(id),
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<void>(
      success: responseMap['success'] as bool? ?? true,
      data: null,
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<PaginatedResponse<FavoriteModel>>> fetchFavorites({
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.favorites,
      queryParameters: {'page': page, 'limit': limit},
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<PaginatedResponse<FavoriteModel>>(
      success: responseMap['success'] as bool? ?? true,
      data: PaginatedResponse<FavoriteModel>.fromJson(
        responseMap,
        (json) => FavoriteModel.fromJson(json as Map<String, dynamic>),
      ),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<List<FavoriteModel>>> fetchFavoritesByUserId(String userId) async {
    final response = await _apiClient.get(
      ApiEndpoints.favoritesByUserId(userId),
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    final List<dynamic> dataList = responseMap['data'] ?? [];
    final favorites = dataList
        .map((json) => FavoriteModel.fromJson(json as Map<String, dynamic>))
        .toList();

    return ApiResponse<List<FavoriteModel>>(
      success: responseMap['success'] as bool? ?? true,
      data: favorites,
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<FavoriteModel>> createFavorite({
    required String userId,
    required String itemId,
    required String itemType,
  }) async {
    final body = <String, dynamic>{
      'userId': userId,
      'itemId': itemId,
      'itemType': itemType,
    };

    final response = await _apiClient.post(
      ApiEndpoints.favorites,
      body: body,
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<FavoriteModel>(
      success: responseMap['success'] as bool? ?? true,
      data: FavoriteModel.fromJson(responseMap['data'] as Map<String, dynamic>),
      message: responseMap['message'] as String?,
    );
  }

  Future<ApiResponse<void>> deleteFavorite({
    required String userId,
    required String itemId,
    required String itemType,
  }) async {
    final response = await _apiClient.delete(
      ApiEndpoints.favorites,
      body: {
        'userId': userId,
        'itemId': itemId,
        'itemType': itemType,
      },
    );

    final Map<String, dynamic> responseMap = response as Map<String, dynamic>;
    return ApiResponse<void>(
      success: responseMap['success'] as bool? ?? true,
      data: null,
      message: responseMap['message'] as String?,
    );
  }
}
