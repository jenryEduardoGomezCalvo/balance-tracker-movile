import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../../core/enums/view_state.dart';
import '../../../groups/presentation/providers/group_provider.dart';
import '../providers/expense_provider.dart';
import '../widgets/expense_category_icon.dart';

class CreateExpensePage extends StatefulWidget {
  final String? groupId;

  const CreateExpensePage({super.key, this.groupId});

  @override
  State<CreateExpensePage> createState() => _CreateExpensePageState();
}

class _CreateExpensePageState extends State<CreateExpensePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String _selectedCategory = 'food';
  String? _selectedPayer;

  final _categories = [
    ('food', 'Comida'),
    ('transport', 'Transporte'),
    ('accommodation', 'Alojamiento'),
    ('entertainment', 'Entretenimiento'),
    ('health', 'Salud'),
    ('other', 'Otro'),
  ];

  @override
  void initState() {
    super.initState();
    if (widget.groupId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<GroupProvider>().getMembers(widget.groupId!);
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _handleCreate() async {
    if (!_formKey.currentState!.validate()) return;
    if (widget.groupId == null) return;
    if (_selectedPayer == null || _selectedPayer!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona quién pagó')),
      );
      return;
    }
    final provider = context.read<ExpenseProvider>();
    final amount = double.parse(_amountController.text.trim());
    final success = await provider.createExpense(
      widget.groupId!,
      _titleController.text.trim(),
      amount,
      _selectedCategory,
      _selectedDate,
      _selectedPayer!,
    );
    if (success && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final expenseProvider = context.watch<ExpenseProvider>();
    final groupProvider = context.watch<GroupProvider>();
    final members = groupProvider.members;
    final isLoading = expenseProvider.state == ViewState.loading;
    final dateFormat = DateFormat('dd/MM/yyyy');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar Gasto'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  prefixIcon: Icon(Icons.receipt),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingresa un título';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(
                  labelText: 'Monto',
                  prefixIcon: Icon(Icons.attach_money),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingresa el monto';
                  }
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return 'Ingresa un monto válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  prefixIcon: Icon(Icons.category),
                ),
                items: _categories.map((cat) {
                  return DropdownMenuItem(
                    value: cat.$1,
                    child: Row(
                      children: [
                        ExpenseCategoryIcon(category: cat.$1),
                        const SizedBox(width: 12),
                        Text(cat.$2),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedCategory = value);
                  }
                },
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: _selectDate,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Fecha',
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  child: Text(dateFormat.format(_selectedDate)),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedPayer,
                decoration: const InputDecoration(
                  labelText: 'Pagado por',
                  prefixIcon: Icon(Icons.person),
                ),
                items: members.map((m) {
                  final name = m.user?.name ?? m.userId;
                  return DropdownMenuItem(
                    value: m.userId,
                    child: Text(name),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedPayer = value);
                  }
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Selecciona quién pagó';
                  }
                  return null;
                },
              ),
              if (groupProvider.memberState == ViewState.error)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    groupProvider.errorMessage ?? 'Error al cargar miembros',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                      fontSize: 12,
                    ),
                  ),
                ),
              if (expenseProvider.errorMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  expenseProvider.errorMessage!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: isLoading ? null : _handleCreate,
                icon: isLoading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.check),
                label: const Text('Crear Gasto'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
