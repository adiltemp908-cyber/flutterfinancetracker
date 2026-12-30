import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/transaction.dart';
import '../../data/repositories/expense_repository.dart';
import 'expense_event.dart';
import 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  ExpenseBloc(this._repository) : super(const ExpenseState()) {
    on<ExpenseLoadRequested>(_onLoad);
    on<ExpenseSaved>(_onSave);
    on<ExpenseDeleted>(_onDelete);
    on<ExpenseCleared>(_onClear);
    on<ExpenseFilterChanged>(_onFilterChanged);
    on<ExpenseQueryChanged>(_onQueryChanged);
  }

  final ExpenseRepository _repository;

  Future<void> _onLoad(
    ExpenseLoadRequested event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(state.copyWith(status: Status.loading));
    try {
      await Future<void>.delayed(const Duration(milliseconds: 600));
      if (event.simulateError) throw Exception('Simulated failure');
      final items = await _repository.load();
      emit(state.copyWith(status: Status.ready, items: _sorted(items)));
    } catch (_) {
      emit(state.copyWith(status: Status.error));
    }
  }

  Future<void> _onSave(
    ExpenseSaved event,
    Emitter<ExpenseState> emit,
  ) =>
      _update(
        [
          for (final old in state.items)
            if (old.id != event.transaction.id) old,
          event.transaction,
        ],
        emit,
      );

  Future<void> _onDelete(
    ExpenseDeleted event,
    Emitter<ExpenseState> emit,
  ) =>
      _update(state.items.where((t) => t.id != event.id).toList(), emit);

  Future<void> _onClear(
    ExpenseCleared event,
    Emitter<ExpenseState> emit,
  ) =>
      _update([], emit);

  void _onFilterChanged(
    ExpenseFilterChanged event,
    Emitter<ExpenseState> emit,
  ) =>
      emit(state.copyWith(filter: () => event.category));

  void _onQueryChanged(
    ExpenseQueryChanged event,
    Emitter<ExpenseState> emit,
  ) =>
      emit(state.copyWith(query: event.query));

  List<Transaction> _sorted(List<Transaction> items) =>
      List.of(items)..sort((a, b) => b.date.compareTo(a.date));

  Future<void> _update(
    List<Transaction> items,
    Emitter<ExpenseState> emit,
  ) async {
    final next = _sorted(items);
    emit(state.copyWith(items: next));
    try {
      await _repository.save(next);
    } catch (_) {
      emit(state.copyWith(status: Status.error));
    }
  }
}
