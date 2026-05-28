import 'package:flutter/material.dart';

class ExpenseSplitForm extends StatelessWidget {
  final List<String> memberIds;
  final List<String> memberNames;
  final Map<String, double> splits;
  final Function(String userId, double amount) onSplitChanged;
  final String? selectedPayer;
  final Function(String userId) onPayerChanged;

  const ExpenseSplitForm({
    super.key,
    required this.memberIds,
    required this.memberNames,
    required this.splits,
    required this.onSplitChanged,
    required this.selectedPayer,
    required this.onPayerChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dividir entre',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        if (memberNames.isEmpty)
          Text(
            'No hay miembros disponibles',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          )
        else
          ...List.generate(memberNames.length, (index) {
            final id = memberIds[index];
            final name = memberNames[index];
            final amount = splits[id] ?? 0.0;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(name),
                  ),
                  SizedBox(
                    width: 120,
                    child: TextFormField(
                      initialValue: amount > 0 ? amount.toString() : '',
                      decoration: InputDecoration(
                        prefixText: '\$ ',
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        final parsed = double.tryParse(value);
                        onSplitChanged(
                          id,
                          parsed ?? 0.0,
                        );
                      },
                    ),
                  ),
                  Radio<String>(
                    value: id,
                    groupValue: selectedPayer ?? '',
                    onChanged: (value) {
                      if (value != null) {
                        onPayerChanged(value);
                      }
                    },
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }
}
