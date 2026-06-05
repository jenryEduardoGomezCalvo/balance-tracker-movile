import '../../domain/entities/payment_entity.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/payment_datasource.dart';
import '../mappers/payment_mapper.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentDataSource _dataSource;

  PaymentRepositoryImpl(this._dataSource);

  @override
  Future<List<PaymentEntity>> getPayments(String groupId) async {
    final dtos = await _dataSource.getPayments(groupId);
    return dtos.map(PaymentMapper.toEntity).toList();
  }

  @override
  Future<PaymentEntity> createPayment(
    String groupId,
    String fromUserId,
    String toUserId,
    double amount,
    String? note,
  ) async {
    final dto = await _dataSource.createPayment(groupId, fromUserId, toUserId, amount, note);
    return PaymentMapper.toEntity(dto);
  }
}
