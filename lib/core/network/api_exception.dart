class ApiException implements Exception {
  final int statusCode;
  final String message;
  final dynamic data;

  ApiException({
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory ApiException.fromStatusCode(int statusCode, [dynamic responseBody]) {
    String message;
    switch (statusCode) {
      case 400:
        message = 'Bad Request';
        break;
      case 401:
        message = 'Unauthorized';
        break;
      case 403:
        message = 'Forbidden';
        break;
      case 404:
        message = 'Not Found';
        break;
      case 408:
        message = 'Request Timeout';
        break;
      case 422:
        message = 'Unprocessable Entity';
        break;
      case 429:
        message = 'Too Many Requests';
        break;
      case 500:
        message = 'Internal Server Error';
        break;
      case 502:
        message = 'Bad Gateway';
        break;
      case 503:
        message = 'Service Unavailable';
        break;
      case 504:
        message = 'Gateway Timeout';
        break;
      default:
        message = 'Unknown Error';
    }
    return ApiException(
      statusCode: statusCode,
      message: message,
      data: responseBody,
    );
  }

  factory ApiException.timeout() {
    return ApiException(
      statusCode: 408,
      message: 'Request Timeout',
    );
  }

  factory ApiException.network(String error) {
    return ApiException(
      statusCode: -1,
      message: 'Network Error: $error',
    );
  }

  @override
  String toString() {
    return 'ApiException(statusCode: $statusCode, message: $message, data: $data)';
  }
}