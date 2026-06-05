import '../repositories/group_repository.dart';

class DeleteGroupUseCase {
  final GroupRepository _repository;

  DeleteGroupUseCase(this._repository);

  Future<void> call(String groupId) {
    if (groupId.isEmpty) throw ArgumentError('ID de grupo requerido');
    return _repository.deleteGroup(groupId);
  }
}
