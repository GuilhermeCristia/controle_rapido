import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/expense.dart';
import '../providers/expense_provider.dart';

class ExpenseListItem extends StatelessWidget {
  final Expense expense;

  const ExpenseListItem({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    final formatadorMoeda =
        NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    return Dismissible(
      key: ValueKey(expense.id),
      direction: DismissDirection.endToStart,
      // Funcionalidade para apagar um registro [cite: 28]
      onDismissed: (_) {
        Provider.of<ExpenseProvider>(context, listen: false)
            .deleteExpense(expense.id);
      },
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(categoryToString(expense.category)[0]),
        ),
        title: Text(expense.description),
        subtitle: Text(
          '${categoryToString(expense.category)} - ${DateFormat('dd/MM/yy').format(expense.date)}',
        ),
        trailing: Text(
          formatadorMoeda.format(expense.amount),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
