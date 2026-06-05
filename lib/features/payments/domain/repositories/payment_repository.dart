import '../entities/payment_entity.dart';

abstract class PaymentRepository {
  Future<List<PaymentEntity>> getPayments(String groupId);
  Future<PaymentEntity> createPayment(
    String groupId,
    String fromUserId,
    String toUserId,
    double amount,
    String? note,
  );
}
