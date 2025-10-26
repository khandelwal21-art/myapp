import 'package:get/get.dart';
import 'package:myapp/app/data/services/expense_service.dart';
import 'package:myapp/app/data/services/salary_service.dart';
import 'package:myapp/app/data/services/task_service.dart';
import 'package:myapp/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:myapp/app/modules/employees/controllers/employees_controller.dart';
import 'package:myapp/app/modules/expenses/controllers/expenses_controller.dart';
import 'package:myapp/app/modules/home/controllers/home_controller.dart';
import 'package:myapp/app/modules/office/controllers/office_controller.dart';
import 'package:myapp/app/modules/salaries/controllers/salaries_controller.dart';
import 'package:myapp/app/modules/tasks/controllers/tasks_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.lazyPut<TaskService>(() => TaskService());
    Get.lazyPut<ExpenseService>(() => ExpenseService());
    Get.lazyPut<SalaryService>(() => SalaryService());

    // Controllers
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<TasksController>(() => TasksController());
    Get.lazyPut<ExpensesController>(() => ExpensesController());
    Get.lazyPut<SalariesController>(() => SalariesController());
    Get.lazyPut<OfficeController>(() => OfficeController());
    Get.lazyPut<EmployeesController>(() => EmployeesController());
  }
}
