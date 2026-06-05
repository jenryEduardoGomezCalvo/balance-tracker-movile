import '../repositories/expense_repository.dart';
import '../entities/expense_entity.dart';

class UpdateExpenseUseCase {
  final ExpenseRepository _repository;

  UpdateExpenseUseCase(this._repository);

  Future<ExpenseEntity> call(
    String groupId,
    String expenseId,
    String title,
    double amount,
    String category,
    DateTime date,
  ) {
    if (expenseId.isEmpty) throw ArgumentError('ID de gasto requerido');
    if (title.trim().isEmpty) throw ArgumentError('El título es requerido');
    if (amount <= 0) throw ArgumentError('El monto debe ser mayor a cero');
    return _repository.updateExpense(groupId, expenseId, title.trim(), amount, category, date);
  }
}
