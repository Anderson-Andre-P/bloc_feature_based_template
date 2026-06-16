import 'dart:convert';
import 'package:http/http.dart' as http;
import '../error/exceptions.dart';
import '../storage/secure_storage_service.dart';
import '../utils/constants.dart';
import 'api_endpoints.dart';

class HttpClient {
  final http.Client _client;
  final SecureStorageService _storage;

  const HttpClient(this._client, this._storage);

  Future<Map<String, dynamic>> get(String path) async {
    final response = await _sendRequest(() async {
      final token = await _storage.read(StorageKeys.token);
      return _client.get(
        Uri.parse('${ApiEndpoints.baseUrl}$path'),
        headers: _headers(token),
      );
    });
    return _parseResponse(response);
  }

  Future<Map<String, dynamic>> post(String path, Map<String, dynamic> body) async {
    final response = await _sendRequest(() async {
      final token = await _storage.read(StorageKeys.token);
      return _client.post(
        Uri.parse('${ApiEndpoints.baseUrl}$path'),
        headers: _headers(token),
        body: jsonEncode(body),
      );
    });
    return _parseResponse(response);
  }

  Map<String, String> _headers(String? token) => {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

  Future<http.Response> _sendRequest(Future<http.Response> Function() fn) async {
    try {
      return await fn();
    } catch (_) {
      throw const NetworkException();
    }
  }

  Map<String, dynamic> _parseResponse(http.Response response) {
    if (response.statusCode == 401) throw const UnauthorizedException();
    if (response.statusCode >= 500) throw ServerException('Status ${response.statusCode}');
    if (response.statusCode >= 400) throw ServerException('Status ${response.statusCode}');
    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
