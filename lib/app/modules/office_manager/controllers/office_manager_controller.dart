import 'package:get/get.dart';
import 'package:myapp/app/data/services/employee_service.dart';
import 'package:myapp/app/data/services/salary_service.dart';

class OfficeManagerController extends GetxController {
  final EmployeeService employeeService = Get.find();
  final SalaryService salaryService = Get.find();
}
