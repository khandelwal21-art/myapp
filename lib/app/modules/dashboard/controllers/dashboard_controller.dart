import 'package:get/get.dart';
import 'package:myapp/app/data/models/expense_model.dart';
import 'package:myapp/app/data/services/expense_service.dart';
import 'package:myapp/app/routes/app_pages.dart';

class DashboardController extends GetxController {
  final ExpenseService _expenseService = Get.find<ExpenseService>();

  // Holds the data for the pie chart.
  final RxMap<ExpenseCategory, double> expenseDistribution = <ExpenseCategory, double>{}.obs;

  // Holds the totals for the dashboard tiles.
  final RxDouble totalExpensesToday = 0.0.obs;
  final RxDouble totalExpensesThisMonth = 0.0.obs;
  final RxDouble totalExpensesThisYear = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    // Initial data load when the controller is initialized.
    _updateDashboardData();

    // Set up a listener that automatically updates the dashboard
    // whenever the list of expenses in the service changes.
    _expenseService.expenses.listen((_) {
      _updateDashboardData();
    });
  }

  // Fetches the latest data from the service and updates the reactive properties.
  void _updateDashboardData() {
    expenseDistribution.value = _expenseService.getExpenseDistribution();
    totalExpensesToday.value = _expenseService.getTotalExpensesForToday();
    totalExpensesThisMonth.value = _expenseService.getTotalExpensesForThisMonth();
    totalExpensesThisYear.value = _expenseService.getTotalExpensesForThisYear();
  }

  // --- Navigation Methods ---
  void navigateToTaskManager() {
    Get.toNamed(Routes.TASKS);
  }

  void navigateToExpenseManager() {
    Get.toNamed(Routes.EXPENSES);
  }

  void navigateToSalaryManager() {
    Get.toNamed(Routes.SALARY);
  }

  void navigateToOfficeManager() {
    Get.toNamed(Routes.OFFICE);
  }
}
