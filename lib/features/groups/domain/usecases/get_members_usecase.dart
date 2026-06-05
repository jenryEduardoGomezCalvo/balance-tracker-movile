import '../repositories/group_repository.dart';
import '../entities/group_entity.dart';

class GetMembersUseCase {
  final GroupRepository _repository;

  GetMembersUseCase(this._repository);

  Future<List<MemberEntity>> call(String groupId) {
    if (groupId.isEmpty) throw ArgumentError('ID de grupo requerido');
    return _repository.getMembers(groupId);
  }
}
