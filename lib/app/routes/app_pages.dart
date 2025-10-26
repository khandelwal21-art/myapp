// ignore_for_file: constant_identifier_names, prefer_const_constructors

import 'package:get/get.dart';
import 'package:myapp/app/employees/bindings/employee_binding.dart';
import 'package:myapp/app/modules/employees/views/employees_view.dart';
import 'package:myapp/app/modules/expenses/bindings/expenses_binding.dart';
import 'package:myapp/app/modules/expenses/views/expenses_view.dart';
import 'package:myapp/app/modules/home/home_binding.dart';
import 'package:myapp/app/modules/home/views/home_view.dart';
import 'package:myapp/app/modules/office/bindings/office_binding.dart';
import 'package:myapp/app/modules/office/views/office_view.dart';
import 'package:myapp/app/modules/salary/bindings/salary_binding.dart';
import 'package:myapp/app/modules/salary/salary_view.dart';
import 'package:myapp/app/modules/tasks/bindings/tasks_binding.dart';
import 'package:myapp/app/modules/tasks/views/task_detail_view.dart';
import 'package:myapp/app/modules/tasks/views/tasks_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.EMPLOYEES,
      page: () => EmployeesView(),
      binding: EmployeeBinding(),
    ),
    GetPage(
      name: _Paths.TASKS,
      page: () => TasksView(),
      binding: TasksBinding(),
    ),
    GetPage(
      name: _Paths.TASK_DETAIL,
      page: () => const TaskDetailView(),
      binding: TasksBinding(),
    ),
    GetPage(
      name: _Paths.EXPENSES,
      page: () => ExpensesView(),
      binding: ExpensesBinding(),
    ),
    GetPage(
      name: _Paths.OFFICE,
      page: () => OfficeView(),
      binding: OfficeBinding(),
    ),
    GetPage(
      name: _Paths.SALARY,
      page: () => SalaryView(),
      binding: SalaryBinding(),
    ),
  ];
}
