import 'package:flutter/material.dart';
import '../../../../core/widgets/empty_state_widget.dart';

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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () =>
                Navigator.pushNamed(context, '/payments/create'),
          ),
        ],
      ),
      body: const EmptyStateWidget(
        icon: Icons.payments,
        title: 'Sin pagos',
        subtitle: 'Aún no hay pagos registrados',
      ),
    );
  }
}
