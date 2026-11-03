import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../models/app_user.dart';
import 'api_client.dart';

class AuthService {
  static const String _tokenKey = 'learnquest_access_token';

  final FlutterSecureStorage _storage;

  late final ApiClient _apiClient;

  AuthService({
    FlutterSecureStorage? storage,
  }) : _storage = storage ?? const FlutterSecureStorage() {
    _apiClient = ApiClient(
      tokenProvider: getAccessToken,
    );
  }

  Future<AppUser> register({
    required String email,
    required String password,
    String? displayName,
  }) async {
    final response = await _apiClient.post(
      '/auth/register',
      body: {
        'email': email.trim(),
        'password': password,
        if (displayName != null && displayName.trim().isNotEmpty)
          'displayName': displayName.trim(),
      },
    );

    await _saveToken(response['accessToken'] as String);

    return AppUser.fromJson(
      Map<String, dynamic>.from(
        response['user'] as Map,
      ),
    );
  }

  Future<AppUser> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post(
      '/auth/login',
      body: {
        'email': email.trim(),
        'password': password,
      },
    );

    await _saveToken(response['accessToken'] as String);

    return AppUser.fromJson(
      Map<String, dynamic>.from(
        response['user'] as Map,
      ),
    );
  }

  Future<AppUser?> restoreSession() async {
    final token = await getAccessToken();

    if (token == null || token.isEmpty) {
      return null;
    }

    try {
      final response = await _apiClient.get(
        '/auth/me',
        authenticated: true,
      );

      return AppUser.fromJson(
        Map<String, dynamic>.from(
          response['user'] as Map,
        ),
      );
    } on ApiException catch (error) {
      if (error.statusCode == 401) {
        await logout();
        return null;
      }

      rethrow;
    }
  }

  Future<String?> getAccessToken() {
    return _storage.read(key: _tokenKey);
  }

  Future<void> logout() async {
    await _storage.delete(key: _tokenKey);
  }

  Future<void> _saveToken(String token) async {
    await _storage.write(
      key: _tokenKey,
      value: token,
    );
  }

  void dispose() {
    _apiClient.dispose();
  }
}