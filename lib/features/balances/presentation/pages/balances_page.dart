import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/enums/view_state.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/empty_state_widget.dart';
import '../providers/balance_provider.dart';
import '../widgets/balance_summary_widget.dart';
import '../widgets/balance_card_widget.dart';

class BalancesPage extends StatefulWidget {
  final String? groupId;

  const BalancesPage({
    super.key,
    this.groupId,
  });

  @override
  State<BalancesPage> createState() => _BalancesPageState();
}

class _BalancesPageState extends State<BalancesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.groupId != null) {
        context.read<BalanceProvider>().getBalances(widget.groupId!);
      }
    });
  }

  Future<void> _refresh() async {
    if (widget.groupId != null) {
      await context.read<BalanceProvider>().getBalances(widget.groupId!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BalanceProvider>();

    switch (provider.state) {
      case ViewState.loading:
        return const LoadingWidget();
      case ViewState.error:
        return ErrorDisplayWidget(
          message: provider.errorMessage ?? 'Error al cargar balances',
          onRetry: _refresh,
        );
      case ViewState.idle:
        return const SizedBox.shrink();
      case ViewState.success:
        if (provider.balances.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.balance,
            title: 'Todo en orden',
            subtitle: 'No hay deudas pendientes en este grupo',
          );
        }
        return RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              if (provider.summary != null)
                BalanceSummaryWidget(
                  totalOwed: provider.summary!.totalOwed,
                  totalOwedToMe: provider.summary!.totalOwedToMe,
                ),
              const SizedBox(height: 16),
              ...provider.balances.map((balance) => BalanceCardWidget(
                    amount: balance.amount,
                    fromUserName: balance.fromUser.name,
                    toUserName: balance.toUser.name,
                    onSettle: widget.groupId != null
                        ? () {
                            Navigator.pushNamed(
                              context,
                              '/groups/${widget.groupId}/payments/create',
                              arguments: {
                                'toUserId': balance.toUser.id,
                                'toUserName': balance.toUser.name,
                              },
                            ).then((_) {
                              if (widget.groupId != null && context.mounted) {
                                context.read<BalanceProvider>().getBalances(widget.groupId!);
                              }
                            });
                          }
                        : null,
                  )),
            ],
          ),
        );
    }
  }
}
