import 'package:get/get.dart';
import 'package:myapp/app/modules/salary_manager/salary_model.dart';

class SalaryManagerController extends GetxController {
  final salaries = <Salary>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Add some dummy data
    salaries.addAll([
      Salary(id: '1', employeeId: 'EMP001', amount: 5000.0, date: DateTime.now()),
      Salary(id: '2', employeeId: 'EMP002', amount: 6000.0, date: DateTime.now()),
    ]);
  }

  void addSalary(String employeeId, double amount) {
    final newSalary = Salary(
      id: DateTime.now().toString(),
      employeeId: employeeId,
      amount: amount,
      date: DateTime.now(),
    );
    salaries.add(newSalary);
  }
}
