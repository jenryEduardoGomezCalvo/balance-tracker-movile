import 'package:intl/intl.dart';
import '../../domain/entities/expense_entity.dart';
import '../../domain/repositories/expense_repository.dart';
import '../datasources/expense_datasource.dart';
import '../mappers/expense_mapper.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseDataSource _dataSource;

  ExpenseRepositoryImpl(this._dataSource);

  @override
  Future<List<ExpenseEntity>> getExpenses(String groupId) async {
    final dtos = await _dataSource.getExpenses(groupId);
    return dtos.map(ExpenseMapper.toEntity).toList();
  }

  @override
  Future<ExpenseEntity> getExpense(String groupId, String expenseId) async {
    final dto = await _dataSource.getExpense(groupId, expenseId);
    return ExpenseMapper.toEntity(dto);
  }

  @override
  Future<ExpenseEntity> createExpense(
    String groupId,
    String title,
    double amount,
    String category,
    DateTime date,
    String paidBy,
  ) async {
    final dateStr = DateFormat('yyyy-MM-dd').format(date);
    final dto = await _dataSource.createExpense(groupId, title, amount, category, dateStr, paidBy);
    return ExpenseMapper.toEntity(dto);
  }

  @override
  Future<ExpenseEntity> updateExpense(
    String groupId,
    String expenseId,
    String title,
    double amount,
    String category,
    DateTime date,
  ) async {
    final dateStr = DateFormat('yyyy-MM-dd').format(date);
    final dto = await _dataSource.updateExpense(groupId, expenseId, title, amount, category, dateStr);
    return ExpenseMapper.toEntity(dto);
  }

  @override
  Future<void> deleteExpense(String groupId, String expenseId) async {
    await _dataSource.deleteExpense(groupId, expenseId);
  }
}
