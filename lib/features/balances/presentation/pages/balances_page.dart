import 'package:flutter/material.dart';
import '../../../../core/widgets/empty_state_widget.dart';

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
  Widget build(BuildContext context) {
    return const EmptyStateWidget(
      icon: Icons.balance,
      title: 'Todo en orden',
      subtitle: 'No hay deudas pendientes en este grupo',
    );
  }
}
