class SettingsModel {
  final String userId;
  final String language;
  final int ageGroup;
  final int usageTimeLimit;
  final bool onboardingCompleted;

  SettingsModel({
    required this.userId,
    required this.language,
    required this.ageGroup,
    required this.usageTimeLimit,
    required this.onboardingCompleted,
  });

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    try {
      return SettingsModel(
        userId: json['userId']?.toString() ?? '',
        language: json['language']?.toString() ?? 'English',
        ageGroup: (json['ageGroup'] as num?)?.toInt() ?? 2,
        usageTimeLimit: (json['usageTimeLimit'] as num?)?.toInt() ?? 30,
        onboardingCompleted: json['onboardingCompleted'] == true,
      );
    } catch (e) {
      return SettingsModel(
        userId: '',
        language: 'English',
        ageGroup: 2,
        usageTimeLimit: 30,
        onboardingCompleted: false,
      );
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'language': language,
      'ageGroup': ageGroup,
      'usageTimeLimit': usageTimeLimit,
      'onboardingCompleted': onboardingCompleted,
    };
  }

  SettingsModel copyWith({
    String? userId,
    String? language,
    int? ageGroup,
    int? usageTimeLimit,
    bool? onboardingCompleted,
  }) {
    return SettingsModel(
      userId: userId ?? this.userId,
      language: language ?? this.language,
      ageGroup: ageGroup ?? this.ageGroup,
      usageTimeLimit: usageTimeLimit ?? this.usageTimeLimit,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }
}