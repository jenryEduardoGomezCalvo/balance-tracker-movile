import '../../domain/entities/balance_entity.dart';
import '../../domain/repositories/balance_repository.dart';
import '../datasources/balance_datasource.dart';
import '../mappers/balance_mapper.dart';

class BalanceRepositoryImpl implements BalanceRepository {
  final BalanceDataSource _dataSource;

  BalanceRepositoryImpl(this._dataSource);

  @override
  Future<List<BalanceEntity>> getBalances(String groupId) async {
    final dtos = await _dataSource.getBalances(groupId);
    return dtos.map(BalanceMapper.toEntity).toList();
  }

  @override
  Future<BalanceSummary> getBalanceSummary(String groupId) async {
    final dtos = await _dataSource.getBalances(groupId);
    final totalOwed = dtos.fold<double>(0, (sum, d) => sum + d.amount);
    return BalanceSummary(totalOwed: totalOwed, totalOwedToMe: 0);
  }
}
