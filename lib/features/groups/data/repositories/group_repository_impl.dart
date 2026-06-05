import '../../domain/entities/group_entity.dart';
import '../../domain/repositories/group_repository.dart';
import '../datasources/group_datasource.dart';
import '../mappers/group_mapper.dart';

class GroupRepositoryImpl implements GroupRepository {
  final GroupDataSource _dataSource;

  GroupRepositoryImpl(this._dataSource);

  @override
  Future<List<GroupEntity>> getGroups() async {
    final dtos = await _dataSource.getGroups();
    return dtos.map(GroupMapper.toEntity).toList();
  }

  @override
  Future<GroupEntity> getGroupDetails(String groupId) async {
    final dto = await _dataSource.getGroupDetails(groupId);
    return GroupMapper.toEntity(dto);
  }

  @override
  Future<GroupEntity> createGroup(String name, String? description, String currency) async {
    final dto = await _dataSource.createGroup(name, description, currency);
    return GroupMapper.toEntity(dto);
  }

  @override
  Future<GroupEntity> updateGroup(String groupId, String name, String? description, String currency) async {
    final dto = await _dataSource.updateGroup(groupId, name, description, currency);
    return GroupMapper.toEntity(dto);
  }

  @override
  Future<void> deleteGroup(String groupId) async {
    await _dataSource.deleteGroup(groupId);
  }

  @override
  Future<List<MemberEntity>> getMembers(String groupId) async {
    final dtos = await _dataSource.getMembers(groupId);
    return dtos.map(GroupMapper.memberToEntity).toList();
  }

  @override
  Future<MemberEntity> addMember(String groupId, String email) async {
    final dto = await _dataSource.addMember(groupId, email);
    return GroupMapper.memberToEntity(dto);
  }

  @override
  Future<void> removeMember(String groupId, String userId) async {
    await _dataSource.removeMember(groupId, userId);
  }
}
