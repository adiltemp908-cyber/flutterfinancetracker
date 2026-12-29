import 'package:flutter/material.dart';

enum Category {
  food('Food', Icons.restaurant),
  travel('Travel', Icons.directions_transit),
  bills('Bills', Icons.receipt_long),
  shopping('Shopping', Icons.shopping_bag),
  health('Health', Icons.favorite),
  other('Other', Icons.category),
  income('Income', Icons.payments);

  const Category(this.label, this.icon);
  final String label;
  final IconData icon;
}
