import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/material.dart';

final formatter =
    DateFormat.yMd(); //class(DateFormat) is a class provided by intl package
const uuid = Uuid();

enum Category { leisure, work, travel, food }

const categoryIcons = {
  Category.food: Icons.lunch_dining,
  Category.leisure: Icons.movie,
  Category.travel: Icons.flight_takeoff,
  Category.work: Icons.work,
};

class Expense {
  Expense(
      {required this.title,
      required this.amount,
      required this.date,
      required this.category})
      : id = uuid.v4(); //generate unique string id

  final String title;
  final double amount;
  final String id;
  final DateTime date;
  final Category category;

  String get formattedDate => formatter.format(date);
}

class ExpenseBucket {
  const ExpenseBucket({required this.category, required this.expenses});
  
  final Category category;
  final List<Expense> expenses;

  ExpenseBucket.forCategory(List<Expense> allExpenses, this.category) 
  : expenses = allExpenses.where((expense) => expense.category == category).toList();//where method is used to filter out a list.
//  it will check allExpenses which is a list of all expenses and where method take one expense at a time and compare expense category with a category given to as a constructor.
  double get totalExpenses {
    double sum = 0;

    for (var expense in expenses) {
      return sum += expense.amount;
    }
    return sum;
  }
}
