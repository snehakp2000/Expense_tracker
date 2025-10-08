import 'package:expense_tracker/models/expenses.dart';
import 'package:expense_tracker/widgets/expense-list/expenseItem.dart';
import 'package:flutter/material.dart';

class ExpenseList extends StatelessWidget {
  const ExpenseList({
    super.key,
    required this.expense,
    required this.onRemoveExpense,
  });
  final List<Expense> expense;
  final void Function(Expense expense) onRemoveExpense;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expense.length,
      itemBuilder: (context, index) => Dismissible(
        key: ValueKey(expense[index]),
        onDismissed: (direction) => onRemoveExpense(expense[index]),
        child: ExpenseItem(expense[index]),
      ),
    );
  }
}
