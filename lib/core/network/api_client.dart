import 'dart:async';
import 'dart:convert';
import 'dart:io';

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
    int? timeoutSeconds,
  })  : _client = client ?? http.Client(),
        _baseUrl = baseUrl ?? defaultBaseUrl,
        _timeout = Duration(seconds: timeoutSeconds ?? defaultTimeoutSeconds);

  Map<String, String> get _defaultHeaders => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  Uri _buildUri(String endpoint, [Map<String, dynamic>? queryParameters]) {
    final uri = Uri.parse('$_baseUrl$endpoint');
    if (queryParameters != null && queryParameters.isNotEmpty) {
      final filteredParams = <String, String>{};
      queryParameters.forEach((key, value) {
        if (value != null) {
          filteredParams[key] = value.toString();
        }
      });
      return uri.replace(queryParameters: filteredParams);
    }
    return uri;
  }

  Future<dynamic> _handleResponse(http.Response response) async {
    final statusCode = response.statusCode;
    dynamic body;

    try {
      if (response.body.isNotEmpty) {
        body = json.decode(response.body);
      }
    } catch (_) {
      body = response.body;
    }

    if (statusCode >= 200 && statusCode < 300) {
      return body;
    }

    String message = 'Request failed with status: $statusCode';
    if (body is Map<String, dynamic> && body.containsKey('message')) {
      message = body['message'];
    }

    throw ApiException(
      statusCode: statusCode,
      message: message,
      data: body,
    );
  }

  Future<dynamic> _executeRequest(
    Future<http.Response> Function() request,
  ) async {
    try {
      final response = await request().timeout(_timeout);
      return _handleResponse(response);
    } on TimeoutException {
      throw ApiException(
        statusCode: 408,
        message: 'Request timed out',
      );
    } on SocketException catch (e) {
      throw NetworkException(message: 'Network error: ${e.message}');
    } on http.ClientException catch (e) {
      throw NetworkException(message: 'Client error: ${e.message}');
    }
  }

  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(endpoint, queryParameters);
    return _executeRequest(
      () => _client.get(
        uri,
        headers: {..._defaultHeaders, ...?headers},
      ),
    );
  }

  Future<dynamic> post(
    String endpoint, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(endpoint, queryParameters);
    return _executeRequest(
      () => _client.post(
        uri,
        headers: {..._defaultHeaders, ...?headers},
        body: body != null ? json.encode(body) : null,
      ),
    );
  }

  Future<dynamic> put(
    String endpoint, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(endpoint, queryParameters);
    return _executeRequest(
      () => _client.put(
        uri,
        headers: {..._defaultHeaders, ...?headers},
        body: body != null ? json.encode(body) : null,
      ),
    );
  }

  Future<dynamic> patch(
    String endpoint, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(endpoint, queryParameters);
    return _executeRequest(
      () => _client.patch(
        uri,
        headers: {..._defaultHeaders, ...?headers},
        body: body != null ? json.encode(body) : null,
      ),
    );
  }

  Future<dynamic> delete(
    String endpoint, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(endpoint, queryParameters);
    return _executeRequest(
      () => _client.delete(
        uri,
        headers: {..._defaultHeaders, ...?headers},
        body: body != null ? json.encode(body) : null,
      ),
    );
  }

  void dispose() {
    _client.close();
  }
}
