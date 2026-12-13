import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

/// Client for the existing EVRUNI account and wallet APIs.
class EvruniApi {
  EvruniApi({String baseUrl = 'https://evruni.ru', http.Client? client})
      : _baseUri = Uri.parse(baseUrl),
        _client = client ?? http.Client();

  final Uri _baseUri;
  final http.Client _client;
  static const _storage = FlutterSecureStorage();
  static const _accessKey = 'evruni_mobile_access_token';
  static const _refreshKey = 'evruni_mobile_refresh_token';

  Uri _uri(String path, [Map<String, String>? query]) =>
      _baseUri.replace(path: path, queryParameters: query);

  Map<String, dynamic> _decode(http.Response response) {
    final dynamic decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw EvruniApiException('Unexpected server response', response.statusCode);
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw EvruniApiException(
          (decoded['error'] ?? 'Request failed').toString(), response.statusCode);
    }
    return decoded;
  }

  Future<void> login(String email, String password) async {
    final response = await _client.post(
      _uri('/api/mobile_auth.php', {'action': 'login'}),
      headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
      body: jsonEncode({'email': email.trim(), 'password': password}),
    );
    final tokens = _decode(response)['tokens'] as Map<String, dynamic>?;
    if (tokens == null) throw EvruniApiException('Tokens were not returned', 500);
    await _storage.write(key: _accessKey, value: tokens['access_token'] as String?);
    await _storage.write(key: _refreshKey, value: tokens['refresh_token'] as String?);
  }

  Future<bool> refreshSession() async {
    final refresh = await _storage.read(key: _refreshKey);
    if (refresh == null || refresh.isEmpty) return false;
    try {
      final response = await _client.post(
        _uri('/api/mobile_auth.php', {'action': 'refresh'}),
        headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
        body: jsonEncode({'refresh_token': refresh}),
      );
      final tokens = _decode(response)['tokens'] as Map<String, dynamic>?;
      if (tokens == null) return false;
      await _storage.write(key: _accessKey, value: tokens['access_token'] as String?);
      await _storage.write(key: _refreshKey, value: tokens['refresh_token'] as String?);
      return true;
    } on EvruniApiException {
      await logout(localOnly: true);
      return false;
    }
  }

  Future<Map<String, dynamic>> getProfile() => _authorizedGet('/api/profile.php');

  Future<Map<String, dynamic>> getWalletHistory({int limit = 25, int offset = 0}) =>
      _authorizedGet('/api/wallet_history.php', {'limit': '$limit', 'offset': '$offset'});

  Future<Map<String, dynamic>> getMyGenerations({int limit = 20, int offset = 0}) =>
      _authorizedGet('/api/my_generations.php', {'limit': '$limit', 'offset': '$offset'});

  Future<Map<String, dynamic>> _authorizedGet(String path,
      [Map<String, String>? query]) async {
    var token = await _storage.read(key: _accessKey);
    if (token == null || token.isEmpty) {
      if (!await refreshSession()) {
        throw EvruniApiException('Authentication required', 401);
      }
      token = await _storage.read(key: _accessKey);
    }
    var response = await _client.get(_uri(path, query), headers: {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    });
    if (response.statusCode == 401 && await refreshSession()) {
      token = await _storage.read(key: _accessKey);
      response = await _client.get(_uri(path, query), headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      });
    }
    return _decode(response);
  }

  Future<void> logout({bool localOnly = false}) async {
    final access = await _storage.read(key: _accessKey);
    final refresh = await _storage.read(key: _refreshKey);
    if (!localOnly && (access != null || refresh != null)) {
      await _client.post(
        _uri('/api/mobile_auth.php', {'action': 'logout'}),
        headers: {
          'Content-Type': 'application/json',
          if (access != null) 'Authorization': 'Bearer $access',
        },
        body: jsonEncode({'refresh_token': refresh ?? ''}),
      );
    }
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }

  Future<bool> get hasStoredSession async =>
      (await _storage.read(key: _refreshKey))?.isNotEmpty ?? false;

  void close() => _client.close();
}

class EvruniApiException implements Exception {
  const EvruniApiException(this.message, this.statusCode);
  final String message;
  final int statusCode;

  @override
  String toString() => message;
}
