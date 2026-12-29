import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/transaction.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile(
      {super.key, required this.transaction, required this.onTap});

  final Transaction transaction;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = transaction;
    final label = t.isIncome ? 'Income' : t.category.label;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(child: Icon(t.category.icon)),
              const SizedBox(width: 12),
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium),
                    Text('$label, ${formatDate(t.date)}',
                        style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${t.isIncome ? '+' : '-'}${formatInr(t.amount)}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppTheme.amountColor(theme.colorScheme,
                          isIncome: t.isIncome),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
