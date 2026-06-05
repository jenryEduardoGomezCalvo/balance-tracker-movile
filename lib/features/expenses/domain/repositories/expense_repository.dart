import '../entities/expense_entity.dart';

abstract class ExpenseRepository {
  Future<List<ExpenseEntity>> getExpenses(String groupId);
  Future<ExpenseEntity> getExpense(String groupId, String expenseId);
  Future<ExpenseEntity> createExpense(
    String groupId,
    String title,
    double amount,
    String category,
    DateTime date,
    String paidBy,
  );
  Future<ExpenseEntity> updateExpense(
    String groupId,
    String expenseId,
    String title,
    double amount,
    String category,
    DateTime date,
  );
  Future<void> deleteExpense(String groupId, String expenseId);
}
