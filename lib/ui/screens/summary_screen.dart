import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/category.dart';
import '../../data/models/transaction.dart';
import '../../logic/expense_bloc/expense_cubit.dart';
import '../widgets/category_bar.dart';
import '../widgets/status_view.dart';

enum Period { week, month, all }

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  Period _period = Period.month;

  bool _inPeriod(Transaction t) {
    final now = DateTime.now();
    final monday = DateTime(now.year, now.month, now.day - now.weekday + 1);
    final nextMonday = DateTime(monday.year, monday.month, monday.day + 7);
    return switch (_period) {
      Period.week => !t.date.isBefore(monday) && t.date.isBefore(nextMonday),
      Period.month => t.date.year == now.year && t.date.month == now.month,
      Period.all => true,
    };
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Summary')),
        body: StatusView(
          builder: (context) {
            final expenses = context
                .watch<ExpenseCubit>()
                .state
                .items
                .where((t) => !t.isIncome && _inPeriod(t));
            final totals = <Category, double>{};
            for (final t in expenses) {
              totals[t.category] = (totals[t.category] ?? 0) + t.amount;
            }
            final entries = totals.entries.toList()
              ..sort((a, b) => b.value.compareTo(a.value));
            final total = entries.fold(0.0, (sum, e) => sum + e.value);

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SegmentedButton<Period>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: Period.week, label: Text('Week')),
                    ButtonSegment(value: Period.month, label: Text('Month')),
                    ButtonSegment(value: Period.all, label: Text('All')),
                  ],
                  selected: {_period},
                  onSelectionChanged: (s) => setState(() => _period = s.first),
                ),
                const SizedBox(height: 16),
                Text('Total spent'),
                Text(formatInr(total),
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 16),
                if (entries.isEmpty)
                  const Center(child: Text('No expenses in this period')),
                for (final e in entries)
                  CategoryBar(
                      category: e.key, amount: e.value, share: e.value / total),
              ],
            );
          },
        ),
      );
}
