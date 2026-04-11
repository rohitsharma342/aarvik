class RecentlyPlayedModel {
  final String userId;
  final String contentId;
  final String playedAt;

  RecentlyPlayedModel({
    required this.userId,
    required this.contentId,
    required this.playedAt,
  });

  factory RecentlyPlayedModel.fromJson(Map<String, dynamic> json) {
    try {
      return RecentlyPlayedModel(
        userId: json['userId']?.toString() ?? '',
        contentId: json['contentId']?.toString() ?? '',
        playedAt: json['playedAt']?.toString() ?? '',
      );
    } catch (e) {
      return RecentlyPlayedModel(
        userId: '',
        contentId: '',
        playedAt: '',
      );
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'contentId': contentId,
      'playedAt': playedAt,
    };
  }
}