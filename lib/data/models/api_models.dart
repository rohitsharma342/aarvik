class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final PaginationModel? pagination;

  ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.pagination,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'] ?? false,
      data: json['data'] != null && fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'],
      message: json['message'],
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'])
          : null,
    );
  }

  Map<String, dynamic> toJson(Object? Function(T?)? toJsonT) {
    return {
      'success': success,
      if (data != null) 'data': toJsonT != null ? toJsonT(data) : data,
      if (message != null) 'message': message,
      if (pagination != null) 'pagination': pagination!.toJson(),
    };
  }
}

class PaginationModel {
  final int page;
  final int limit;
  final int total;

  PaginationModel({
    required this.page,
    required this.limit,
    required this.total,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      page: json['page'] ?? 1,
      limit: json['limit'] ?? 20,
      total: json['total'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'limit': limit,
      'total': total,
    };
  }

  int get totalPages => (total / limit).ceil();
  bool get hasNextPage => page < totalPages;
  bool get hasPreviousPage => page > 1;
}

class RhymeModel {
  final String? id;
  final String title;
  final String language;
  final String category;
  final String ageGroup;
  final String audioUrl;
  final String text;
  final Map<String, dynamic>? animationData;
  final String? thumbnailUrl;
  final bool? isTrending;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  RhymeModel({
    this.id,
    required this.title,
    required this.language,
    required this.category,
    required this.ageGroup,
    required this.audioUrl,
    required this.text,
    this.animationData,
    this.thumbnailUrl,
    this.isTrending,
    this.createdAt,
    this.updatedAt,
  });

  factory RhymeModel.fromJson(Map<String, dynamic> json) {
    return RhymeModel(
      id: json['_id'] ?? json['id'],
      title: json['title'] ?? '',
      language: json['language'] ?? '',
      category: json['category'] ?? '',
      ageGroup: json['ageGroup'] ?? '',
      audioUrl: json['audioUrl'] ?? '',
      text: json['text'] ?? '',
      animationData: json['animationData'],
      thumbnailUrl: json['thumbnailUrl'],
      isTrending: json['isTrending'],
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'language': language,
      'category': category,
      'ageGroup': ageGroup,
      'audioUrl': audioUrl,
      'text': text,
      if (animationData != null) 'animationData': animationData,
      if (thumbnailUrl != null) 'thumbnailUrl': thumbnailUrl,
      if (isTrending != null) 'isTrending': isTrending,
    };
  }

  static List<RhymeModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => RhymeModel.fromJson(json)).toList();
  }
}

class ContentModel {
  final String? id;
  final String title;
  final String language;
  final String category;
  final String ageGroup;
  final String imageUrl;
  final String audioDescription;
  final String? description;
  final bool? isTrending;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ContentModel({
    this.id,
    required this.title,
    required this.language,
    required this.category,
    required this.ageGroup,
    required this.imageUrl,
    required this.audioDescription,
    this.description,
    this.isTrending,
    this.createdAt,
    this.updatedAt,
  });

  factory ContentModel.fromJson(Map<String, dynamic> json) {
    return ContentModel(
      id: json['_id'] ?? json['id'],
      title: json['title'] ?? '',
      language: json['language'] ?? '',
      category: json['category'] ?? '',
      ageGroup: json['ageGroup'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      audioDescription: json['audioDescription'] ?? '',
      description: json['description'],
      isTrending: json['isTrending'],
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'language': language,
      'category': category,
      'ageGroup': ageGroup,
      'imageUrl': imageUrl,
      'audioDescription': audioDescription,
      if (description != null) 'description': description,
      if (isTrending != null) 'isTrending': isTrending,
    };
  }

  static List<ContentModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => ContentModel.fromJson(json)).toList();
  }
}

class UserModel {
  final String? id;
  final String deviceId;
  final String role;
  final UserPreferences? preferences;
  final UsageLimits? usageLimits;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  UserModel({
    this.id,
    required this.deviceId,
    required this.role,
    this.preferences,
    this.usageLimits,
    this.createdAt,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? json['id'],
      deviceId: json['deviceId'] ?? '',
      role: json['role'] ?? 'Child',
      preferences: json['preferences'] != null
          ? UserPreferences.fromJson(json['preferences'])
          : null,
      usageLimits: json['usageLimits'] != null
          ? UsageLimits.fromJson(json['usageLimits'])
          : null,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'deviceId': deviceId,
      'role': role,
      if (preferences != null) 'preferences': preferences!.toJson(),
      if (usageLimits != null) 'usageLimits': usageLimits!.toJson(),
    };
  }
}

class UserPreferences {
  final String? language;
  final String? ageGroup;
  final List<String>? favoriteCategories;

  UserPreferences({
    this.language,
    this.ageGroup,
    this.favoriteCategories,
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      language: json['language'],
      ageGroup: json['ageGroup'],
      favoriteCategories: json['favoriteCategories'] != null
          ? List<String>.from(json['favoriteCategories'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (language != null) 'language': language,
      if (ageGroup != null) 'ageGroup': ageGroup,
      if (favoriteCategories != null) 'favoriteCategories': favoriteCategories,
    };
  }
}

class UsageLimits {
  final int? dailyMinutes;
  final String? startTime;
  final String? endTime;
  final bool? isEnabled;

  UsageLimits({
    this.dailyMinutes,
    this.startTime,
    this.endTime,
    this.isEnabled,
  });

  factory UsageLimits.fromJson(Map<String, dynamic> json) {
    return UsageLimits(
      dailyMinutes: json['dailyMinutes'],
      startTime: json['startTime'],
      endTime: json['endTime'],
      isEnabled: json['isEnabled'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (dailyMinutes != null) 'dailyMinutes': dailyMinutes,
      if (startTime != null) 'startTime': startTime,
      if (endTime != null) 'endTime': endTime,
      if (isEnabled != null) 'isEnabled': isEnabled,
    };
  }
}

class FavoriteModel {
  final String? id;
  final String userId;
  final String contentId;
  final String contentType;
  final DateTime? createdAt;

  FavoriteModel({
    this.id,
    required this.userId,
    required this.contentId,
    required this.contentType,
    this.createdAt,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      id: json['_id'] ?? json['id'],
      userId: json['userId'] ?? '',
      contentId: json['contentId'] ?? '',
      contentType: json['contentType'] ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'userId': userId,
      'contentId': contentId,
      'contentType': contentType,
    };
  }

  static List<FavoriteModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => FavoriteModel.fromJson(json)).toList();
  }
}

class SettingsModel {
  final String? id;
  final String userId;
  final String? language;
  final bool? notificationsEnabled;
  final bool? soundEnabled;
  final bool? musicEnabled;
  final UsageLimits? usageLimits;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  SettingsModel({
    this.id,
    required this.userId,
    this.language,
    this.notificationsEnabled,
    this.soundEnabled,
    this.musicEnabled,
    this.usageLimits,
    this.createdAt,
    this.updatedAt,
  });

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      id: json['_id'] ?? json['id'],
      userId: json['userId'] ?? '',
      language: json['language'],
      notificationsEnabled: json['notificationsEnabled'],
      soundEnabled: json['soundEnabled'],
      musicEnabled: json['musicEnabled'],
      usageLimits: json['usageLimits'] != null
          ? UsageLimits.fromJson(json['usageLimits'])
          : null,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'userId': userId,
      if (language != null) 'language': language,
      if (notificationsEnabled != null)
        'notificationsEnabled': notificationsEnabled,
      if (soundEnabled != null) 'soundEnabled': soundEnabled,
      if (musicEnabled != null) 'musicEnabled': musicEnabled,
      if (usageLimits != null) 'usageLimits': usageLimits!.toJson(),
    };
  }
}

class DeleteResponseModel {
  final bool success;
  final String message;

  DeleteResponseModel({
    required this.success,
    required this.message,
  });

  factory DeleteResponseModel.fromJson(Map<String, dynamic> json) {
    return DeleteResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }
}