import '../repositories/group_repository.dart';
import '../entities/group_entity.dart';

class CreateGroupUseCase {
  final GroupRepository _repository;

  CreateGroupUseCase(this._repository);

  Future<GroupEntity> call(String name, String? description, String currency) {
    if (name.trim().isEmpty) throw ArgumentError('El nombre del grupo es requerido');
    if (currency.trim().isEmpty) throw ArgumentError('La moneda es requerida');
    return _repository.createGroup(name.trim(), description?.trim(), currency);
  }
}
