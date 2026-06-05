import '../models/group_models.dart';
import '../../domain/entities/group_entity.dart';

class GroupMapper {
  static GroupEntity toEntity(GroupDto dto) {
    return GroupEntity(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      currency: dto.currency,
      createdBy: dto.createdBy,
      createdAt: DateTime.tryParse(dto.createdAt) ?? DateTime.now(),
      memberCount: dto.memberCount,
    );
  }

  static MemberEntity memberToEntity(MemberDto dto) {
    return MemberEntity(
      id: dto.id,
      groupId: dto.groupId,
      userId: dto.userId,
      role: dto.role,
      joinedAt: DateTime.tryParse(dto.joinedAt) ?? DateTime.now(),
      user: dto.user != null ? memberUserToEntity(dto.user!) : null,
    );
  }

  static MemberUser memberUserToEntity(MemberUserDto dto) {
    return MemberUser(
      id: dto.id,
      name: dto.name,
      email: dto.email,
      avatarUrl: dto.avatarUrl,
    );
  }
}
