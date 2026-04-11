class FavoriteModel {
  final String userId;
  final String contentId;
  final String createdAt;

  FavoriteModel({
    required this.userId,
    required this.contentId,
    required this.createdAt,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    try {
      return FavoriteModel(
        userId: json['userId']?.toString() ?? '',
        contentId: json['contentId']?.toString() ?? '',
        createdAt: json['createdAt']?.toString() ?? '',
      );
    } catch (e) {
      return FavoriteModel(
        userId: '',
        contentId: '',
        createdAt: '',
      );
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'contentId': contentId,
      'createdAt': createdAt,
    };
  }
}