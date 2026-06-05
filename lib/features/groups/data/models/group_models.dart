class GroupDto {
  final String id;
  final String name;
  final String? description;
  final String currency;
  final String createdBy;
  final String createdAt;
  final int? memberCount;

  GroupDto({
    required this.id,
    required this.name,
    this.description,
    required this.currency,
    required this.createdBy,
    required this.createdAt,
    this.memberCount,
  });

  factory GroupDto.fromJson(Map<String, dynamic> json) {
    return GroupDto(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      currency: json['currency'] as String? ?? 'MXN',
      createdBy: json['createdBy'] as String? ?? '',
      createdAt: json['createdAt'] as String? ?? '',
      memberCount: json['memberCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'currency': currency,
      };
}

class CreateGroupRequestDto {
  final String name;
  final String? description;
  final String currency;

  CreateGroupRequestDto({required this.name, this.description, required this.currency});

  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'currency': currency,
      };
}

class MemberDto {
  final String id;
  final String groupId;
  final String userId;
  final String role;
  final String joinedAt;
  final MemberUserDto? user;

  MemberDto({
    required this.id,
    required this.groupId,
    required this.userId,
    required this.role,
    required this.joinedAt,
    this.user,
  });

  factory MemberDto.fromJson(Map<String, dynamic> json) {
    return MemberDto(
      id: json['id'] as String? ?? '',
      groupId: json['group_id'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
      role: json['role'] as String? ?? 'member',
      joinedAt: json['joined_at'] as String? ?? '',
      user: json['user'] != null ? MemberUserDto.fromJson(json['user'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'groupId': groupId,
        'userId': userId,
        'role': role,
        'joinedAt': joinedAt,
      };
}

class MemberUserDto {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;

  MemberUserDto({required this.id, required this.name, required this.email, this.avatarUrl});

  factory MemberUserDto.fromJson(Map<String, dynamic> json) {
    return MemberUserDto(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String?,
    );
  }
}

class AddMemberRequestDto {
  final String email;

  AddMemberRequestDto({required this.email});

  Map<String, dynamic> toJson() => {'email': email};
}
