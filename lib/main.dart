import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/expense_repository.dart';
import 'logic/expense_bloc/expense_cubit.dart';
import 'ui/screens/main_shell.dart';

void main() => runApp(const FinanceApp());

class FinanceApp extends StatelessWidget {
  const FinanceApp({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => ExpenseCubit(ExpenseRepository())..load(),
        child: ValueListenableBuilder(
          valueListenable: AppTheme.mode,
          builder: (_, mode, __) => MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Expenses',
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: mode,
            home: const MainShell(),
          ),
        ),
      );
}
