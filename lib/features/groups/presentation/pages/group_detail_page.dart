import 'package:flutter/material.dart';
import '../../../expenses/presentation/pages/expenses_list_page.dart';
import '../../../balances/presentation/pages/balances_page.dart';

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
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grupo'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Gastos'),
            Tab(text: 'Miembros'),
            Tab(text: 'Balances'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          ExpensesListPage(groupId: widget.groupId ?? ''),
          const Center(child: Text('Miembros')),
          BalancesPage(groupId: widget.groupId),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(
          context,
          '/expenses/create',
          arguments: widget.groupId,
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
