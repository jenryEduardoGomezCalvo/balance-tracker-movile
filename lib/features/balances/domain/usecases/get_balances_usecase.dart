import '../repositories/balance_repository.dart';
import '../entities/balance_entity.dart';

class GetBalancesUseCase {
  final BalanceRepository _repository;

  GetBalancesUseCase(this._repository);

  Future<List<BalanceEntity>> call(String groupId) {
    if (groupId.isEmpty) throw ArgumentError('ID de grupo requerido');
    return _repository.getBalances(groupId);
  }
}

class GetBalanceSummaryUseCase {
  final BalanceRepository _repository;

  GetBalanceSummaryUseCase(this._repository);

  Future<BalanceSummary> call(String groupId) {
    if (groupId.isEmpty) throw ArgumentError('ID de grupo requerido');
    return _repository.getBalanceSummary(groupId);
  }
}
