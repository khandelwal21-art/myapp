import 'package:get/get.dart';
import 'package:myapp/app/data/models/salary_model.dart';
import 'package:myapp/app/data/services/salary_service.dart';

class SalaryController extends GetxController {
  final SalaryService _salaryService = Get.find<SalaryService>();

  var salaries = <Salary>[].obs;

  @override
  void onInit() {
    super.onInit();
    salaries.assignAll(_salaryService.salaries);
  }

  void addSalary(Salary salary) {
    _salaryService.addSalary(salary);
    salaries.assignAll(_salaryService.salaries);
  }

  void updateSalary(Salary salary) {
    _salaryService.updateSalary(salary);
    salaries.assignAll(_salaryService.salaries);
  }

  void deleteSalary(String id) {
    _salaryService.deleteSalary(id);
    salaries.assignAll(_salaryService.salaries);
  }
}
