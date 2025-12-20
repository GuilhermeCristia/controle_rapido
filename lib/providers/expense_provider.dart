import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/expense.dart';

class ExpenseProvider with ChangeNotifier {
  final _expenseBox = Hive.box<Expense>('expenses');
  List<Expense> _expenses = [];

  ExpenseProvider() {
    loadExpenses();
  }

  List<Expense> get expenses {
    // Ordena da mais recente para a mais antiga
    _expenses.sort((a, b) => b.date.compareTo(a.date));
    return _expenses;
  }

  double get totalExpense {
    // Exibe o gasto total do período
    return _expenses.fold(0.0, (sum, item) => sum + item.amount);
  }

  void loadExpenses() {
    _expenses = _expenseBox.values.toList();
    notifyListeners();
  }

  Future<void> addExpense(
      String description, double amount, Category category) async {
    final newExpense = Expense(
      description: description,
      amount: amount,
      date: DateTime.now(),
      category: category,
    );
    await _expenseBox.put(newExpense.id, newExpense);
    _expenses.add(newExpense);
    notifyListeners();
  }

  Future<void> deleteExpense(String id) async {
    await _expenseBox.delete(id);
    _expenses.removeWhere((expense) => expense.id == id);
    notifyListeners();
  }

  Future<void> clearAllExpenses() async {
    await _expenseBox.clear();
    _expenses.clear();
    notifyListeners();
  }
}
