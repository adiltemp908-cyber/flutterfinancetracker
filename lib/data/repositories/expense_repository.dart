import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/mock_transactions.dart';
import '../models/transaction.dart';

class ExpenseRepository {
  static const _key = 'transactions';

  Future<List<Transaction>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return List.of(mockTransactions); // first launch
    return (jsonDecode(raw) as List)
        .map((e) => Transaction.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<Transaction> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode([for (final t in items) t.toMap()]));
  }
}
