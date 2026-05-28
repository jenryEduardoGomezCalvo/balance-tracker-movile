import 'package:flutter/material.dart';

class MemberListWidget extends StatelessWidget {
  final List<String> names;
  final List<String?> emails;

  const MemberListWidget({
    super.key,
    required this.names,
    required this.emails,
  });

  @override
  Widget build(BuildContext context) {
    if (names.isEmpty) {
      return Center(
        child: Text(
          'No hay miembros en este grupo',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: names.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            child: Text(
              names[index].isNotEmpty ? names[index][0].toUpperCase() : '?',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Text(names[index]),
          subtitle: emails[index] != null ? Text(emails[index]!) : null,
        );
      },
    );
  }
}
