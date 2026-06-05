import '../models/balance_models.dart';
import '../../domain/entities/balance_entity.dart';

class BalanceMapper {
  static BalanceEntity toEntity(BalanceDto dto) {
    return BalanceEntity(
      fromUser: BalanceUser(
        id: dto.fromUser.id,
        name: dto.fromUser.name,
        email: dto.fromUser.email,
        avatarUrl: dto.fromUser.avatarUrl,
      ),
      toUser: BalanceUser(
        id: dto.toUser.id,
        name: dto.toUser.name,
        email: dto.toUser.email,
        avatarUrl: dto.toUser.avatarUrl,
      ),
      amount: dto.amount,
    );
  }

  static BalanceSummary summaryToEntity(BalanceSummaryDto dto) {
    return BalanceSummary(
      totalOwed: dto.totalOwed,
      totalOwedToMe: dto.totalOwedToMe,
    );
  }
}
