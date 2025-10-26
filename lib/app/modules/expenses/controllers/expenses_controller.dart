import 'package:get/get.dart';
import 'package:myapp/app/data/models/expense_model.dart';
import 'package:myapp/app/data/services/expense_service.dart';
import 'dart:math';

class ExpensesController extends GetxController {
  final ExpenseService _expenseService = Get.find<ExpenseService>();

  final RxList<Expense> _allExpenses = <Expense>[].obs;
  final RxList<Expense> filteredExpenses = <Expense>[].obs;

  // Data for the pie chart
  final RxMap<ExpenseCategory, double> categoryWiseExpenseData = <ExpenseCategory, double>{}.obs;

  // --- Filter & Sort State ---
  final Rx<ExpenseCategory?> selectedCategory = Rx<ExpenseCategory?>(null);
  final Rx<DateTime?> startDate = Rx<DateTime?>(null);
  final Rx<DateTime?> endDate = Rx<DateTime?>(null);
  final RxString sortBy = 'date'.obs;
  final RxBool isAscending = false.obs;

  @override
  void onInit() {
    super.onInit();
    _allExpenses.bindStream(_expenseService.expenses.stream);

    ever(_allExpenses, (_) => _applyFiltersAndSorting());
    ever(selectedCategory, (_) => _applyFiltersAndSorting());
    ever(startDate, (_) => _applyFiltersAndSorting());
    ever(endDate, (_) => _applyFiltersAndSorting());
    ever(sortBy, (_) => _applyFiltersAndSorting());
    ever(isAscending, (_) => _applyFiltersAndSorting());

    _applyFiltersAndSorting();
  }

  void _applyFiltersAndSorting() {
    List<Expense> temp = _allExpenses.toList();

    if (selectedCategory.value != null) {
      temp = temp.where((e) => e.category == selectedCategory.value).toList();
    }
    if (startDate.value != null) {
      temp = temp.where((e) => e.timestamp.isAfter(startDate.value!)).toList();
    }
    if (endDate.value != null) {
      final inclusiveEndDate = endDate.value!.add(const Duration(days: 1));
      temp = temp.where((e) => e.timestamp.isBefore(inclusiveEndDate)).toList();
    }

    temp.sort((a, b) {
      int comparison;
      if (sortBy.value == 'date') {
        comparison = a.timestamp.compareTo(b.timestamp);
      } else {
        comparison = a.amount.compareTo(b.amount);
      }
      return isAscending.value ? comparison : -comparison;
    });

    filteredExpenses.assignAll(temp);
    _calculateCategoryWiseExpenses(); // I've added a call to our new method here
  }

  // This new method calculates the totals for the chart
  void _calculateCategoryWiseExpenses() {
    final Map<ExpenseCategory, double> data = {};
    for (var expense in filteredExpenses) {
      data.update(expense.category, (value) => value + expense.amount, ifAbsent: () => expense.amount);
    }
    categoryWiseExpenseData.assignAll(data);
  }

  void setCategoryFilter(ExpenseCategory? category) {
    selectedCategory.value = category;
  }

  void setSortBy(String criteria) {
    if (sortBy.value == criteria) {
      isAscending.value = !isAscending.value;
    } else {
      sortBy.value = criteria;
      isAscending.value = false;
    }
  }

  void setDateRange(DateTime? start, DateTime? end) {
    startDate.value = start;
    endDate.value = end;
  }

  void addExpense({
    required ExpenseCategory category,
    required double amount,
    required String description,
    required DateTime timestamp,
  }) {
    final newExpense = Expense(
      id: Random().nextDouble().toString(),
      category: category,
      amount: amount,
      description: description,
      timestamp: timestamp,
    );
    _expenseService.addExpense(newExpense);
  }

  void deleteExpense(String id) {
    _expenseService.deleteExpense(id);
  }

  void updateExpense(Expense expense) {
    _expenseService.updateExpense(expense);
  }
}
