import 'package:finance_tracker/data/models/category.dart';
import 'package:finance_tracker/data/models/transaction.dart';
import 'package:finance_tracker/data/repositories/expense_repository.dart';
import 'package:finance_tracker/logic/expense_bloc/expense_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('adds, filters and deletes a transaction', () async {
    SharedPreferences.setMockInitialValues({'transactions': '[]'});
    final cubit = ExpenseCubit(ExpenseRepository());
    addTearDown(cubit.close);
    await cubit.load();

    final lunch = Transaction(
      id: 'a',
      title: 'Lunch',
      amount: 120,
      isIncome: false,
      category: Category.food,
      date: DateTime(2026, 12, 1),
    );
    await cubit.save(lunch);
    expect(cubit.state.items, [lunch]);

    cubit.setFilter(Category.travel);
    expect(cubit.state.visible, isEmpty);
    cubit.setFilter(Category.food);
    expect(cubit.state.visible, [lunch]);

    await cubit.delete('a');
    expect(cubit.state.items, isEmpty);
  });
}
