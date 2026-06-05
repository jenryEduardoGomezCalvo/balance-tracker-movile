import 'package:flutter/foundation.dart';
import '../../../../core/enums/view_state.dart';
import '../../domain/entities/group_entity.dart';
import '../../domain/usecases/create_group_usecase.dart';
import '../../domain/usecases/get_groups_usecase.dart';
import '../../domain/usecases/get_group_details_usecase.dart';
import '../../domain/usecases/update_group_usecase.dart';
import '../../domain/usecases/delete_group_usecase.dart';
import '../../domain/usecases/add_member_usecase.dart';
import '../../domain/usecases/get_members_usecase.dart';
import '../../domain/usecases/remove_member_usecase.dart';

class GroupProvider extends ChangeNotifier {
  final CreateGroupUseCase _createGroupUseCase;
  final GetGroupsUseCase _getGroupsUseCase;
  final GetGroupDetailsUseCase _getGroupDetailsUseCase;
  final UpdateGroupUseCase _updateGroupUseCase;
  final DeleteGroupUseCase _deleteGroupUseCase;
  final AddMemberUseCase _addMemberUseCase;
  final GetMembersUseCase _getMembersUseCase;
  final RemoveMemberUseCase _removeMemberUseCase;

  GroupProvider({
    required CreateGroupUseCase createGroupUseCase,
    required GetGroupsUseCase getGroupsUseCase,
    required GetGroupDetailsUseCase getGroupDetailsUseCase,
    required UpdateGroupUseCase updateGroupUseCase,
    required DeleteGroupUseCase deleteGroupUseCase,
    required AddMemberUseCase addMemberUseCase,
    required GetMembersUseCase getMembersUseCase,
    required RemoveMemberUseCase removeMemberUseCase,
  })  : _createGroupUseCase = createGroupUseCase,
        _getGroupsUseCase = getGroupsUseCase,
        _getGroupDetailsUseCase = getGroupDetailsUseCase,
        _updateGroupUseCase = updateGroupUseCase,
        _deleteGroupUseCase = deleteGroupUseCase,
        _addMemberUseCase = addMemberUseCase,
        _getMembersUseCase = getMembersUseCase,
        _removeMemberUseCase = removeMemberUseCase;

  ViewState _state = ViewState.idle;
  ViewState _detailState = ViewState.idle;
  ViewState _memberState = ViewState.idle;
  List<GroupEntity> _groups = [];
  GroupEntity? _selectedGroup;
  List<MemberEntity> _members = [];
  String? _errorMessage;

  ViewState get state => _state;
  ViewState get detailState => _detailState;
  ViewState get memberState => _memberState;
  List<GroupEntity> get groups => _groups;
  GroupEntity? get selectedGroup => _selectedGroup;
  List<MemberEntity> get members => _members;
  String? get errorMessage => _errorMessage;

  Future<void> getGroups() async {
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _groups = await _getGroupsUseCase.call();
      _state = ViewState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = ViewState.error;
    }
    notifyListeners();
  }

  Future<void> getGroupDetails(String groupId) async {
    _detailState = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedGroup = await _getGroupDetailsUseCase.call(groupId);
      _detailState = ViewState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _detailState = ViewState.error;
    }
    notifyListeners();
  }

  Future<bool> createGroup(String name, String? description, String currency) async {
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final group = await _createGroupUseCase.call(name, description, currency);
      _groups.add(group);
      _state = ViewState.success;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = ViewState.error;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateGroup(String groupId, String name, String? description, String currency) async {
    _detailState = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedGroup = await _updateGroupUseCase.call(groupId, name, description, currency);
      final index = _groups.indexWhere((g) => g.id == groupId);
      if (index != -1) {
        _groups[index] = _selectedGroup!;
      }
      _detailState = ViewState.success;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _detailState = ViewState.error;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteGroup(String groupId) async {
    try {
      await _deleteGroupUseCase.call(groupId);
      _groups.removeWhere((g) => g.id == groupId);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<void> getMembers(String groupId) async {
    _memberState = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _members = await _getMembersUseCase.call(groupId);
      _memberState = ViewState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _memberState = ViewState.error;
    }
    notifyListeners();
  }

  void setMembers(List<MemberEntity> members) {
    _members = members;
    _memberState = ViewState.success;
    notifyListeners();
  }

  Future<bool> addMember(String groupId, String email) async {
    try {
      await _addMemberUseCase.call(groupId, email);
      await getMembers(groupId);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> removeMember(String groupId, String userId) async {
    try {
      await _removeMemberUseCase.call(groupId, userId);
      _members.removeWhere((m) => m.userId == userId);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }
}
