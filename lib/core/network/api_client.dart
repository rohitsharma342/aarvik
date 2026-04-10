import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:aarvik_app/core/config/api_config.dart';
import 'package:aarvik_app/core/network/api_exception.dart';

class ApiClient {
  final http.Client _client;
  final String _baseUrl;
  final Duration _timeout;

  ApiClient({
    http.Client? client,
    String? baseUrl,
    Duration? timeout,
  })  : _client = client ?? http.Client(),
        _baseUrl = baseUrl ?? ApiConfig.baseUrl,
        _timeout = timeout ?? ApiConfig.timeout;

  Future<dynamic> get(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    final uri = _buildUri(endpoint, queryParameters);
    final response = await _executeRequest(
      () => _client.get(uri, headers: _mergeHeaders(headers)),
    );
    return _handleResponse(response);
  }

  Future<dynamic> post(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    final uri = _buildUri(endpoint, queryParameters);
    final requestBody = body ?? data;
    final response = await _executeRequest(
      () => _client.post(
        uri,
        headers: _mergeHeaders(headers),
        body: requestBody != null ? jsonEncode(requestBody) : null,
      ),
    );
    return _handleResponse(response);
  }

  Future<dynamic> put(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    final uri = _buildUri(endpoint, queryParameters);
    final requestBody = body ?? data;
    final response = await _executeRequest(
      () => _client.put(
        uri,
        headers: _mergeHeaders(headers),
        body: requestBody != null ? jsonEncode(requestBody) : null,
      ),
    );
    return _handleResponse(response);
  }

  Future<dynamic> patch(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    final uri = _buildUri(endpoint, queryParameters);
    final requestBody = body ?? data;
    final response = await _executeRequest(
      () => _client.patch(
        uri,
        headers: _mergeHeaders(headers),
        body: requestBody != null ? jsonEncode(requestBody) : null,
      ),
    );
    return _handleResponse(response);
  }

  Future<dynamic> delete(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    final uri = _buildUri(endpoint, queryParameters);
    final requestBody = body ?? data;
    final response = await _executeRequest(
      () => _client.delete(
        uri,
        headers: _mergeHeaders(headers),
        body: requestBody != null ? jsonEncode(requestBody) : null,
      ),
    );
    return _handleResponse(response);
  }

  Uri _buildUri(String endpoint, Map<String, dynamic>? queryParameters) {
    final path = endpoint.startsWith('/') ? endpoint : '/$endpoint';
    final fullUrl = '$_baseUrl$path';
    final uri = Uri.parse(fullUrl);
    if (queryParameters != null && queryParameters.isNotEmpty) {
      final stringParams = queryParameters.map(
        (key, value) => MapEntry(key, value?.toString() ?? ''),
      );
      stringParams.removeWhere((key, value) => value.isEmpty);
      return uri.replace(queryParameters: stringParams);
    }
    return uri;
  }

  Map<String, String> _mergeHeaders(Map<String, String>? headers) {
    final mergedHeaders = Map<String, String>.from(ApiConfig.defaultHeaders);
    if (headers != null) {
      mergedHeaders.addAll(headers);
    }
    return mergedHeaders;
  }

  Future<http.Response> _executeRequest(
    Future<http.Response> Function() request,
  ) async {
    try {
      return await request().timeout(_timeout);
    } on TimeoutException {
      throw ApiException.timeout();
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException.network(e.toString());
    }
  }

  dynamic _handleResponse(http.Response response) {
    final statusCode = response.statusCode;
    dynamic responseBody;
    try {
      if (response.body.isNotEmpty) {
        responseBody = jsonDecode(response.body);
      }
    } catch (_) {
      responseBody = response.body;
    }
    if (statusCode >= 200 && statusCode < 300) {
      return responseBody;
    }
    throw ApiException.fromStatusCode(statusCode, responseBody);
  }

  void dispose() {
    _client.close();
  }
}