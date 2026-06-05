import '../../../../core/http/http_client.dart';
import '../models/group_models.dart';

class GroupDataSource {
  final HttpClient _httpClient;

  GroupDataSource(this._httpClient);

  Future<List<GroupDto>> getGroups() async {
    final response = await _httpClient.get('/groups');
    final dataList = response.data as List<dynamic>;
    return dataList.map((e) => GroupDto.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<GroupDto> getGroupDetails(String groupId) async {
    final response = await _httpClient.get('/groups/$groupId');
    return GroupDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<GroupDto> createGroup(String name, String? description, String currency) async {
    final request = CreateGroupRequestDto(name: name, description: description, currency: currency);
    final response = await _httpClient.post('/groups', body: request.toJson());
    return GroupDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<GroupDto> updateGroup(String groupId, String name, String? description, String currency) async {
    final request = CreateGroupRequestDto(name: name, description: description, currency: currency);
    final response = await _httpClient.put('/groups/$groupId', body: request.toJson());
    return GroupDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<void> deleteGroup(String groupId) async {
    await _httpClient.delete('/groups/$groupId');
  }

  Future<List<MemberDto>> getMembers(String groupId) async {
    final response = await _httpClient.get('/groups/$groupId/members');
    final dataList = response.data as List<dynamic>;
    return dataList.map((e) => MemberDto.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<MemberDto> addMember(String groupId, String email) async {
    final request = AddMemberRequestDto(email: email);
    final response = await _httpClient.post('/groups/$groupId/members', body: request.toJson());
    return MemberDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<void> removeMember(String groupId, String userId) async {
    await _httpClient.delete('/groups/$groupId/members/$userId');
  }
}
