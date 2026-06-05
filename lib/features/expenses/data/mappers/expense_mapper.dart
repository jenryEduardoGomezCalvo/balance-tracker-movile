import '../models/expense_models.dart';
import '../../domain/entities/expense_entity.dart';

class ExpenseMapper {
  static ExpenseEntity toEntity(ExpenseDto dto) {
    return ExpenseEntity(
      id: dto.id,
      groupId: dto.groupId,
      paidBy: dto.paidBy,
      title: dto.title,
      amount: dto.amount,
      category: ExpenseCategory.fromString(dto.category),
      date: DateTime.tryParse(dto.date) ?? DateTime.now(),
      createdAt: DateTime.tryParse(dto.createdAt) ?? DateTime.now(),
      paidByName: dto.paidByName,
    );
  }
}
