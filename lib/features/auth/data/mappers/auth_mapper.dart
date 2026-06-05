import '../models/auth_models.dart';
import '../../domain/entities/user_entity.dart';

class AuthMapper {
  static UserEntity toEntity(UserDto dto) {
    return UserEntity(
      id: dto.id,
      name: dto.name,
      email: dto.email,
      avatarUrl: dto.avatarUrl,
      createdAt: dto.createdAt != null ? DateTime.tryParse(dto.createdAt!) : null,
    );
  }
}
