import '../repositories/payment_repository.dart';
import '../entities/payment_entity.dart';

class GetPaymentsUseCase {
  final PaymentRepository _repository;

  GetPaymentsUseCase(this._repository);

  Future<List<PaymentEntity>> call(String groupId) {
    if (groupId.isEmpty) throw ArgumentError('ID de grupo requerido');
    return _repository.getPayments(groupId);
  }
}
