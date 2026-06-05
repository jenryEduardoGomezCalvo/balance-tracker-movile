import 'package:flutter/foundation.dart';
import '../../../../core/enums/view_state.dart';
import '../../domain/entities/balance_entity.dart';
import '../../domain/usecases/get_balances_usecase.dart';

class BalanceProvider extends ChangeNotifier {
  final GetBalancesUseCase _getBalancesUseCase;

  BalanceProvider({
    required GetBalancesUseCase getBalancesUseCase,
  }) : _getBalancesUseCase = getBalancesUseCase;

  ViewState _state = ViewState.idle;
  List<BalanceEntity> _balances = [];
  BalanceSummary? _summary;
  String? _errorMessage;

  ViewState get state => _state;
  List<BalanceEntity> get balances => _balances;
  BalanceSummary? get summary => _summary;
  String? get errorMessage => _errorMessage;

  Future<void> getBalances(String groupId) async {
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _balances = await _getBalancesUseCase.call(groupId);
      _state = ViewState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = ViewState.error;
    }
    notifyListeners();
  }
}
