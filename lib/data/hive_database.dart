import 'package:hive_flutter/hive_flutter.dart';
import '../models/expense_item.dart';

class HiveDataBase {
  //reference box
  final _myBox = Hive.box("expense_database");

  //write data
  void saveData(List<ExpenseItem> allExpenses) {
    List<List<dynamic>> allExpenseFormatted = [];

    for (var expense in allExpenses) {
      List<dynamic> expenseFormatted = [
        expense.name,
        expense.amount,
        expense.dateTime,
      ];
      expenseFormatted.add(expenseFormatted);
    }

    //finaly store in database
    _myBox.put("ALL_EXPENSES", allExpenseFormatted);
  }

  //read data
  List<ExpenseItem> readData() {
    List saved = _myBox.get("ALL_EXPENSES") ?? [];
    List<ExpenseItem> expenses = [];

    for (var item in saved) {
      expenses.add(
        ExpenseItem(
          name: item[0],
          amount: item[1],
          dateTime: DateTime.parse(item[2]),
        ),
      );
    }

    return expenses;
  }
}
