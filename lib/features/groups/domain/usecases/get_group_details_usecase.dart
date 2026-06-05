import '../repositories/group_repository.dart';
import '../entities/group_entity.dart';

class GetGroupDetailsUseCase {
  final GroupRepository _repository;

  GetGroupDetailsUseCase(this._repository);

  Future<GroupEntity> call(String groupId) {
    if (groupId.isEmpty) throw ArgumentError('ID de grupo requerido');
    return _repository.getGroupDetails(groupId);
  }
}
