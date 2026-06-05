enum ExpenseCategory {
  food,
  transport,
  accommodation,
  entertainment,
  health,
  other;

  String get label {
    switch (this) {
      case ExpenseCategory.food:
        return 'Comida';
      case ExpenseCategory.transport:
        return 'Transporte';
      case ExpenseCategory.accommodation:
        return 'Alojamiento';
      case ExpenseCategory.entertainment:
        return 'Entretenimiento';
      case ExpenseCategory.health:
        return 'Salud';
      case ExpenseCategory.other:
        return 'Otro';
    }
  }

  static ExpenseCategory fromString(String value) {
    switch (value.toLowerCase()) {
      case 'food':
        return ExpenseCategory.food;
      case 'transport':
        return ExpenseCategory.transport;
      case 'accommodation':
        return ExpenseCategory.accommodation;
      case 'entertainment':
        return ExpenseCategory.entertainment;
      case 'health':
        return ExpenseCategory.health;
      default:
        return ExpenseCategory.other;
    }
  }
}

class ExpenseEntity {
  final String id;
  final String groupId;
  final String paidBy;
  final String title;
  final double amount;
  final ExpenseCategory category;
  final DateTime date;
  final DateTime createdAt;
  final String? paidByName;

  ExpenseEntity({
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
}
