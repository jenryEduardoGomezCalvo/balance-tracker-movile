import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../balances/presentation/providers/balance_provider.dart';
import '../providers/expense_provider.dart';
import '../widgets/expense_category_icon.dart';

class ExpenseDetailPage extends StatefulWidget {
  final String? groupId;
  final String? expenseId;

  const ExpenseDetailPage({super.key, this.groupId, this.expenseId});

  @override
  State<ExpenseDetailPage> createState() => _ExpenseDetailPageState();
}

class _ExpenseDetailPageState extends State<ExpenseDetailPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.groupId != null && widget.expenseId != null) {
        context.read<ExpenseProvider>().getExpenses(widget.groupId!);
      }
    });
  }

  Future<void> _handleDelete() async {
    if (widget.groupId == null || widget.expenseId == null) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar Gasto'),
        content: const Text('¿Estás seguro de eliminar este gasto?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      final provider = context.read<ExpenseProvider>();
      final success = await provider.deleteExpense(widget.groupId!, widget.expenseId!);
      if (success && mounted) {
        if (widget.groupId != null) {
          context.read<BalanceProvider>().getBalances(widget.groupId!);
        }
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final expense = provider.expenses.where((e) => e.id == widget.expenseId).firstOrNull;
    final currencyFormat = NumberFormat.currency(locale: 'es_MX', symbol: '\$');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Gasto'),
        actions: [
          if (expense != null)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: _handleDelete,
            ),
        ],
      ),
      body: expense == null
          ? const ErrorDisplayWidget(message: 'Gasto no encontrado')
          : Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: ExpenseCategoryIcon(
                      category: expense.category.name,
                      size: 64,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    expense.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    currencyFormat.format(expense.amount),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                  const SizedBox(height: 24),
                  _buildInfoRow(context, 'Categoría', expense.category.name),
                  _buildInfoRow(context, 'Pagado por', expense.paidByName ?? 'Desconocido'),
                  _buildInfoRow(context, 'Fecha', DateFormat('dd/MM/yyyy').format(expense.date)),
                ],
              ),
            ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
