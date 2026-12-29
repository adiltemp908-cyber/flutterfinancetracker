import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/category.dart';
import '../../data/models/transaction.dart';
import '../../data/repositories/expense_repository.dart';
import 'expense_state.dart';

class ExpenseCubit extends Cubit<ExpenseState> {
  ExpenseCubit(this._repository) : super(const ExpenseState());

  final ExpenseRepository _repository;

  Future<void> load({bool simulateError = false}) async {
    emit(state.copyWith(status: Status.loading));
    try {
      await Future<void>.delayed(const Duration(milliseconds: 600));
      if (simulateError) throw Exception('Simulated failure');
      final items = await _repository.load();
      emit(state.copyWith(status: Status.ready, items: _sorted(items)));
    } catch (_) {
      emit(state.copyWith(status: Status.error));
    }
  }

  Future<void> save(Transaction t) => _update([
        for (final old in state.items)
          if (old.id != t.id) old,
        t,
      ]);

  Future<void> delete(String id) =>
      _update(state.items.where((t) => t.id != id).toList());

  Future<void> clearAll() => _update([]);

  void setFilter(Category? c) => emit(state.copyWith(filter: () => c));

  void setQuery(String q) => emit(state.copyWith(query: q));

  List<Transaction> _sorted(List<Transaction> items) =>
      List.of(items)..sort((a, b) => b.date.compareTo(a.date));

  Future<void> _update(List<Transaction> items) async {
    final next = _sorted(items);
    emit(state.copyWith(items: next));
    try {
      await _repository.save(next);
    } catch (_) {
      emit(state.copyWith(status: Status.error));
    }
  }
}
