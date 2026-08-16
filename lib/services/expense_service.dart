import 'package:masarifati/data/expense_database.dart';
import 'package:masarifati/models/expense.dart';

class ExpenseService {
  final ExpenseDatabase _database;

  ExpenseService(this._database);

  Future<int> addExpense(Expense expense) async {
    return await _database.insertExpense(expense);
  }

  Future<List<Expense>> getAllExpenses() async {
    return await _database.getAllExpenses();
  }

  Future<Expense?> getExpenseById(int id) async {
    return await _database.getExpenseById(id);
  }

  Future<int> updateExpense(Expense expense) async {
    return await _database.updateExpense(expense);
  }

  Future<int> deleteExpense(int id) async {
    return await _database.deleteExpense(id);
  }

  Future<double> getTotalExpenses() async {
    final expenses = await _database.getAllExpenses();
    return expenses.fold(0.0, (sum, e) => sum + e.amount);
  }

  Future<double> getTotalExpensesByCategory(String category) async {
    final expenses = await _database.getExpensesByCategory(category);
    return expenses.fold(0.0, (sum, e) => sum + e.amount);
  }

  Future<List<Expense>> getExpensesByDateRange(DateTime start, DateTime end) async {
    return await _database.getExpensesByDateRange(start, end);
  }

  Future<Map<String, double>> getExpensesGroupedByCategory() async {
    final expenses = await _database.getAllExpenses();
    final Map<String, double> grouped = {};
    for (final expense in expenses) {
      grouped[expense.category] = (grouped[expense.category] ?? 0) + expense.amount;
    }
    return grouped;
  }

  Future<void> close() async {
    await _database.close();
  }
}
