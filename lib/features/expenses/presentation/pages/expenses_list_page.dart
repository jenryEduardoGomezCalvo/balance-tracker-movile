import 'package:flutter/material.dart';
import '../../../../core/widgets/empty_state_widget.dart';

class ExpensesListPage extends StatefulWidget {
  final String groupId;

  const ExpensesListPage({
    super.key,
    required this.groupId,
  });

  @override
  State<ExpensesListPage> createState() => _ExpensesListPageState();
}

class _ExpensesListPageState extends State<ExpensesListPage> {
  @override
  Widget build(BuildContext context) {
    return const EmptyStateWidget(
      icon: Icons.receipt_long,
      title: 'Sin gastos',
      subtitle: 'Agrega el primer gasto al grupo',
    );
  }
}
