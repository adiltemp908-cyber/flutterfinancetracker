import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/category.dart';
import '../../data/models/transaction.dart';
import '../../logic/expense_bloc/expense_bloc.dart';
import '../../logic/expense_bloc/expense_event.dart';
import '../../logic/expense_bloc/expense_state.dart';
import '../widgets/balance_card.dart';
import '../widgets/category_chip_bar.dart';
import '../widgets/search_field.dart';
import '../widgets/status_view.dart';
import '../widgets/transaction_tile.dart';
import 'add_edit_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openForm(BuildContext context, [Transaction? existing]) =>
      Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => AddEditScreen(existing: existing)));

  void _delete(BuildContext context, Transaction t) {
    final bloc = context.read<ExpenseBloc>();
    bloc.add(ExpenseDeleted(t.id));
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
        content: const Text('Transaction deleted'),
        action: SnackBarAction(
            label: 'Undo', onPressed: () => bloc.add(ExpenseSaved(t))),
      ));
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ExpenseBloc>();
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Expenses'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () =>
                AppTheme.mode.value = dark ? ThemeMode.light : ThemeMode.dark,
          ),
          if (kDebugMode)
            PopupMenuButton<VoidCallback>(
              icon: const Icon(Icons.bug_report),
              onSelected: (action) => action(),
              itemBuilder: (_) => [
                PopupMenuItem(
                    value: () => bloc
                        .add(const ExpenseLoadRequested(simulateError: true)),
                    child: const Text('Show error state')),
                PopupMenuItem(
                    value: () => bloc.add(const ExpenseCleared()),
                    child: const Text('Delete all data')),
              ],
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(context),
        tooltip: 'Add transaction',
        child: const Icon(Icons.add),
      ),
      body: StatusView(
        builder: (context) => CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList.list(
                children: [
                  BlocSelector<ExpenseBloc, ExpenseState, (double, double)>(
                    selector: (s) =>
                        (s.total(isIncome: true), s.total(isIncome: false)),
                    builder: (_, totals) =>
                        BalanceCard(income: totals.$1, expense: totals.$2),
                  ),
                  const SizedBox(height: 16),
                  BlocSelector<ExpenseBloc, ExpenseState, Category?>(
                    selector: (s) => s.filter,
                    builder: (_, filter) => CategoryChipBar(
                        selected: filter,
                        onSelected: (c) => bloc.add(ExpenseFilterChanged(c))),
                  ),
                  const SizedBox(height: 12),
                  const SearchField(),
                ],
              ),
            ),
            BlocBuilder<ExpenseBloc, ExpenseState>(
              builder: (context, state) {
                final visible = state.visible;
                if (visible.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Center(
                      child: Text(state.items.isEmpty
                          ? 'No transactions yet. Tap + to add one.'
                          : 'No matching results'),
                    ),
                  );
                }
                final expenses = [
                  for (final t in visible)
                    if (!t.isIncome) t.amount
                ]..sort();
                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                  sliver: SliverMainAxisGroup(slivers: [
                    if (expenses.isNotEmpty)
                      SliverToBoxAdapter(
                        child: Text('Min: ${formatInr(expenses.first)}\n'
                            'Max: ${formatInr(expenses.last)}'),
                      ),
                    SliverList.builder(
                      itemCount: visible.length,
                      itemBuilder: (_, i) {
                        final t = visible[i];
                        return Dismissible(
                          key: ValueKey(t.id),
                          direction: DismissDirection.endToStart,
                          background: ColoredBox(
                            color: Theme.of(context).colorScheme.errorContainer,
                            child: const Align(
                              alignment: Alignment.centerRight,
                              child: Padding(
                                padding: EdgeInsets.all(16),
                                child: Icon(Icons.delete),
                              ),
                            ),
                          ),
                          onDismissed: (_) => _delete(context, t),
                          child: TransactionTile(
                              transaction: t,
                              onTap: () => _openForm(context, t)),
                        );
                      },
                    ),
                  ]),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
