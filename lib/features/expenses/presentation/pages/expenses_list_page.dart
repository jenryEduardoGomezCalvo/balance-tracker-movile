import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/enums/view_state.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/empty_state_widget.dart';
import '../providers/expense_provider.dart';
import '../widgets/expense_card_widget.dart';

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
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExpenseProvider>().getExpenses(widget.groupId);
    });
  }

  Future<void> _refresh() async {
    await context.read<ExpenseProvider>().getExpenses(widget.groupId);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();

    switch (provider.state) {
      case ViewState.loading:
        return const LoadingWidget();
      case ViewState.error:
        return ErrorDisplayWidget(
          message: provider.errorMessage ?? 'Error al cargar gastos',
          onRetry: _refresh,
        );
      case ViewState.idle:
        return const SizedBox.shrink();
      case ViewState.success:
        if (provider.expenses.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.receipt_long,
            title: 'Sin gastos',
            subtitle: 'Agrega el primer gasto al grupo',
          );
        }
        return RefreshIndicator(
          onRefresh: _refresh,
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: provider.expenses.length,
            itemBuilder: (context, index) {
              final expense = provider.expenses[index];
              return ExpenseCardWidget(
                title: expense.title,
                category: expense.category.name,
                paidByName: expense.paidByName,
                date: expense.date,
                amount: expense.amount,
                onTap: () => Navigator.pushNamed(
                  context,
                  '/groups/${widget.groupId}/expenses/${expense.id}',
                ),
              );
            },
          ),
        );
    }
  }
}
