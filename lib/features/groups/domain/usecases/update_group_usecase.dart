import '../repositories/group_repository.dart';
import '../entities/group_entity.dart';

class UpdateGroupUseCase {
  final GroupRepository _repository;

  UpdateGroupUseCase(this._repository);

  Future<GroupEntity> call(String groupId, String name, String? description, String currency) {
    if (groupId.isEmpty) throw ArgumentError('ID de grupo requerido');
    if (name.trim().isEmpty) throw ArgumentError('El nombre del grupo es requerido');
    return _repository.updateGroup(groupId, name.trim(), description?.trim(), currency);
  }
}
