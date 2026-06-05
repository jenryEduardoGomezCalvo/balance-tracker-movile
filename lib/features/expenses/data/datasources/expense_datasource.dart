import '../../../../core/http/http_client.dart';
import '../models/expense_models.dart';

class ExpenseDataSource {
  final HttpClient _httpClient;

  ExpenseDataSource(this._httpClient);

  Future<List<ExpenseDto>> getExpenses(String groupId) async {
    final response = await _httpClient.get('/groups/$groupId/expenses');
    final dataList = response.data as List<dynamic>;
    return dataList.map((e) => ExpenseDto.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<ExpenseDto> getExpense(String groupId, String expenseId) async {
    final response = await _httpClient.get('/groups/$groupId/expenses/$expenseId');
    return ExpenseDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<ExpenseDto> createExpense(
    String groupId,
    String title,
    double amount,
    String category,
    String date,
    String paidBy,
  ) async {
    final request = CreateExpenseRequestDto(
      title: title,
      amount: amount,
      category: category,
      date: date,
      paidBy: paidBy,
    );
    final response = await _httpClient.post('/groups/$groupId/expenses', body: request.toJson());
    return ExpenseDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<ExpenseDto> updateExpense(
    String groupId,
    String expenseId,
    String title,
    double amount,
    String category,
    String date,
  ) async {
    final request = UpdateExpenseRequestDto(
      title: title,
      amount: amount,
      category: category,
      date: date,
    );
    final response = await _httpClient.put('/groups/$groupId/expenses/$expenseId', body: request.toJson());
    return ExpenseDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<void> deleteExpense(String groupId, String expenseId) async {
    await _httpClient.delete('/groups/$groupId/expenses/$expenseId');
  }
}
