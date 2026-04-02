enum ContentCategory {
  rhymes,
  colors,
  maths,
  knowledge,
}

class ContentItem {
  final String id;
  final String title;
  final String titleHindi;
  final String description;
  final String descriptionHindi;
  final String imageUrl;
  final String audioUrl;
  final ContentCategory category;
  final bool isTrending;
  final int playCount;
  final DateTime createdAt;

  ContentItem({
    required this.id,
    required this.title,
    required this.titleHindi,
    required this.description,
    required this.descriptionHindi,
    required this.imageUrl,
    required this.audioUrl,
    required this.category,
    this.isTrending = false,
    this.playCount = 0,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  String getTitle(String language) {
    return language == 'Hindi' ? titleHindi : title;
  }

  String getDescription(String language) {
    return language == 'Hindi' ? descriptionHindi : description;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'titleHindi': titleHindi,
      'description': description,
      'descriptionHindi': descriptionHindi,
      'imageUrl': imageUrl,
      'audioUrl': audioUrl,
      'category': category.name,
      'isTrending': isTrending,
      'playCount': playCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ContentItem.fromJson(Map<String, dynamic> json) {
    return ContentItem(
      id: json['id'],
      title: json['title'],
      titleHindi: json['titleHindi'],
      description: json['description'],
      descriptionHindi: json['descriptionHindi'],
      imageUrl: json['imageUrl'],
      audioUrl: json['audioUrl'],
      category: ContentCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => ContentCategory.rhymes,
      ),
      isTrending: json['isTrending'] ?? false,
      playCount: json['playCount'] ?? 0,
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    );
  }
}