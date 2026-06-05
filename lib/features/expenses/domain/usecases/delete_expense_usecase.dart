import '../repositories/expense_repository.dart';

class DeleteExpenseUseCase {
  final ExpenseRepository _repository;

  DeleteExpenseUseCase(this._repository);

  Future<void> call(String groupId, String expenseId) {
    if (groupId.isEmpty) throw ArgumentError('ID de grupo requerido');
    if (expenseId.isEmpty) throw ArgumentError('ID de gasto requerido');
    return _repository.deleteExpense(groupId, expenseId);
  }
}
