import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../providers/expense_provider.dart';
import '../widgets/add_expense_dialog.dart';
import '../widgets/expense_list_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Controle Rápido'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            tooltip: 'Limpar tudo',
            onPressed: () {
              Provider.of<ExpenseProvider>(context, listen: false)
                  .clearAllExpenses();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildTotalExpenseCard(context),
          Expanded(child: _buildExpenseList()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => const AddExpenseDialog(),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildTotalExpenseCard(BuildContext context) {
    final total = Provider.of<ExpenseProvider>(context).totalExpense;
    final formatadorMoeda =
        NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Gasto Total do Período',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          Text(
            formatadorMoeda.format(total),
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildExpenseList() {
    return Consumer<ExpenseProvider>(
      builder: (ctx, expenseProvider, child) {
        final expenses = expenseProvider.expenses;
        if (expenses.isEmpty) {
          return const Center(child: Text('Nenhuma despesa registrada.'));
        }
        return ListView.builder(
          itemCount: expenses.length,
          itemBuilder: (ctx, index) =>
              ExpenseListItem(expense: expenses[index]),
        );
      },
    );
  }
}
