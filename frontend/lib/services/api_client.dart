import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClient {
  static const String serverUrl = 'http://127.0.0.1:3000';
  static const String apiBaseUrl = '$serverUrl/api/v1';

  final http.Client _client;
  final Future<String?> Function()? _tokenProvider;

  ApiClient({
    http.Client? client,
    Future<String?> Function()? tokenProvider,
  })  : _client = client ?? http.Client(),
        _tokenProvider = tokenProvider;

  Future<Map<String, dynamic>> health() async {
    final response = await _client.get(
      Uri.parse('$serverUrl/health'),
      headers: const {
        'Accept': 'application/json',
      },
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, String>? headers,
    bool authenticated = false,
  }) async {
    final response = await _client.get(
      Uri.parse('$apiBaseUrl$path'),
      headers: await _headers(
        headers,
        authenticated: authenticated,
      ),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
    bool authenticated = false,
  }) async {
    final response = await _client.post(
      Uri.parse('$apiBaseUrl$path'),
      headers: await _headers(
        headers,
        authenticated: authenticated,
        includeJson: true,
      ),
      body: body == null ? null : jsonEncode(body),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> put(
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
    bool authenticated = false,
  }) async {
    final response = await _client.put(
      Uri.parse('$apiBaseUrl$path'),
      headers: await _headers(
        headers,
        authenticated: authenticated,
        includeJson: true,
      ),
      body: body == null ? null : jsonEncode(body),
    );

    return _handleResponse(response);
  }

  Future<void> delete(
    String path, {
    Map<String, String>? headers,
    bool authenticated = false,
  }) async {
    final response = await _client.delete(
      Uri.parse('$apiBaseUrl$path'),
      headers: await _headers(
        headers,
        authenticated: authenticated,
      ),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(
        statusCode: response.statusCode,
        message: _extractErrorMessage(response),
      );
    }
  }

  Future<Map<String, String>> _headers(
    Map<String, String>? headers, {
    required bool authenticated,
    bool includeJson = false,
  }) async {
    final result = <String, String>{
      'Accept': 'application/json',
      if (includeJson) 'Content-Type': 'application/json',
      ...?headers,
    };

    if (authenticated && _tokenProvider != null) {
      final token = await _tokenProvider!();

      if (token != null && token.isNotEmpty) {
        result['Authorization'] = 'Bearer $token';
      }
    }

    return result;
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    dynamic decoded;

    if (response.body.isNotEmpty) {
      try {
        decoded = jsonDecode(response.body);
      } catch (_) {
        decoded = null;
      }
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }

      return <String, dynamic>{
        'data': decoded,
      };
    }

    throw ApiException(
      statusCode: response.statusCode,
      message: _extractErrorMessage(response),
    );
  }

  String _extractErrorMessage(http.Response response) {
    try {
      final decoded = jsonDecode(response.body);

      if (decoded is Map<String, dynamic>) {
        final message = decoded['message'];

        if (message is String && message.isNotEmpty) {
          return message;
        }

        final error = decoded['error'];

        if (error is String && error.isNotEmpty) {
          return error;
        }

        if (error is Map<String, dynamic>) {
          final errorMessage = error['message'];

          if (errorMessage is String && errorMessage.isNotEmpty) {
            return errorMessage;
          }
        }
      }
    } catch (_) {
      // Fall through to the generic status message.
    }

    return 'Request failed with status ${response.statusCode}.';
  }

  void dispose() {
    _client.close();
  }
}

class ApiException implements Exception {
  final int statusCode;
  final String message;

  const ApiException({
    required this.statusCode,
    required this.message,
  });

  @override
  String toString() {
    return 'ApiException($statusCode): $message';
  }
}