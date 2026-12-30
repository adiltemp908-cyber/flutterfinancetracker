import 'package:finance_tracker/data/models/category.dart';
import 'package:finance_tracker/data/models/transaction.dart';
import 'package:finance_tracker/data/repositories/expense_repository.dart';
import 'package:finance_tracker/logic/expense_bloc/expense_bloc.dart';
import 'package:finance_tracker/logic/expense_bloc/expense_event.dart';
import 'package:finance_tracker/logic/expense_bloc/expense_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('adds, filters and deletes a transaction', () async {
    SharedPreferences.setMockInitialValues({'transactions': '[]'});
    final bloc = ExpenseBloc(ExpenseRepository());
    addTearDown(bloc.close);

    bloc.add(const ExpenseLoadRequested());
    await bloc.stream.firstWhere((s) => s.status == Status.ready);

    final lunch = Transaction(
      id: 'a',
      title: 'Lunch',
      amount: 120,
      isIncome: false,
      category: Category.food,
      date: DateTime(2026, 12, 1),
    );
    bloc.add(ExpenseSaved(lunch));
    await bloc.stream.firstWhere((s) => s.items.length == 1);
    expect(bloc.state.items, [lunch]);

    bloc.add(const ExpenseFilterChanged(Category.travel));
    await bloc.stream.firstWhere((s) => s.filter == Category.travel);
    expect(bloc.state.visible, isEmpty);

    bloc.add(const ExpenseFilterChanged(Category.food));
    await bloc.stream.firstWhere((s) => s.filter == Category.food);
    expect(bloc.state.visible, [lunch]);

    bloc.add(const ExpenseDeleted('a'));
    await bloc.stream.firstWhere((s) => s.items.isEmpty);
    expect(bloc.state.items, isEmpty);
  });
}
