import 'package:get/get.dart';
import 'package:myapp/app/data/models/employee_model.dart';

class EmployeeService extends GetxService {
  final employees = <Employee>[
    Employee(
      id: '1',
      name: 'John Doe',
      role: 'Manager',
      department: 'Sales',
      startDate: DateTime(2022, 5, 15),
    ),
    Employee(
      id: '2',
      name: 'Jane Smith',
      role: 'Developer',
      department: 'Engineering',
      startDate: DateTime(2023, 1, 20),
    ),
  ].obs;

  void addEmployee(Employee employee) {
    employees.add(employee);
  }

  void updateEmployee(Employee employee) {
    final index = employees.indexWhere((e) => e.id == employee.id);
    if (index != -1) {
      employees[index] = employee;
    }
  }

  void deleteEmployee(String id) {
    employees.removeWhere((e) => e.id == id);
  }
}