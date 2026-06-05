import '../repositories/auth_repository.dart';
import '../entities/user_entity.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<UserEntity> call(String email, String password) {
    if (email.isEmpty) throw ArgumentError('El correo es requerido');
    if (password.isEmpty) throw ArgumentError('La contraseña es requerida');
    if (password.length < 6) throw ArgumentError('La contraseña debe tener al menos 6 caracteres');
    return _repository.login(email, password);
  }
}
