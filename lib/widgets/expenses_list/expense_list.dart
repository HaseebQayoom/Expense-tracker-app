import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expenses_list/expense_item.dart';
import 'package:flutter/material.dart';

class ExpenseList extends StatelessWidget {
  const ExpenseList({
    super.key,
    required this.expenses,
    required this.forRemoving,
  });

  final List<Expense> expenses;

  final void Function(Expense expense) forRemoving;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (ctx, index) => Dismissible(
        background: Container(
          color: Theme.of(context).colorScheme.error.withValues(alpha: 0.75),
          margin: EdgeInsets.symmetric(
            horizontal: Theme.of(context).cardTheme.margin!.horizontal,
          ),
        ),

        key: ValueKey(
          expenses[index],
        ), //key is needed by flutter to uniquely identify widget and data associated with it.

        onDismissed: (direction) {
          forRemoving(expenses[index]);
        }, //it will be tigered when one list is removed because the list is not removed from internal data to remove it we use onDissmed parameter.

        child: ExpenseItem(expenses: expenses[index]),
      ),
    );
  }
}
