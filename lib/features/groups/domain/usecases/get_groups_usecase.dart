import '../repositories/group_repository.dart';
import '../entities/group_entity.dart';

class GetGroupsUseCase {
  final GroupRepository _repository;

  GetGroupsUseCase(this._repository);

  Future<List<GroupEntity>> call() {
    return _repository.getGroups();
  }
}
