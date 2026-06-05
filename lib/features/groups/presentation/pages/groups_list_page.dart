import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/enums/view_state.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/empty_state_widget.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/group_provider.dart';
import '../widgets/group_card_widget.dart';

class GroupsListPage extends StatefulWidget {
  const GroupsListPage({super.key});

  @override
  State<GroupsListPage> createState() => _GroupsListPageState();
}

class _GroupsListPageState extends State<GroupsListPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GroupProvider>().getGroups();
    });
  }

  Future<void> _refresh() async {
    await context.read<GroupProvider>().getGroups();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GroupProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Grupos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => Navigator.pushNamed(context, '/create-group'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthProvider>().logout();
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
              }
            },
          ),
        ],
      ),
      body: _buildBody(provider),
    );
  }

  Widget _buildBody(GroupProvider provider) {
    switch (provider.state) {
      case ViewState.loading:
        return const LoadingWidget(message: 'Cargando grupos...');
      case ViewState.error:
        return ErrorDisplayWidget(
          message: provider.errorMessage ?? 'Error al cargar grupos',
          onRetry: _refresh,
        );
      case ViewState.idle:
        return const SizedBox.shrink();
      case ViewState.success:
        if (provider.groups.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.group_add,
            title: 'No tienes grupos',
            subtitle: 'Crea un grupo para empezar a dividir gastos',
          );
        }
        return RefreshIndicator(
          onRefresh: _refresh,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.groups.length,
            itemBuilder: (context, index) {
              final group = provider.groups[index];
              return GroupCardWidget(
                name: group.name,
                description: group.description,
                memberCount: group.memberCount ?? 0,
                currency: group.currency,
                onTap: () => Navigator.pushNamed(
                  context,
                  '/groups/${group.id}',
                ),
              );
            },
          ),
        );
    }
  }
}
