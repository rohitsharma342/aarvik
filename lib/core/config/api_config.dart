const String defaultBaseUrl = 'http://localhost:22336/api';

class ApiConfig {
  static String get baseUrl => defaultBaseUrl;
  
  static Duration get timeout => const Duration(seconds: 30);
}