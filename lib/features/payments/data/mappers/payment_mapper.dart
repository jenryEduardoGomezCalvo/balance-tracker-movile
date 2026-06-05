import '../models/payment_models.dart';
import '../../domain/entities/payment_entity.dart';

class PaymentMapper {
  static PaymentEntity toEntity(PaymentDto dto) {
    return PaymentEntity(
      id: dto.id,
      groupId: dto.groupId,
      fromUserId: dto.fromUserId,
      toUserId: dto.toUserId,
      amount: dto.amount,
      note: dto.note,
      paidAt: DateTime.tryParse(dto.paidAt) ?? DateTime.now(),
      fromUserName: dto.fromUserName,
      toUserName: dto.toUserName,
    );
  }
}
