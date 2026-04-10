const String defaultBaseUrl = 'http://localhost:22336/api';

class ApiConfig {
  static const String baseUrl = defaultBaseUrl;
  static const Duration timeout = Duration(seconds: 30);
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}