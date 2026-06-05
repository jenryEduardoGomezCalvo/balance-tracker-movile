import '../repositories/payment_repository.dart';
import '../entities/payment_entity.dart';

class CreatePaymentUseCase {
  final PaymentRepository _repository;

  CreatePaymentUseCase(this._repository);

  Future<PaymentEntity> call(
    String groupId,
    String fromUserId,
    String toUserId,
    double amount,
    String? note,
  ) {
    if (amount <= 0) throw ArgumentError('El monto debe ser mayor a cero');
    if (fromUserId.isEmpty) throw ArgumentError('El pagador es requerido');
    if (toUserId.isEmpty) throw ArgumentError('El receptor es requerido');
    return _repository.createPayment(groupId, fromUserId, toUserId, amount, note);
  }
}
