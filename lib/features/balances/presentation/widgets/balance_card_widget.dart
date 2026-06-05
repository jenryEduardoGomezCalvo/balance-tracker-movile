import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BalanceCardWidget extends StatelessWidget {
  final double amount;
  final String fromUserName;
  final String toUserName;
  final VoidCallback? onSettle;

  const BalanceCardWidget({
    super.key,
    required this.amount,
    required this.fromUserName,
    required this.toUserName,
    this.onSettle,
  });

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      locale: 'es_MX',
      symbol: '\$',
    );

    final isPositive = amount > 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: isPositive
                  ? Theme.of(context).colorScheme.primaryContainer
                  : Theme.of(context).colorScheme.errorContainer,
              child: Icon(
                isPositive ? Icons.arrow_downward : Icons.arrow_upward,
                          color: isPositive
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.error,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isPositive
                        ? '$fromUserName te debe'
                        : 'Tú debes a $toUserName',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  Text(
                    currencyFormat.format(amount.abs()),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                color: isPositive
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.error,
                        ),
                  ),
                ],
              ),
            ),
            if (onSettle != null)
              FilledButton.tonalIcon(
                onPressed: onSettle,
                icon: const Icon(Icons.check, size: 18),
                label: const Text('Liquidar'),
              ),
          ],
        ),
      ),
    );
  }
}
