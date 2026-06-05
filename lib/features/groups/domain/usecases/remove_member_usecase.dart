import '../repositories/group_repository.dart';

class RemoveMemberUseCase {
  final GroupRepository _repository;

  RemoveMemberUseCase(this._repository);

  Future<void> call(String groupId, String userId) {
    if (groupId.isEmpty) throw ArgumentError('ID de grupo requerido');
    if (userId.isEmpty) throw ArgumentError('ID de usuario requerido');
    return _repository.removeMember(groupId, userId);
  }
}
