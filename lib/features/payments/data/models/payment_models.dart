class PaymentDto {
  final String id;
  final String groupId;
  final String fromUserId;
  final String toUserId;
  final double amount;
  final String? note;
  final String paidAt;
  final String? fromUserName;
  final String? toUserName;

  PaymentDto({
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

  factory PaymentDto.fromJson(Map<String, dynamic> json) {
    return PaymentDto(
      id: json['id'] as String? ?? '',
      groupId: json['groupId'] as String? ?? '',
      fromUserId: json['fromUserId'] as String? ?? '',
      toUserId: json['toUserId'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      note: json['note'] as String?,
      paidAt: json['paidAt'] as String? ?? '',
      fromUserName: json['fromUserName'] as String?,
      toUserName: json['toUserName'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'groupId': groupId,
        'fromUserId': fromUserId,
        'toUserId': toUserId,
        'amount': amount,
        'note': note,
        'paidAt': paidAt,
      };
}

class CreatePaymentRequestDto {
  final String fromUserId;
  final String toUserId;
  final double amount;
  final String? note;

  CreatePaymentRequestDto({
    required this.fromUserId,
    required this.toUserId,
    required this.amount,
    this.note,
  });

  Map<String, dynamic> toJson() => {
        'fromUserId': fromUserId,
        'toUserId': toUserId,
        'amount': amount,
        'note': note,
      };
}
