import '../entities/balance_entity.dart';

abstract class BalanceRepository {
  Future<List<BalanceEntity>> getBalances(String groupId);
  Future<BalanceSummary> getBalanceSummary(String groupId);
}
