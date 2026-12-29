import 'package:flutter/material.dart';
import '../../core/utils/formatters.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key, required this.income, required this.expense});

  final double income;
  final double expense;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;
    final text = theme.textTheme.apply(bodyColor: color, displayColor: color);

    Widget figure(String label, double value, TextStyle? style) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: text.labelLarge),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(formatInr(value), style: style),
            ),
          ],
        );

    return Card(
      color: theme.colorScheme.primaryContainer,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            figure('Total balance', income - expense, text.headlineLarge),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: figure('Income', income, text.titleMedium)),
                const SizedBox(width: 12),
                Expanded(child: figure('Expense', expense, text.titleMedium)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
