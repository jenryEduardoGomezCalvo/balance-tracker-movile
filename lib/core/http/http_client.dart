import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../storage/token_storage.dart';
import '../errors/failures.dart';

class ApiResponse {
  final bool success;
  final dynamic data;
  final String message;

  ApiResponse({
    required this.success,
    this.data,
    required this.message,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      success: json['success'] as bool? ?? false,
      data: json['data'],
      message: json['message'] as String? ?? '',
    );
  }
}

class HttpClient {
  final http.Client _client;
  final TokenStorage _tokenStorage;

  HttpClient(this._client, this._tokenStorage);

  Future<Map<String, String>> _headers() async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
    };
    final token = await _tokenStorage.getToken();
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  Future<ApiResponse> get(String endpoint) async {
    try {
      final response = await _client.get(
        Uri.parse('${AppConstants.baseUrl}$endpoint'),
        headers: await _headers(),
      );
      return _handleResponse(response);
    } catch (e) {
      throw ServerException('Error de conexión: $e');
    }
  }

  Future<ApiResponse> post(String endpoint, {Map<String, dynamic>? body}) async {
    try {
      final response = await _client.post(
        Uri.parse('${AppConstants.baseUrl}$endpoint'),
        headers: await _headers(),
        body: body != null ? jsonEncode(body) : null,
      );
      return _handleResponse(response);
    } catch (e) {
      throw ServerException('Error de conexión: $e');
    }
  }

  Future<ApiResponse> put(String endpoint, {Map<String, dynamic>? body}) async {
    try {
      final response = await _client.put(
        Uri.parse('${AppConstants.baseUrl}$endpoint'),
        headers: await _headers(),
        body: body != null ? jsonEncode(body) : null,
      );
      return _handleResponse(response);
    } catch (e) {
      throw ServerException('Error de conexión: $e');
    }
  }

  Future<ApiResponse> delete(String endpoint) async {
    try {
      final response = await _client.delete(
        Uri.parse('${AppConstants.baseUrl}$endpoint'),
        headers: await _headers(),
      );
      return _handleResponse(response);
    } catch (e) {
      throw ServerException('Error de conexión: $e');
    }
  }

  ApiResponse _handleResponse(http.Response response) {
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final apiResponse = ApiResponse.fromJson(body);

    if (response.statusCode == 401) {
      throw AuthException(apiResponse.message);
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return apiResponse;
    }

    throw ServerException(apiResponse.message);
  }
}
