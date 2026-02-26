import 'package:expense_tracker/widgets/charts/chart.dart';
import 'package:expense_tracker/widgets/expenses_list/expense_list.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';


class Expenses extends StatefulWidget {
  const    Expenses({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ExpensesStates();
  }
}

class _ExpensesStates extends State<Expenses> {
  final List<Expense> _generatedExpense = [
    Expense(
        title: 'Flutter course',
        amount: 19.99,
        date: DateTime.now(),
        category: Category.work),
    Expense(
        title: 'Cinema',
        amount: 15.00,
        date: DateTime.now(),
        category: Category.leisure),
  ];

  void _forUserExpensesInput() {
    showModalBottomSheet(
      isScrollControlled:
          true, //this parameter put the content on the top which are at the back of the keyboard and we can't see it
      context: context,
      builder: (ctx) => NewExpense(onAddExpense: _addExpense),
    );
  }

  void _addExpense(Expense expense) {
    setState(() {
      _generatedExpense.add(expense);
    });
  }

  void _removedExpense(Expense expense) {
    final expenseIndex = _generatedExpense.indexOf(expense);
    setState(() {
      _generatedExpense.remove(expense);
    });

    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: const Text('Expense deleted'),
        action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              setState(() {
                _generatedExpense.insert(expenseIndex, expense);
              });
            }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = const Center(
      child: Text('No expenses found. Start adding some!'),
    );

    if (_generatedExpense.isNotEmpty) {
      mainContent = ExpenseList(
          expenses: _generatedExpense, forRemoving: _removedExpense);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Expense tracker',
          
        ),
        actions: [
          IconButton(
            onPressed: _forUserExpensesInput,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Column(
        children: [
          Chart(expenses: _generatedExpense),
          Expanded(child: mainContent),
        ],
      ),
    );
  }
}
