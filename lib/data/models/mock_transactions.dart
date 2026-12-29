import 'category.dart';
import 'transaction.dart';

Transaction _tx(
        String id, String title, double amount, Category category, int day,
        {bool isIncome = false}) =>
    Transaction(
      id: id,
      title: title,
      amount: amount,
      isIncome: isIncome,
      category: category,
      date: DateTime(2026, 12, day),
    );

final mockTransactions = <Transaction>[
  _tx('1', 'Lunch Bowl', 320, Category.food, 23),
  _tx('2', 'Stipend', 25000, Category.income, 20, isIncome: true),
  _tx('3', 'Metro Pass', 1200, Category.travel, 18),
  _tx('4', 'Electricity bill', 2360, Category.bills, 15),
  _tx('5', 'Very long title ' * 6 + 'test', 9999999.99, Category.shopping, 10),
];
