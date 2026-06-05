class BalanceUserDto {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;

  BalanceUserDto({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
  });

  factory BalanceUserDto.fromJson(Map<String, dynamic> json) {
    return BalanceUserDto(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      avatarUrl: json['avatarUrl'] as String?,
    );
  }
}

class BalanceDto {
  final BalanceUserDto fromUser;
  final BalanceUserDto toUser;
  final double amount;

  BalanceDto({
    required this.fromUser,
    required this.toUser,
    required this.amount,
  });

  factory BalanceDto.fromJson(Map<String, dynamic> json) {
    return BalanceDto(
      fromUser: BalanceUserDto.fromJson(json['fromUser'] as Map<String, dynamic>? ?? {}),
      toUser: BalanceUserDto.fromJson(json['toUser'] as Map<String, dynamic>? ?? {}),
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class BalanceSummaryDto {
  final double totalOwed;
  final double totalOwedToMe;

  BalanceSummaryDto({required this.totalOwed, required this.totalOwedToMe});

  factory BalanceSummaryDto.fromJson(Map<String, dynamic> json) {
    return BalanceSummaryDto(
      totalOwed: (json['totalOwed'] as num?)?.toDouble() ?? 0.0,
      totalOwedToMe: (json['totalOwedToMe'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class BalancesResponseDto {
  final List<BalanceDto> balances;
  final BalanceSummaryDto summary;

  BalancesResponseDto({required this.balances, required this.summary});

  factory BalancesResponseDto.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? json;
    return BalancesResponseDto(
      balances: (data['balances'] as List<dynamic>?)
              ?.map((e) => BalanceDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      summary: BalanceSummaryDto.fromJson(data['summary'] as Map<String, dynamic>? ?? {}),
    );
  }
}
