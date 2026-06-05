import '../repositories/expense_repository.dart';
import '../entities/expense_entity.dart';

class CreateExpenseUseCase {
  final ExpenseRepository _repository;

  CreateExpenseUseCase(this._repository);

  Future<ExpenseEntity> call(
    String groupId,
    String title,
    double amount,
    String category,
    DateTime date,
    String paidBy,
  ) {
    if (title.trim().isEmpty) throw ArgumentError('El título es requerido');
    if (amount <= 0) throw ArgumentError('El monto debe ser mayor a cero');
    if (category.isEmpty) throw ArgumentError('La categoría es requerida');
    if (paidBy.isEmpty) throw ArgumentError('El pagador es requerido');
    return _repository.createExpense(groupId, title.trim(), amount, category, date, paidBy);
  }
}
