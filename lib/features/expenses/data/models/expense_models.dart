class ExpenseDto {
  final String id;
  final String groupId;
  final String paidBy;
  final String title;
  final double amount;
  final String category;
  final String date;
  final String createdAt;
  final String? paidByName;

  ExpenseDto({
    required this.id,
    required this.groupId,
    required this.paidBy,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.createdAt,
    this.paidByName,
  });

  factory ExpenseDto.fromJson(Map<String, dynamic> json) {
    return ExpenseDto(
      id: json['id'] as String? ?? '',
      groupId: json['group_id'] as String? ?? '',
      paidBy: json['paid_by'] as String? ?? '',
      title: json['title'] as String? ?? '',
      amount: (json['amount'] is num ? json['amount'] as num : num.tryParse(json['amount'] as String? ?? '0') ?? 0).toDouble(),
      category: json['category'] as String? ?? 'other',
      date: json['date'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
      paidByName: json['paid_by_name'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'amount': amount,
        'category': category,
        'date': date,
        'paidBy': paidBy,
      };
}

class CreateExpenseRequestDto {
  final String title;
  final double amount;
  final String category;
  final String date;
  final String paidBy;

  CreateExpenseRequestDto({
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.paidBy,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'amount': amount,
        'category': category,
        'date': date,
        'paid_by': paidBy,
      };
}

class UpdateExpenseRequestDto {
  final String title;
  final double amount;
  final String category;
  final String date;

  UpdateExpenseRequestDto({
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'amount': amount,
        'category': category,
        'date': date,
      };
}
