import 'package:aarvik_app/data/models/content_model.dart';
import 'package:aarvik_app/data/models/favorite_model.dart';
import 'package:aarvik_app/data/models/settings_model.dart';
import 'package:aarvik_app/data/models/recently_played_model.dart';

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

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.map((e) => e.toJson()).toList(),
      'count': count,
    };
  }
}

class ContentSingleResponse {
  final bool success;
  final ContentModel data;

  ContentSingleResponse({
    required this.success,
    required this.data,
  });

  factory ContentSingleResponse.fromJson(Map<String, dynamic> json) {
    return ContentSingleResponse(
      success: json['success'] as bool,
      data: ContentModel.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.toJson(),
    };
  }
}

class FavoritesData {
  final List<FavoriteModel> favorites;
  final List<ContentModel> content;

  FavoritesData({
    required this.favorites,
    required this.content,
  });

  factory FavoritesData.fromJson(Map<String, dynamic> json) {
    return FavoritesData(
      favorites: (json['favorites'] as List<dynamic>)
          .map((e) => FavoriteModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      content: (json['content'] as List<dynamic>)
          .map((e) => ContentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'favorites': favorites.map((e) => e.toJson()).toList(),
      'content': content.map((e) => e.toJson()).toList(),
    };
  }
}

class FavoritesResponse {
  final bool success;
  final FavoritesData data;
  final int count;

  FavoritesResponse({
    required this.success,
    required this.data,
    required this.count,
  });

  factory FavoritesResponse.fromJson(Map<String, dynamic> json) {
    return FavoritesResponse(
      success: json['success'] as bool,
      data: FavoritesData.fromJson(json['data'] as Map<String, dynamic>),
      count: json['count'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.toJson(),
      'count': count,
    };
  }
}

class FavoriteCheckResponse {
  final bool success;
  final FavoriteCheckData data;

  FavoriteCheckResponse({
    required this.success,
    required this.data,
  });

  factory FavoriteCheckResponse.fromJson(Map<String, dynamic> json) {
    return FavoriteCheckResponse(
      success: json['success'] as bool,
      data: FavoriteCheckData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.toJson(),
    };
  }
}

class FavoriteCheckData {
  final bool isFavorite;

  FavoriteCheckData({
    required this.isFavorite,
  });

  factory FavoriteCheckData.fromJson(Map<String, dynamic> json) {
    return FavoriteCheckData(
      isFavorite: json['isFavorite'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isFavorite': isFavorite,
    };
  }
}

class FavoriteAddResponse {
  final bool success;
  final FavoriteModel data;

  FavoriteAddResponse({
    required this.success,
    required this.data,
  });

  factory FavoriteAddResponse.fromJson(Map<String, dynamic> json) {
    return FavoriteAddResponse(
      success: json['success'] as bool,
      data: FavoriteModel.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.toJson(),
    };
  }
}

class SettingsResponse {
  final bool success;
  final SettingsModel data;

  SettingsResponse({
    required this.success,
    required this.data,
  });

  factory SettingsResponse.fromJson(Map<String, dynamic> json) {
    return SettingsResponse(
      success: json['success'] as bool,
      data: SettingsModel.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.toJson(),
    };
  }
}

class RecentlyPlayedData {
  final List<RecentlyPlayedModel> recentlyPlayed;
  final List<ContentModel> content;

  RecentlyPlayedData({
    required this.recentlyPlayed,
    required this.content,
  });

  factory RecentlyPlayedData.fromJson(Map<String, dynamic> json) {
    return RecentlyPlayedData(
      recentlyPlayed: (json['recentlyPlayed'] as List<dynamic>)
          .map((e) => RecentlyPlayedModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      content: (json['content'] as List<dynamic>)
          .map((e) => ContentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recentlyPlayed': recentlyPlayed.map((e) => e.toJson()).toList(),
      'content': content.map((e) => e.toJson()).toList(),
    };
  }
}

class RecentlyPlayedResponse {
  final bool success;
  final RecentlyPlayedData data;
  final int count;

  RecentlyPlayedResponse({
    required this.success,
    required this.data,
    required this.count,
  });

  factory RecentlyPlayedResponse.fromJson(Map<String, dynamic> json) {
    return RecentlyPlayedResponse(
      success: json['success'] as bool,
      data: RecentlyPlayedData.fromJson(json['data'] as Map<String, dynamic>),
      count: json['count'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.toJson(),
      'count': count,
    };
  }
}

class RecentlyPlayedAddResponse {
  final bool success;
  final RecentlyPlayedModel data;

  RecentlyPlayedAddResponse({
    required this.success,
    required this.data,
  });

  factory RecentlyPlayedAddResponse.fromJson(Map<String, dynamic> json) {
    return RecentlyPlayedAddResponse(
      success: json['success'] as bool,
      data: RecentlyPlayedModel.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.toJson(),
    };
  }
}

class SearchResponse {
  final bool success;
  final List<ContentModel> data;
  final int count;
  final String query;

  SearchResponse({
    required this.success,
    required this.data,
    required this.count,
    required this.query,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) {
    return SearchResponse(
      success: json['success'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => ContentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: json['count'] as int,
      query: json['query'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.map((e) => e.toJson()).toList(),
      'count': count,
      'query': query,
    };
  }
}

class MessageResponse {
  final bool success;
  final String message;

  MessageResponse({
    required this.success,
    required this.message,
  });

  factory MessageResponse.fromJson(Map<String, dynamic> json) {
    return MessageResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }
}

class AddFavoriteRequest {
  final String userId;
  final String contentId;

  AddFavoriteRequest({
    required this.userId,
    required this.contentId,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'contentId': contentId,
    };
  }
}

class AddRecentlyPlayedRequest {
  final String userId;
  final String contentId;

  AddRecentlyPlayedRequest({
    required this.userId,
    required this.contentId,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'contentId': contentId,
    };
  }
}

class CreateSettingsRequest {
  final String userId;
  final String? language;
  final int? ageGroup;
  final int? usageTimeLimit;
  final bool? onboardingCompleted;

  CreateSettingsRequest({
    required this.userId,
    this.language,
    this.ageGroup,
    this.usageTimeLimit,
    this.onboardingCompleted,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'userId': userId,
    };
    if (language != null) json['language'] = language;
    if (ageGroup != null) json['ageGroup'] = ageGroup;
    if (usageTimeLimit != null) json['usageTimeLimit'] = usageTimeLimit;
    if (onboardingCompleted != null) json['onboardingCompleted'] = onboardingCompleted;
    return json;
  }
}

class UpdateSettingsRequest {
  final String? language;
  final int? ageGroup;
  final int? usageTimeLimit;
  final bool? onboardingCompleted;

  UpdateSettingsRequest({
    this.language,
    this.ageGroup,
    this.usageTimeLimit,
    this.onboardingCompleted,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    if (language != null) json['language'] = language;
    if (ageGroup != null) json['ageGroup'] = ageGroup;
    if (usageTimeLimit != null) json['usageTimeLimit'] = usageTimeLimit;
    if (onboardingCompleted != null) json['onboardingCompleted'] = onboardingCompleted;
    return json;
  }
}

class CreateContentRequest {
  final String id;
  final String title;
  final String titleHindi;
  final String description;
  final String descriptionHindi;
  final String imageUrl;
  final String audioUrl;
  final String category;
  final bool? isTrending;
  final int? playCount;

  CreateContentRequest({
    required this.id,
    required this.title,
    required this.titleHindi,
    required this.description,
    required this.descriptionHindi,
    required this.imageUrl,
    required this.audioUrl,
    required this.category,
    this.isTrending,
    this.playCount,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'id': id,
      'title': title,
      'titleHindi': titleHindi,
      'description': description,
      'descriptionHindi': descriptionHindi,
      'imageUrl': imageUrl,
      'audioUrl': audioUrl,
      'category': category,
    };
    if (isTrending != null) json['isTrending'] = isTrending;
    if (playCount != null) json['playCount'] = playCount;
    return json;
  }
}

class UpdateContentRequest {
  final String? title;
  final String? titleHindi;
  final String? description;
  final String? descriptionHindi;
  final String? imageUrl;
  final String? audioUrl;
  final String? category;
  final bool? isTrending;
  final int? playCount;

  UpdateContentRequest({
    this.title,
    this.titleHindi,
    this.description,
    this.descriptionHindi,
    this.imageUrl,
    this.audioUrl,
    this.category,
    this.isTrending,
    this.playCount,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    if (title != null) json['title'] = title;
    if (titleHindi != null) json['titleHindi'] = titleHindi;
    if (description != null) json['description'] = description;
    if (descriptionHindi != null) json['descriptionHindi'] = descriptionHindi;
    if (imageUrl != null) json['imageUrl'] = imageUrl;
    if (audioUrl != null) json['audioUrl'] = audioUrl;
    if (category != null) json['category'] = category;
    if (isTrending != null) json['isTrending'] = isTrending;
    if (playCount != null) json['playCount'] = playCount;
    return json;
  }
}