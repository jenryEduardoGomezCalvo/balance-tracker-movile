import 'package:flutter/material.dart';
import '../../domain/entities/group_entity.dart';

class MemberListWidget extends StatelessWidget {
  final List<MemberEntity> members;
  final VoidCallback? onAddMember;

  const MemberListWidget({
    super.key,
    required this.members,
    this.onAddMember,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: members.length + (onAddMember != null ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == members.length && onAddMember != null) {
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                child: Icon(
                  Icons.add,
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                ),
              ),
              title: const Text('Agregar miembro'),
              onTap: onAddMember,
            ),
          );
        }

        final member = members[index];
        final userName = member.user?.name ?? 'Usuario';
        final userEmail = member.user?.email ?? '';

        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            child: Text(
              userName.isNotEmpty ? userName[0].toUpperCase() : '?',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Text(userName),
          subtitle: userEmail.isNotEmpty ? Text(userEmail) : null,
          trailing: Chip(
            label: Text(
              member.role == 'admin' ? 'Admin' : 'Miembro',
              style: const TextStyle(fontSize: 12),
            ),
          ),
        );
      },
    );
  }
}
