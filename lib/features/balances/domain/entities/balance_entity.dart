class BalanceUser {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;

  BalanceUser({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
  });
}

class BalanceEntity {
  final BalanceUser fromUser;
  final BalanceUser toUser;
  final double amount;

  BalanceEntity({
    required this.fromUser,
    required this.toUser,
    required this.amount,
  });
}

class BalanceSummary {
  final double totalOwed;
  final double totalOwedToMe;

  BalanceSummary({
    required this.totalOwed,
    required this.totalOwedToMe,
  });
}
