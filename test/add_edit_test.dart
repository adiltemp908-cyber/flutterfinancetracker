import 'package:finance_tracker/data/repositories/expense_repository.dart';
import 'package:finance_tracker/logic/expense_bloc/expense_cubit.dart';
import 'package:finance_tracker/ui/screens/add_edit_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Add form validates amount and title', (tester) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => ExpenseCubit(ExpenseRepository()),
        child: const MaterialApp(home: AddEditScreen()),
      ),
    );

    final save = find.text('Save Transaction');
    await tester.ensureVisible(save);
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(find.text('Enter an amount above 0'), findsOneWidget);
    expect(find.text('Enter a title'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), '50');
    await tester.enterText(find.byType(TextFormField).at(1), 'Tea');
    await tester.pumpAndSettle();
    expect(find.text('Enter an amount above 0'), findsNothing);
    expect(find.text('Enter a title'), findsNothing);
  });
}
