import 'package:get/get.dart';
import 'package:myapp/app/data/models/salary_model.dart';
import 'package:myapp/app/data/services/salary_service.dart';
import 'dart:math';

class SalariesController extends GetxController {
  final SalaryService _salaryService = Get.find<SalaryService>();

  final RxList<Salary> salaries = <Salary>[].obs;
  final RxDouble totalMonthlySalary = 0.0.obs;
  final RxDouble totalYearlySalary = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    salaries.bindStream(_salaryService.salaries.stream);
    ever(salaries, (_) => _calculateTotals());
    _calculateTotals();
  }

  void _calculateTotals() {
    double monthlyTotal = 0;
    double yearlyTotal = 0;
    final now = DateTime.now();

    for (var salary in salaries) {
      if (salary.payDate.year == now.year) {
        yearlyTotal += salary.amount;
        if (salary.payDate.month == now.month) {
          monthlyTotal += salary.amount;
        }
      }
    }

    totalMonthlySalary.value = monthlyTotal;
    totalYearlySalary.value = yearlyTotal;
  }

  void addSalary({
    required String employeeId,
    required double amount,
    required DateTime payDate,
  }) {
    final newSalary = Salary(
      id: Random().nextDouble().toString(),
      employeeId: employeeId,
      amount: amount,
      payDate: payDate,
    );
    _salaryService.addSalary(newSalary);
  }

  void updateSalary(Salary salary) {
    _salaryService.updateSalary(salary);
  }

  void deleteSalary(String id) {
    _salaryService.deleteSalary(id);
  }
}
