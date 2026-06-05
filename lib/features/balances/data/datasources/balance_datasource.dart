import '../../../../core/http/http_client.dart';
import '../models/balance_models.dart';

class BalanceDataSource {
  final HttpClient _httpClient;

  BalanceDataSource(this._httpClient);

  Future<List<BalanceDto>> getBalances(String groupId) async {
    final response = await _httpClient.get('/groups/$groupId/balances');
    final dataList = response.data as List<dynamic>;
    return dataList.map((e) => BalanceDto.fromJson(e as Map<String, dynamic>)).toList();
  }
}
