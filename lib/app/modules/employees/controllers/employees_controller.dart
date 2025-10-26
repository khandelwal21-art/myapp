import 'package:get/get.dart';
import 'package:myapp/app/data/models/employee_model.dart';
import 'package:myapp/app/data/services/employee_service.dart';

class EmployeesController extends GetxController {
  final EmployeeService _employeeService = Get.find<EmployeeService>();

  var employees = <Employee>[].obs;

  @override
  void onInit() {
    super.onInit();
    employees.assignAll(_employeeService.employees);
  }

  void addEmployee(Employee employee) {
    _employeeService.addEmployee(employee);
    employees.assignAll(_employeeService.employees);
  }

  void updateEmployee(Employee employee) {
    _employeeService.updateEmployee(employee);
    employees.assignAll(_employeeService.employees);
  }

  void deleteEmployee(String id) {
    _employeeService.deleteEmployee(id);
    employees.assignAll(_employeeService.employees);
  }
}
