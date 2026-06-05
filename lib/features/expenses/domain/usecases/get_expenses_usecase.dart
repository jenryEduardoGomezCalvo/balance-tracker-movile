import '../repositories/expense_repository.dart';
import '../entities/expense_entity.dart';

class GetExpensesUseCase {
  final ExpenseRepository _repository;

  GetExpensesUseCase(this._repository);

  Future<List<ExpenseEntity>> call(String groupId) {
    if (groupId.isEmpty) throw ArgumentError('ID de grupo requerido');
    return _repository.getExpenses(groupId);
  }
}
