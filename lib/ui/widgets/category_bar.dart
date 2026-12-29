import 'package:flutter/material.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/category.dart';

class CategoryBar extends StatelessWidget {
  const CategoryBar(
      {super.key,
      required this.category,
      required this.amount,
      required this.share});

  final Category category;
  final double amount;
  final double share;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 8,
            children: [
              Text(category.label),
              Text(
                  '${(share * 100).toStringAsFixed(0)}%, ${formatInr(amount)}'),
            ],
          ),
          const SizedBox(height: 4),
          ColoredBox(
            color: colors.surfaceContainerHighest,
            child: LayoutBuilder(
              builder: (_, box) => Align(
                alignment: Alignment.centerLeft,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: 10,
                  width: box.maxWidth * share,
                  color: colors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
