import 'package:flutter/foundation.dart';
import '../../../../core/enums/view_state.dart';
import '../../domain/entities/payment_entity.dart';
import '../../domain/usecases/create_payment_usecase.dart';
import '../../domain/usecases/get_payments_usecase.dart';

class PaymentProvider extends ChangeNotifier {
  final CreatePaymentUseCase _createPaymentUseCase;
  final GetPaymentsUseCase _getPaymentsUseCase;

  PaymentProvider({
    required CreatePaymentUseCase createPaymentUseCase,
    required GetPaymentsUseCase getPaymentsUseCase,
  })  : _createPaymentUseCase = createPaymentUseCase,
        _getPaymentsUseCase = getPaymentsUseCase;

  ViewState _state = ViewState.idle;
  List<PaymentEntity> _payments = [];
  String? _errorMessage;

  ViewState get state => _state;
  List<PaymentEntity> get payments => _payments;
  String? get errorMessage => _errorMessage;

  Future<void> getPayments(String groupId) async {
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _payments = await _getPaymentsUseCase.call(groupId);
      _state = ViewState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = ViewState.error;
    }
    notifyListeners();
  }

  Future<bool> createPayment(
    String groupId,
    String fromUserId,
    String toUserId,
    double amount,
    String? note,
  ) async {
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final payment = await _createPaymentUseCase.call(groupId, fromUserId, toUserId, amount, note);
      _payments.insert(0, payment);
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
}
