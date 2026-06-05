import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/enums/view_state.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/empty_state_widget.dart';
import '../providers/payment_provider.dart';
import '../widgets/payment_card_widget.dart';

class PaymentsListPage extends StatefulWidget {
  final String groupId;

  const PaymentsListPage({
    super.key,
    required this.groupId,
  });

  @override
  State<PaymentsListPage> createState() => _PaymentsListPageState();
}

class _PaymentsListPageState extends State<PaymentsListPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PaymentProvider>().getPayments(widget.groupId);
    });
  }

  Future<void> _refresh() async {
    await context.read<PaymentProvider>().getPayments(widget.groupId);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PaymentProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => Navigator.pushNamed(
              context,
              '/groups/${widget.groupId}/payments/create',
            ),
          ),
        ],
      ),
      body: _buildBody(provider),
    );
  }

  Widget _buildBody(PaymentProvider provider) {
    switch (provider.state) {
      case ViewState.loading:
        return const LoadingWidget(message: 'Cargando pagos...');
      case ViewState.error:
        return ErrorDisplayWidget(
          message: provider.errorMessage ?? 'Error al cargar pagos',
          onRetry: _refresh,
        );
      case ViewState.idle:
        return const SizedBox.shrink();
      case ViewState.success:
        if (provider.payments.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.payments,
            title: 'Sin pagos',
            subtitle: 'Aún no hay pagos registrados',
          );
        }
        return RefreshIndicator(
          onRefresh: _refresh,
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: provider.payments.length,
            itemBuilder: (context, index) {
              final payment = provider.payments[index];
              return PaymentCardWidget(
                toUserName: payment.toUserName ?? 'Desconocido',
                note: payment.note,
                paidAt: payment.paidAt,
                amount: payment.amount,
              );
            },
          ),
        );
    }
  }
}
