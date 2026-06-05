class GroupEntity {
  final String id;
  final String name;
  final String? description;
  final String currency;
  final String createdBy;
  final DateTime createdAt;
  final int? memberCount;

  GroupEntity({
    required this.id,
    required this.name,
    this.description,
    required this.currency,
    required this.createdBy,
    required this.createdAt,
    this.memberCount,
  });
}

class MemberEntity {
  final String id;
  final String groupId;
  final String userId;
  final String role;
  final DateTime joinedAt;
  final MemberUser? user;

  MemberEntity({
    required this.id,
    required this.groupId,
    required this.userId,
    required this.role,
    required this.joinedAt,
    this.user,
  });
}

class MemberUser {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;

  MemberUser({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
  });
}
