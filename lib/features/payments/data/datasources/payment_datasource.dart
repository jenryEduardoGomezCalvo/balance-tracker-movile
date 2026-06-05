import '../../../../core/http/http_client.dart';
import '../models/payment_models.dart';

class PaymentDataSource {
  final HttpClient _httpClient;

  PaymentDataSource(this._httpClient);

  Future<List<PaymentDto>> getPayments(String groupId) async {
    final response = await _httpClient.get('/groups/$groupId/payments');
    final dataList = response.data as List<dynamic>;
    return dataList.map((e) => PaymentDto.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<PaymentDto> createPayment(
    String groupId,
    String fromUserId,
    String toUserId,
    double amount,
    String? note,
  ) async {
    final request = CreatePaymentRequestDto(
      fromUserId: fromUserId,
      toUserId: toUserId,
      amount: amount,
      note: note,
    );
    final response = await _httpClient.post('/groups/$groupId/payments', body: request.toJson());
    return PaymentDto.fromJson(response.data as Map<String, dynamic>);
  }
}
