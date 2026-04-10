class ApiException implements Exception {
  final int statusCode;
  final String message;
  final dynamic data;

  ApiException({
    required this.statusCode,
    required this.message,
    this.data,
  });

  @override
  String toString() {
    return 'ApiException(statusCode: $statusCode, message: $message, data: $data)';
  }

  bool get isClientError => statusCode >= 400 && statusCode < 500;
  bool get isServerError => statusCode >= 500 && statusCode < 600;
  bool get isNotFound => statusCode == 404;
  bool get isUnauthorized => statusCode == 401;
  bool get isForbidden => statusCode == 403;
  bool get isBadRequest => statusCode == 400;
  bool get isTimeout => statusCode == 408;
  bool get isNetworkError => statusCode == 0;
}

class NetworkException extends ApiException {
  NetworkException({String message = 'Network error occurred'})
      : super(statusCode: 0, message: message);
}

class TimeoutException extends ApiException {
  TimeoutException({String message = 'Request timed out'})
      : super(statusCode: 408, message: message);
}
