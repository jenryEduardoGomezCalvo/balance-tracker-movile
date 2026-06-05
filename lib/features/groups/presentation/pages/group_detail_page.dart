import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/enums/view_state.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../expenses/presentation/pages/expenses_list_page.dart';
import '../../../expenses/presentation/providers/expense_provider.dart';
import '../../../balances/presentation/pages/balances_page.dart';
import '../../../balances/presentation/providers/balance_provider.dart';
import '../providers/group_provider.dart';
import '../widgets/member_list_widget.dart';

class GroupDetailPage extends StatefulWidget {
  final String? groupId;

  const GroupDetailPage({super.key, this.groupId});

  @override
  State<GroupDetailPage> createState() => _GroupDetailPageState();
}

class _GroupDetailPageState extends State<GroupDetailPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.groupId != null) {
        context.read<GroupProvider>().getGroupDetails(widget.groupId!);
        context.read<GroupProvider>().getMembers(widget.groupId!);
        context.read<ExpenseProvider>().getExpenses(widget.groupId!);
        context.read<BalanceProvider>().getBalances(widget.groupId!);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final groupProvider = context.watch<GroupProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(groupProvider.selectedGroup?.name ?? 'Grupo'),
        actions: [
          if (widget.groupId != null)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () async {
                await Navigator.pushNamed(
                  context,
                  '/groups/${widget.groupId}/edit',
                );
                if (mounted && widget.groupId != null) {
                  context.read<GroupProvider>().getGroupDetails(widget.groupId!);
                  context.read<GroupProvider>().getMembers(widget.groupId!);
                }
              },
            ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Gastos'),
            Tab(text: 'Miembros'),
            Tab(text: 'Balances'),
          ],
        ),
      ),
      body: groupProvider.detailState == ViewState.loading
          ? const LoadingWidget()
          : TabBarView(
              controller: _tabController,
              children: [
                ExpensesListPage(groupId: widget.groupId ?? ''),
                _buildMembersTab(groupProvider),
                BalancesPage(groupId: widget.groupId),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(
            context,
            '/groups/${widget.groupId}/expenses/create',
          );
          if (mounted && widget.groupId != null) {
            context.read<BalanceProvider>().getBalances(widget.groupId!);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildMembersTab(GroupProvider provider) {
    if (provider.memberState == ViewState.loading) {
      return const LoadingWidget();
    }
    return MemberListWidget(
      members: provider.members,
      onAddMember: widget.groupId != null
          ? () => _showAddMemberDialog(widget.groupId!)
          : null,
    );
  }

  void _showAddMemberDialog(String groupId) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Agregar Miembro'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Correo del usuario',
            prefixIcon: Icon(Icons.email),
          ),
          keyboardType: TextInputType.emailAddress,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () async {
              final email = controller.text.trim();
              if (email.isNotEmpty) {
                await context
                    .read<GroupProvider>()
                    .addMember(groupId, email);
                if (ctx.mounted) Navigator.pop(ctx);
              }
            },
            child: const Text('Agregar'),
          ),
        ],
      ),
    );
  }
}
