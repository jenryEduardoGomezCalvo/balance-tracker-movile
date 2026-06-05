class PaymentEntity {
  final String id;
  final String groupId;
  final String fromUserId;
  final String toUserId;
  final double amount;
  final String? note;
  final DateTime paidAt;
  final String? fromUserName;
  final String? toUserName;

  PaymentEntity({
    required this.id,
    required this.groupId,
    required this.fromUserId,
    required this.toUserId,
    required this.amount,
    this.note,
    required this.paidAt,
    this.fromUserName,
    this.toUserName,
  });
}
