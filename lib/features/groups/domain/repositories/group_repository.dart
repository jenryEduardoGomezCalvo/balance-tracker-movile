import '../entities/group_entity.dart';

abstract class GroupRepository {
  Future<List<GroupEntity>> getGroups();
  Future<GroupEntity> getGroupDetails(String groupId);
  Future<GroupEntity> createGroup(String name, String? description, String currency);
  Future<GroupEntity> updateGroup(String groupId, String name, String? description, String currency);
  Future<void> deleteGroup(String groupId);
  Future<List<MemberEntity>> getMembers(String groupId);
  Future<MemberEntity> addMember(String groupId, String email);
  Future<void> removeMember(String groupId, String userId);
}
