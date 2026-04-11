class ApiException implements Exception {
  final int statusCode;
  final String message;
  final dynamic data;

  ApiException({
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory ApiException.fromStatusCode(int statusCode, [String? body]) {
    String message;
    switch (statusCode) {
      case 400:
        message = 'Bad request';
        break;
      case 401:
        message = 'Unauthorized';
        break;
      case 403:
        message = 'Forbidden';
        break;
      case 404:
        message = 'Not found';
        break;
      case 408:
        message = 'Request timeout';
        break;
      case 500:
        message = 'Internal server error';
        break;
      case 502:
        message = 'Bad gateway';
        break;
      case 503:
        message = 'Service unavailable';
        break;
      default:
        message = 'Request failed with status: $statusCode';
    }
    return ApiException(
      statusCode: statusCode,
      message: message,
      data: body,
    );
  }

  factory ApiException.timeout() {
    return ApiException(
      statusCode: 408,
      message: 'Request timeout',
    );
  }

  factory ApiException.network([String? details]) {
    return ApiException(
      statusCode: 0,
      message: details ?? 'Network error',
    );
  }

  @override
  String toString() => 'ApiException: [$statusCode] $message';
}