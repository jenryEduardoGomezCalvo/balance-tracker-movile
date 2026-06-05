import '../../../../core/http/http_client.dart';
import '../models/auth_models.dart';

class AuthDataSource {
  final HttpClient _httpClient;

  AuthDataSource(this._httpClient);

  Future<AuthResponseDto> login(String email, String password) async {
    final request = LoginRequestDto(email: email, password: password);
    final response = await _httpClient.post('/auth/login', body: request.toJson());
    return AuthResponseDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<AuthResponseDto> register(String name, String email, String password) async {
    final request = RegisterRequestDto(name: name, email: email, password: password);
    final response = await _httpClient.post('/auth/register', body: request.toJson());
    return AuthResponseDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<UserDto> getCurrentUser() async {
    final response = await _httpClient.get('/auth/me');
    return UserDto.fromJson(response.data as Map<String, dynamic>);
  }
}
