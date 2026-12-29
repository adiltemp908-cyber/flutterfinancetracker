import 'package:flutter/material.dart';
import '../../data/models/category.dart';

class CategoryChipBar extends StatelessWidget {
  const CategoryChipBar(
      {super.key, required this.selected, required this.onSelected});

  /// null means "All".
  final Category? selected;
  final ValueChanged<Category?> onSelected;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final c in <Category?>[null, ...Category.values])
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(c?.label ?? 'All'),
                  selected: c == selected,
                  onSelected: (_) => onSelected(c),
                ),
              ),
          ],
        ),
      );
}
