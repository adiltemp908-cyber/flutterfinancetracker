import 'package:equatable/equatable.dart';
import '../../data/models/category.dart';
import '../../data/models/transaction.dart';

sealed class ExpenseEvent extends Equatable {
  const ExpenseEvent();

  @override
  List<Object?> get props => [];
}

final class ExpenseLoadRequested extends ExpenseEvent {
  const ExpenseLoadRequested({this.simulateError = false});

  final bool simulateError;

  @override
  List<Object?> get props => [simulateError];
}

final class ExpenseSaved extends ExpenseEvent {
  const ExpenseSaved(this.transaction);

  final Transaction transaction;

  @override
  List<Object?> get props => [transaction];
}

final class ExpenseDeleted extends ExpenseEvent {
  const ExpenseDeleted(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

final class ExpenseCleared extends ExpenseEvent {
  const ExpenseCleared();
}

final class ExpenseFilterChanged extends ExpenseEvent {
  const ExpenseFilterChanged(this.category);

  final Category? category;

  @override
  List<Object?> get props => [category];
}

final class ExpenseQueryChanged extends ExpenseEvent {
  const ExpenseQueryChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}
