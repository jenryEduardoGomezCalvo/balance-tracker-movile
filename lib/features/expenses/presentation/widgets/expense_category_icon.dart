import 'package:flutter/material.dart';

class ExpenseCategoryIcon extends StatelessWidget {
  final String category;
  final double size;

  const ExpenseCategoryIcon({
    super.key,
    required this.category,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Icon(
      _getIcon(),
      size: size,
      color: _getColor(context),
    );
  }

  IconData _getIcon() {
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.restaurant;
      case 'transport':
        return Icons.directions_car;
      case 'accommodation':
        return Icons.hotel;
      case 'entertainment':
        return Icons.movie;
      case 'health':
        return Icons.local_hospital;
      case 'other':
      default:
        return Icons.receipt_long;
    }
  }

  Color _getColor(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    switch (category.toLowerCase()) {
      case 'food':
        return scheme.tertiary;
      case 'transport':
        return scheme.primary;
      case 'accommodation':
        return scheme.secondary;
      case 'entertainment':
        return scheme.tertiaryContainer;
      case 'health':
        return scheme.error;
      case 'other':
      default:
        return scheme.onSurfaceVariant;
    }
  }
}
