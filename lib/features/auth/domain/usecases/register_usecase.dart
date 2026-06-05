import '../repositories/auth_repository.dart';
import '../entities/user_entity.dart';

class RegisterUseCase {
  final AuthRepository _repository;

  RegisterUseCase(this._repository);

  Future<UserEntity> call(String name, String email, String password) {
    if (name.isEmpty) throw ArgumentError('El nombre es requerido');
    if (email.isEmpty) throw ArgumentError('El correo es requerido');
    if (!email.contains('@')) throw ArgumentError('Correo inválido');
    if (password.isEmpty) throw ArgumentError('La contraseña es requerida');
    if (password.length < 6) throw ArgumentError('La contraseña debe tener al menos 6 caracteres');
    return _repository.register(name, email, password);
  }
}
