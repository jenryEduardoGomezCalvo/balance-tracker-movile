import 'package:flutter/material.dart';
import '../../../../core/widgets/empty_state_widget.dart';

class GroupsListPage extends StatefulWidget {
  const GroupsListPage({super.key});

  @override
  State<GroupsListPage> createState() => _GroupsListPageState();
}

class _GroupsListPageState extends State<GroupsListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Grupos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => Navigator.pushNamed(context, '/groups/create'),
          ),
        ],
      ),
      body: const Center(
        child: EmptyStateWidget(
          icon: Icons.group_add,
          title: 'No tienes grupos',
          subtitle: 'Crea un grupo para empezar a dividir gastos',
        ),
      ),
    );
  }
}
