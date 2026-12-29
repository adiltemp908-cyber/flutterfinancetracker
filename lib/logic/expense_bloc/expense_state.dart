import 'package:equatable/equatable.dart';
import '../../data/models/category.dart';
import '../../data/models/transaction.dart';

enum Status { loading, ready, error }

class ExpenseState extends Equatable {
  const ExpenseState({
    this.status = Status.loading,
    this.items = const [],
    this.filter,
    this.query = '',
  });

  final Status status;
  final List<Transaction> items;
  final Category? filter;
  final String query;

  List<Transaction> get visible => items
      .where((t) =>
          (filter == null || t.category == filter) &&
          t.title.toLowerCase().contains(query.trim().toLowerCase()))
      .toList();

  double total({required bool isIncome}) => items
      .where((t) => t.isIncome == isIncome)
      .fold(0, (sum, t) => sum + t.amount);

  ExpenseState copyWith({
    Status? status,
    List<Transaction>? items,
    Category? Function()? filter,
    String? query,
  }) =>
      ExpenseState(
        status: status ?? this.status,
        items: items ?? this.items,
        filter: filter == null ? this.filter : filter(),
        query: query ?? this.query,
      );

  @override
  List<Object?> get props => [status, items, filter, query];
}
