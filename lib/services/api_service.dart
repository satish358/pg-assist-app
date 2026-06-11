import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // Singleton pattern
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // Determine base URL dynamically based on platform
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:8080';
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:8080';
    } else {
      return 'http://localhost:8080';
    }
  }

  // SharedPreferences keys
  static const String _keyAccessToken = 'access_token';
  static const String _keyRefreshToken = 'refresh_token';
  static const String _keyUserPayload = 'user_payload';

  // In-memory token caching to avoid repeated SharedPreferences reads
  String? _accessToken;
  String? _refreshToken;

  // Callback to notify AppState when logout is forced due to expired session
  VoidCallback? onSessionExpired;

  // Retrieve cached tokens or load from SharedPreferences
  Future<String?> getAccessToken() async {
    if (_accessToken != null) return _accessToken;
    final prefs = await SharedPreferences.getInstance();
    _accessToken = prefs.getString(_keyAccessToken);
    return _accessToken;
  }

  Future<String?> getRefreshToken() async {
    if (_refreshToken != null) return _refreshToken;
    final prefs = await SharedPreferences.getInstance();
    _refreshToken = prefs.getString(_keyRefreshToken);
    return _refreshToken;
  }

  // Save tokens to SharedPreferences
  Future<void> saveSession({
    required String accessToken,
    required String refreshToken,
    Map<String, dynamic>? userPayload,
  }) async {
    _accessToken = accessToken;
    _refreshToken = refreshToken;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyAccessToken, accessToken);
    await prefs.setString(_keyRefreshToken, refreshToken);
    if (userPayload != null) {
      await prefs.setString(_keyUserPayload, jsonEncode(userPayload));
    }
  }

  // Clear tokens from SharedPreferences
  Future<void> clearSession() async {
    _accessToken = null;
    _refreshToken = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyAccessToken);
    await prefs.remove(_keyRefreshToken);
    await prefs.remove(_keyUserPayload);
  }

  // Get persisted user profile payload
  Future<Map<String, dynamic>?> getSavedUserPayload() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_keyUserPayload);
    if (data != null) {
      try {
        return jsonDecode(data) as Map<String, dynamic>;
      } catch (e) {
        debugPrint('Error decoding saved user: $e');
      }
    }
    return null;
  }

  // API Call Wrapper: sends requests and handles 401 token refreshing
  Future<http.Response> _sendRequest(
    String method,
    String path, {
    Map<String, String>? headers,
    Object? body,
    bool isRetry = false,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    final reqHeaders = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (headers != null) {
      reqHeaders.addAll(headers);
    }

    // Attach Bearer Token if available
    final token = await getAccessToken();
    if (token != null && !reqHeaders.containsKey('Authorization')) {
      reqHeaders['Authorization'] = 'Bearer $token';
    }

    http.Response response;
    try {
      final jsonBody = body != null ? jsonEncode(body) : null;
      switch (method.toUpperCase()) {
        case 'GET':
          response = await http.get(uri, headers: reqHeaders);
          break;
        case 'POST':
          response = await http.post(uri, headers: reqHeaders, body: jsonBody);
          break;
        case 'PUT':
          response = await http.put(uri, headers: reqHeaders, body: jsonBody);
          break;
        case 'PATCH':
          response = await http.patch(uri, headers: reqHeaders, body: jsonBody);
          break;
        case 'DELETE':
          response = await http.delete(uri, headers: reqHeaders);
          break;
        default:
          throw Exception('Unsupported HTTP method: $method');
      }
    } catch (e) {
      debugPrint('Network error in ApiService ($method $path): $e');
      rethrow;
    }

    // Handle token expiration: attempt silent refresh once on 401 Unauthorized
    // (excluding path endpoints like login, register, and refresh itself to prevent infinite loops)
    if (response.statusCode == 401 && !isRetry && !path.contains('/auth/')) {
      debugPrint('401 Unauthorized received for $path. Attempting token refresh...');
      final refreshSuccess = await refreshSession();
      if (refreshSuccess) {
        // Retry the original request with the new access token
        return _sendRequest(method, path, headers: headers, body: body, isRetry: true);
      } else {
        debugPrint('Token refresh failed. Logging out...');
        await clearSession();
        if (onSessionExpired != null) {
          onSessionExpired!();
        }
      }
    }

    return response;
  }

  // Refresh Session using Refresh Token
  Future<bool> refreshSession() async {
    final rToken = await getRefreshToken();
    if (rToken == null) {
      return false;
    }

    try {
      final uri = Uri.parse('$baseUrl/api/v1/auth/refresh');
      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'refreshToken': rToken}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final newAccessToken = data['accessToken'] as String;
        final newRefreshToken = data['refreshToken'] as String;

        await saveSession(
          accessToken: newAccessToken,
          refreshToken: newRefreshToken,
        );
        debugPrint('Session successfully refreshed.');
        return true;
      } else {
        debugPrint('Session refresh failed with status: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      debugPrint('Exception while refreshing session: $e');
      return false;
    }
  }

  // Helper Methods for Public Consumption
  Future<http.Response> get(String path, {Map<String, String>? headers}) =>
      _sendRequest('GET', path, headers: headers);

  Future<http.Response> post(String path, {Map<String, String>? headers, Object? body}) =>
      _sendRequest('POST', path, headers: headers, body: body);

  Future<http.Response> put(String path, {Map<String, String>? headers, Object? body}) =>
      _sendRequest('PUT', path, headers: headers, body: body);

  Future<http.Response> patch(String path, {Map<String, String>? headers, Object? body}) =>
      _sendRequest('PATCH', path, headers: headers, body: body);

  Future<http.Response> delete(String path, {Map<String, String>? headers}) =>
      _sendRequest('DELETE', path, headers: headers);
}
