import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_datasource.dart';
import '../mappers/auth_mapper.dart';
import '../../../../core/storage/token_storage.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource _dataSource;
  final TokenStorage _tokenStorage;

  AuthRepositoryImpl(this._dataSource, this._tokenStorage);

  @override
  Future<UserEntity> login(String email, String password) async {
    final response = await _dataSource.login(email, password);
    await _tokenStorage.saveToken(response.token);
    return AuthMapper.toEntity(response.user);
  }

  @override
  Future<UserEntity> register(String name, String email, String password) async {
    final response = await _dataSource.register(name, email, password);
    await _tokenStorage.saveToken(response.token);
    return AuthMapper.toEntity(response.user);
  }

  @override
  Future<UserEntity> getCurrentUser() async {
    final userDto = await _dataSource.getCurrentUser();
    return AuthMapper.toEntity(userDto);
  }

  @override
  Future<void> logout() async {
    await _tokenStorage.deleteToken();
  }

  @override
  Future<bool> isAuthenticated() async {
    return await _tokenStorage.hasToken();
  }
}
