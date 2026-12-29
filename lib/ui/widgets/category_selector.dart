import 'package:flutter/material.dart';
import '../../data/models/category.dart';

class CategorySelector extends StatelessWidget {
  const CategorySelector(
      {super.key, required this.selected, required this.onSelected});

  final Category selected;
  final ValueChanged<Category> onSelected;

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final c in Category.values.where((c) => c != Category.income))
            ChoiceChip(
              label: Text(c.label),
              selected: c == selected,
              onSelected: (_) => onSelected(c),
            ),
        ],
      );
}
