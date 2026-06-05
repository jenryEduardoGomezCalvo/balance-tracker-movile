import 'package:flutter/foundation.dart';
import '../../../../core/enums/view_state.dart';
import '../../domain/entities/expense_entity.dart';
import '../../domain/usecases/create_expense_usecase.dart';
import '../../domain/usecases/get_expenses_usecase.dart';
import '../../domain/usecases/update_expense_usecase.dart';
import '../../domain/usecases/delete_expense_usecase.dart';

class ExpenseProvider extends ChangeNotifier {
  final CreateExpenseUseCase _createExpenseUseCase;
  final GetExpensesUseCase _getExpensesUseCase;
  final UpdateExpenseUseCase _updateExpenseUseCase;
  final DeleteExpenseUseCase _deleteExpenseUseCase;

  ExpenseProvider({
    required CreateExpenseUseCase createExpenseUseCase,
    required GetExpensesUseCase getExpensesUseCase,
    required UpdateExpenseUseCase updateExpenseUseCase,
    required DeleteExpenseUseCase deleteExpenseUseCase,
  })  : _createExpenseUseCase = createExpenseUseCase,
        _getExpensesUseCase = getExpensesUseCase,
        _updateExpenseUseCase = updateExpenseUseCase,
        _deleteExpenseUseCase = deleteExpenseUseCase;

  ViewState _state = ViewState.idle;
  List<ExpenseEntity> _expenses = [];
  ExpenseEntity? _selectedExpense;
  String? _errorMessage;

  ViewState get state => _state;
  List<ExpenseEntity> get expenses => _expenses;
  ExpenseEntity? get selectedExpense => _selectedExpense;
  String? get errorMessage => _errorMessage;

  Future<void> getExpenses(String groupId) async {
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _expenses = await _getExpensesUseCase.call(groupId);
      _state = ViewState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = ViewState.error;
    }
    notifyListeners();
  }

  Future<bool> createExpense(
    String groupId,
    String title,
    double amount,
    String category,
    DateTime date,
    String paidBy,
  ) async {
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final expense = await _createExpenseUseCase.call(groupId, title, amount, category, date, paidBy);
      _expenses.insert(0, expense);
      _state = ViewState.success;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = ViewState.error;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateExpense(
    String groupId,
    String expenseId,
    String title,
    double amount,
    String category,
    DateTime date,
  ) async {
    try {
      final expense = await _updateExpenseUseCase.call(groupId, expenseId, title, amount, category, date);
      final index = _expenses.indexWhere((e) => e.id == expenseId);
      if (index != -1) {
        _expenses[index] = expense;
      }
      _selectedExpense = expense;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteExpense(String groupId, String expenseId) async {
    try {
      await _deleteExpenseUseCase.call(groupId, expenseId);
      _expenses.removeWhere((e) => e.id == expenseId);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<void> getExpenseDetail(String groupId, String expenseId) async {
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedExpense = null;
      _state = ViewState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = ViewState.error;
    }
    notifyListeners();
  }
}
