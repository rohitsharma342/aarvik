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
      page: json['page'] as int? ?? 1,
      limit: json['limit'] as int? ?? 20,
      total: json['total'] as int? ?? 0,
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
  final String id;
  final String title;
  final String language;
  final String category;
  final String ageGroup;
  final String audioUrl;
  final String text;
  final Map<String, dynamic>? animationData;
  final String? thumbnailUrl;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  RhymeModel({
    required this.id,
    required this.title,
    required this.language,
    required this.category,
    required this.ageGroup,
    required this.audioUrl,
    required this.text,
    this.animationData,
    this.thumbnailUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory RhymeModel.fromJson(Map<String, dynamic> json) {
    return RhymeModel(
      id: json['_id'] as String? ?? json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      language: json['language'] as String? ?? '',
      category: json['category'] as String? ?? '',
      ageGroup: json['ageGroup'] as String? ?? '',
      audioUrl: json['audioUrl'] as String? ?? '',
      text: json['text'] as String? ?? '',
      animationData: json['animationData'] as Map<String, dynamic>?,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'language': language,
      'category': category,
      'ageGroup': ageGroup,
      'audioUrl': audioUrl,
      'text': text,
      if (animationData != null) 'animationData': animationData,
      if (thumbnailUrl != null) 'thumbnailUrl': thumbnailUrl,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  static List<RhymeModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => RhymeModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}

class ContentModel {
  final String id;
  final String title;
  final String language;
  final String category;
  final String ageGroup;
  final String imageUrl;
  final String audioDescription;
  final String? description;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ContentModel({
    required this.id,
    required this.title,
    required this.language,
    required this.category,
    required this.ageGroup,
    required this.imageUrl,
    required this.audioDescription,
    this.description,
    this.createdAt,
    this.updatedAt,
  });

  factory ContentModel.fromJson(Map<String, dynamic> json) {
    return ContentModel(
      id: json['_id'] as String? ?? json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      language: json['language'] as String? ?? '',
      category: json['category'] as String? ?? '',
      ageGroup: json['ageGroup'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      audioDescription: json['audioDescription'] as String? ?? '',
      description: json['description'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'language': language,
      'category': category,
      'ageGroup': ageGroup,
      'imageUrl': imageUrl,
      'audioDescription': audioDescription,
      if (description != null) 'description': description,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  static List<ContentModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => ContentModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}

class UserPreferences {
  final String? language;
  final String? theme;

  UserPreferences({
    this.language,
    this.theme,
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      language: json['language'] as String?,
      theme: json['theme'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (language != null) 'language': language,
      if (theme != null) 'theme': theme,
    };
  }
}

class UsageLimits {
  final int? dailyMinutes;
  final int? sessionMinutes;

  UsageLimits({
    this.dailyMinutes,
    this.sessionMinutes,
  });

  factory UsageLimits.fromJson(Map<String, dynamic> json) {
    return UsageLimits(
      dailyMinutes: json['dailyMinutes'] as int?,
      sessionMinutes: json['sessionMinutes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (dailyMinutes != null) 'dailyMinutes': dailyMinutes,
      if (sessionMinutes != null) 'sessionMinutes': sessionMinutes,
    };
  }
}

class UserModel {
  final String id;
  final String deviceId;
  final String role;
  final UserPreferences? preferences;
  final UsageLimits? usageLimits;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  UserModel({
    required this.id,
    required this.deviceId,
    required this.role,
    this.preferences,
    this.usageLimits,
    this.createdAt,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] as String? ?? json['id'] as String? ?? '',
      deviceId: json['deviceId'] as String? ?? '',
      role: json['role'] as String? ?? 'user',
      preferences: json['preferences'] != null
          ? UserPreferences.fromJson(json['preferences'] as Map<String, dynamic>)
          : null,
      usageLimits: json['usageLimits'] != null
          ? UsageLimits.fromJson(json['usageLimits'] as Map<String, dynamic>)
          : null,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'deviceId': deviceId,
      'role': role,
      if (preferences != null) 'preferences': preferences!.toJson(),
      if (usageLimits != null) 'usageLimits': usageLimits!.toJson(),
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  static List<UserModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}

class FavoriteModel {
  final String id;
  final String userId;
  final String? rhymeId;
  final String? contentId;
  final String itemType;
  final DateTime? createdAt;

  FavoriteModel({
    required this.id,
    required this.userId,
    this.rhymeId,
    this.contentId,
    required this.itemType,
    this.createdAt,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      id: json['_id'] as String? ?? json['id'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
      rhymeId: json['rhymeId'] as String?,
      contentId: json['contentId'] as String?,
      itemType: json['itemType'] as String? ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      if (rhymeId != null) 'rhymeId': rhymeId,
      if (contentId != null) 'contentId': contentId,
      'itemType': itemType,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
    };
  }

  static List<FavoriteModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => FavoriteModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
