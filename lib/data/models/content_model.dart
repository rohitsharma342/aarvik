class ContentModel {
  final String id;
  final String title;
  final String titleHindi;
  final String description;
  final String descriptionHindi;
  final String imageUrl;
  final String audioUrl;
  final String category;
  final bool isTrending;
  final int playCount;
  final String createdAt;

  ContentModel({
    required this.id,
    required this.title,
    required this.titleHindi,
    required this.description,
    required this.descriptionHindi,
    required this.imageUrl,
    required this.audioUrl,
    required this.category,
    required this.isTrending,
    required this.playCount,
    required this.createdAt,
  });

  factory ContentModel.fromJson(Map<String, dynamic> json) {
    try {
      return ContentModel(
        id: json['id']?.toString() ?? '',
        title: json['title']?.toString() ?? '',
        titleHindi: json['titleHindi']?.toString() ?? '',
        description: json['description']?.toString() ?? '',
        descriptionHindi: json['descriptionHindi']?.toString() ?? '',
        imageUrl: json['imageUrl']?.toString() ?? '',
        audioUrl: json['audioUrl']?.toString() ?? '',
        category: json['category']?.toString() ?? '',
        isTrending: json['isTrending'] == true,
        playCount: (json['playCount'] as num?)?.toInt() ?? 0,
        createdAt: json['createdAt']?.toString() ?? '',
      );
    } catch (e) {
      return ContentModel(
        id: '',
        title: 'Error loading content',
        titleHindi: '',
        description: '',
        descriptionHindi: '',
        imageUrl: '',
        audioUrl: '',
        category: '',
        isTrending: false,
        playCount: 0,
        createdAt: '',
      );
    }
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
      'category': category,
      'isTrending': isTrending,
      'playCount': playCount,
      'createdAt': createdAt,
    };
  }

  ContentModel copyWith({
    String? id,
    String? title,
    String? titleHindi,
    String? description,
    String? descriptionHindi,
    String? imageUrl,
    String? audioUrl,
    String? category,
    bool? isTrending,
    int? playCount,
    String? createdAt,
  }) {
    return ContentModel(
      id: id ?? this.id,
      title: title ?? this.title,
      titleHindi: titleHindi ?? this.titleHindi,
      description: description ?? this.description,
      descriptionHindi: descriptionHindi ?? this.descriptionHindi,
      imageUrl: imageUrl ?? this.imageUrl,
      audioUrl: audioUrl ?? this.audioUrl,
      category: category ?? this.category,
      isTrending: isTrending ?? this.isTrending,
      playCount: playCount ?? this.playCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}