class UserPreferences {
  final String language;
  final int ageGroup;
  final int usageTimeLimit;
  final bool onboardingCompleted;

  UserPreferences({
    this.language = 'English',
    this.ageGroup = 2,
    this.usageTimeLimit = 30,
    this.onboardingCompleted = false,
  });

  UserPreferences copyWith({
    String? language,
    int? ageGroup,
    int? usageTimeLimit,
    bool? onboardingCompleted,
  }) {
    return UserPreferences(
      language: language ?? this.language,
      ageGroup: ageGroup ?? this.ageGroup,
      usageTimeLimit: usageTimeLimit ?? this.usageTimeLimit,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'language': language,
      'ageGroup': ageGroup,
      'usageTimeLimit': usageTimeLimit,
      'onboardingCompleted': onboardingCompleted,
    };
  }

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      language: json['language'] ?? 'English',
      ageGroup: json['ageGroup'] ?? 2,
      usageTimeLimit: json['usageTimeLimit'] ?? 30,
      onboardingCompleted: json['onboardingCompleted'] ?? false,
    );
  }
}