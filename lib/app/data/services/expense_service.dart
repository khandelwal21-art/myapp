import 'package:get/get.dart';
import 'package:myapp/app/data/models/expense_model.dart';

class ExpenseService extends GetxService {
  final RxList<Expense> _expenses = <Expense>[
    // Initial dummy data for demonstration purposes
    Expense(
      id: '1',
      category: ExpenseCategory.food,
      amount: 25.50,
      description: 'Groceries from the market',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Expense(
      id: '2',
      category: ExpenseCategory.food,
      amount: 120.00,
      description: 'Train ticket for business trip',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    Expense(
      id: '3',
      category: ExpenseCategory.health,
      amount: 45.75,
      description: 'New keyboard and mouse',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
    ),
    Expense(
      id: '4',
      category: ExpenseCategory.entertainment,
      amount: 50.00,
      description: 'Movie tickets',
      timestamp: DateTime.now().subtract(const Duration(days: 30)), // Monthly expense
    ),
     Expense(
      id: '5',
      category: ExpenseCategory.other,
      amount: 250.00,
      description: 'New jacket',
      timestamp: DateTime.now().subtract(const Duration(days: 365)), // Yearly expense
    ),
  ].obs;

  // Exposes the reactive list of expenses for other parts of the app to use.
  RxList<Expense> get expenses => _expenses;

  // Adds a new expense.
  void addExpense(Expense expense) {
    _expenses.add(expense);
  }

  // Deletes an expense by its unique ID.
  void deleteExpense(String id) {
    _expenses.removeWhere((expense) => expense.id == id);
  }

  // Updates an existing expense. This is crucial for the edit functionality.
  void updateExpense(Expense updatedExpense) {
    final index = _expenses.indexWhere((e) => e.id == updatedExpense.id);
    if (index != -1) {
      _expenses[index] = updatedExpense;
    }
  }

  // --- Calculation Methods for Dashboard ---

  // A generic method to get expenses within a specific date range.
  List<Expense> getExpensesForDateRange(DateTime start, DateTime end) {
    return _expenses
        .where((e) => e.timestamp.isAfter(start) && e.timestamp.isBefore(end))
        .toList();
  }

  // Calculates total expenses for today.
  double getTotalExpensesForToday() {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayEnd = todayStart.add(const Duration(days: 1));
    return getExpensesForDateRange(todayStart, todayEnd)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  // Calculates total expenses for the current month.
  double getTotalExpensesForThisMonth() {
    final now = DateTime.now();
    final monthStart = DateTime(now.year, now.month, 1);
    final monthEnd = DateTime(now.year, now.month + 1, 1);
    return getExpensesForDateRange(monthStart, monthEnd)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  // Calculates total expenses for the current year.
  double getTotalExpensesForThisYear() {
    final now = DateTime.now();
    final yearStart = DateTime(now.year, 1, 1);
    final yearEnd = DateTime(now.year + 1, 1, 1);
    return getExpensesForDateRange(yearStart, yearEnd)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  // Calculates the distribution of expenses by category.
  Map<ExpenseCategory, double> getExpenseDistribution() {
    final Map<ExpenseCategory, double> distribution = {};
    for (var expense in _expenses) {
      distribution.update(
        expense.category,
        (value) => value + expense.amount,
        ifAbsent: () => expense.amount,
      );
    }
    return distribution;
  }
}
