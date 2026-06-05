import '../repositories/group_repository.dart';
import '../entities/group_entity.dart';

class AddMemberUseCase {
  final GroupRepository _repository;

  AddMemberUseCase(this._repository);

  Future<MemberEntity> call(String groupId, String email) {
    if (groupId.isEmpty) throw ArgumentError('ID de grupo requerido');
    if (email.trim().isEmpty) throw ArgumentError('El correo es requerido');
    if (!email.contains('@')) throw ArgumentError('Correo inválido');
    return _repository.addMember(groupId, email.trim());
  }
}
