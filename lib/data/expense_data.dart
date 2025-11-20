import 'package:epensetracker/data/hive_database.dart';
import 'package:epensetracker/datetime/date_time_helper.dart';
import 'package:epensetracker/models/expense_item.dart';
import 'package:flutter/material.dart';

class ExpenseData extends ChangeNotifier {
  //list of all epenses
  List<ExpenseItem> overallExpenseList = [];

  //get epense list
  List<ExpenseItem> getAllExpenseList() {
    return overallExpenseList;
  }

  final db = HiveDataBase();

  void prepareData() {
    if (db.readData().isNotEmpty) {
      overallExpenseList = db.readData();
    }
  }

  //add new epense
  void addNewExpense(ExpenseItem newExpense) {
    overallExpenseList.add(newExpense);
    db.saveData(overallExpenseList);

    notifyListeners();
  }

  // delele epense
  void deleteExpense(ExpenseItem expense) {
    overallExpenseList.remove(expense);
    db.saveData(overallExpenseList);

    notifyListeners();
  }

  /// get weekday
  String getDayName(DateTime dateTime) {
    switch (dateTime.weekday) {
      case 1:
        return 'Mon';
      case 2:
        return 'Tue';
      case 3:
        return 'Wed';
      case 4:
        return 'Thu';
      case 5:
        return 'Fri';
      case 6:
        return 'Sat';
      case 7:
        return 'Sun';
      default:
        return '';
    }
  }

  /// get the date for start of week
  DateTime startOfWeekDate() {
    DateTime? startOfWeek;
    //get todays date
    DateTime today = DateTime.now();

    //go backwards from today
    for (int i = 0; i < 7; i++) {
      if (getDayName(today.subtract(Duration(days: i))) == 'Sun') {
        startOfWeek = today.subtract(Duration(days: i));
      }
    }
    return startOfWeek!;
  }

  // daliy expense summary
  Map<String, double> calculateDailyExpenseSummary() {
    Map<String, double> dailyExpenseSummary = {};
    for (var expense in overallExpenseList) {
      String date = convertDateTimeToString(expense.dateTime);
      double amount = double.parse(expense.amount);

      dailyExpenseSummary[date] = (dailyExpenseSummary[date] ?? 0) + amount;
    }
    return dailyExpenseSummary;
  }
}
