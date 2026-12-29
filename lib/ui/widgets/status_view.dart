import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/expense_bloc/expense_cubit.dart';
import '../../logic/expense_bloc/expense_state.dart';

/// Shows loading or error, and builds [builder] once data is ready.
class StatusView extends StatelessWidget {
  const StatusView({super.key, required this.builder});

  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) => BlocBuilder<ExpenseCubit, ExpenseState>(
        buildWhen: (a, b) => a.status != b.status,
        builder: (context, state) => switch (state.status) {
          Status.loading => const Center(child: CircularProgressIndicator()),
          Status.error => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Could not load your data'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: context.read<ExpenseCubit>().load,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          Status.ready => builder(context),
        },
      );
}
