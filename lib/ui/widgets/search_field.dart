import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/expense_bloc/expense_bloc.dart';
import '../../logic/expense_bloc/expense_event.dart';

class SearchField extends StatefulWidget {
  const SearchField({super.key});

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  late final _controller =
      TextEditingController(text: context.read<ExpenseBloc>().state.query);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
        controller: _controller,
        textInputAction: TextInputAction.search,
        onChanged: (q) =>
            context.read<ExpenseBloc>().add(ExpenseQueryChanged(q)),
        onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
        decoration: const InputDecoration(
            hintText: 'Search titles', prefixIcon: Icon(Icons.search)),
      );
}
