class ApiEndpoints {
  static const String rhymes = '/rhymes';
  static const String trendingRhymes = '/rhymes/trending';
  static String rhymeById(String id) => '/rhymes/$id';

  static const String content = '/content';
  static String contentById(String id) => '/content/$id';

  static const String users = '/users';
  static String userById(String id) => '/users/$id';
  static String userByDeviceId(String deviceId) => '/users/device/$deviceId';

  static const String favorites = '/favorites';
  static String favoritesByUserId(String userId) => '/favorites/user/$userId';
}
