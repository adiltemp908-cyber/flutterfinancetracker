import 'package:equatable/equatable.dart';
import 'category.dart';

class Transaction extends Equatable {
  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.isIncome,
    required this.category,
    required this.date,
  });

  final String id;
  final String title;
  final double amount;
  final bool isIncome;
  final Category category;
  final DateTime date;

  @override
  List<Object?> get props => [id, title, amount, isIncome, category, date];

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'amount': amount,
        'isIncome': isIncome,
        'category': category.name,
        'date': date.toIso8601String(),
      };

  factory Transaction.fromMap(Map<String, dynamic> m) => Transaction(
        id: m['id'] as String,
        title: m['title'] as String,
        amount: (m['amount'] as num).toDouble(),
        isIncome: m['isIncome'] as bool,
        category: Category.values.byName(m['category'] as String),
        date: DateTime.parse(m['date'] as String),
      );
}
