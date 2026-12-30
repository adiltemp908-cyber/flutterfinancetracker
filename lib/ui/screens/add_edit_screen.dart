import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/category.dart';
import '../../data/models/transaction.dart';
import '../../logic/expense_bloc/expense_bloc.dart';
import '../../logic/expense_bloc/expense_event.dart';
import '../widgets/category_selector.dart';

class AddEditScreen extends StatefulWidget {
  const AddEditScreen({super.key, this.existing});

  final Transaction? existing;

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  static final _amountPattern = RegExp(r'^\d{0,7}(\.\d{0,2})?$');

  final _formKey = GlobalKey<FormState>();
  final _scroll = ScrollController();
  final _amountFocus = FocusNode();
  final _titleFocus = FocusNode();
  late final _amount =
      TextEditingController(text: widget.existing?.amount.toStringAsFixed(2));
  late final _title = TextEditingController(text: widget.existing?.title);
  late bool _isIncome = widget.existing?.isIncome ?? false;
  late Category _category = switch (widget.existing?.category) {
    null || Category.income => Category.food,
    final c => c,
  };
  late DateTime _date = widget.existing?.date ?? DateTime.now();

  @override
  void dispose() {
    _amount.dispose();
    _title.dispose();
    _scroll.dispose();
    _amountFocus.dispose();
    _titleFocus.dispose();
    super.dispose();
  }

  void _hideKeyboard() => FocusManager.instance.primaryFocus?.unfocus();

  Future<void> _pickDate() async {
    _hideKeyboard();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  void _save() {
    _hideKeyboard();
    if (_formKey.currentState!.validate()) {
      context.read<ExpenseBloc>().add(ExpenseSaved(Transaction(
            id: widget.existing?.id ??
                DateTime.now().microsecondsSinceEpoch.toString(),
            title: _title.text.trim(),
            amount: double.parse(_amount.text),
            isIncome: _isIncome,
            category: _isIncome ? Category.income : _category,
            date: _date,
          )));
      Navigator.of(context).pop();
    } else {
      _scroll.animateTo(0,
          duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 16);
    return Scaffold(
      appBar: AppBar(
        title: Text(
            widget.existing == null ? 'Add Transaction' : 'Edit Transaction'),
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _hideKeyboard,
        child: SafeArea(
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SingleChildScrollView(
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SegmentedButton<bool>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(value: false, label: Text('Expense')),
                      ButtonSegment(value: true, label: Text('Income')),
                    ],
                    selected: {_isIncome},
                    onSelectionChanged: (s) =>
                        setState(() => _isIncome = s.first),
                  ),
                  gap,
                  TextFormField(
                    controller: _amount,
                    focusNode: _amountFocus,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => _titleFocus.requestFocus(),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      TextInputFormatter.withFunction((old, next) =>
                          _amountPattern.hasMatch(next.text) ? next : old),
                    ],
                    decoration: const InputDecoration(
                        labelText: 'Amount', prefixText: '₹ '),
                    validator: (v) => (double.tryParse(v ?? '') ?? 0) > 0
                        ? null
                        : 'Enter an amount above 0',
                  ),
                  gap,
                  TextFormField(
                    controller: _title,
                    focusNode: _titleFocus,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _hideKeyboard(),
                    maxLength: 100,
                    decoration: const InputDecoration(labelText: 'Title'),
                    validator: (v) =>
                        (v ?? '').trim().isEmpty ? 'Enter a title' : null,
                  ),
                  if (!_isIncome) ...[
                    gap,
                    Text('Category',
                        style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 8),
                    CategorySelector(
                      selected: _category,
                      onSelected: (c) => setState(() => _category = c),
                    ),
                  ],
                  gap,
                  InkWell(
                    onTap: _pickDate,
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Date',
                        suffixIcon: Icon(Icons.calendar_today),
                      ),
                      child: Text(formatDate(_date)),
                    ),
                  ),
                  gap,
                  FilledButton(
                      onPressed: _save, child: const Text('Save Transaction')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
